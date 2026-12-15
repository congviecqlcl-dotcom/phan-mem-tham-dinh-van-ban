import { createWorker } from "tesseract.js";

export type OcrPageResult = {
  page: number;
  text: string;
  confidence: number;
  status: "dat" | "can_kiem_tra" | "khong_doc_duoc";
  source: "lop_van_ban" | "ocr";
};

// Operational safeguards for browser-side PDF processing, not legal requirements.
export const PDF_OCR_MAX_FILE_BYTES = 25 * 1024 * 1024;
export const PDF_OCR_MAX_PAGES = 100;
export const PDF_OCR_MAX_DIMENSION = 10_000;
export const PDF_OCR_MAX_PIXELS = 20_000_000;

export function validatePdfOcrFileSize(fileSize: number): void {
  if (!Number.isFinite(fileSize) || fileSize <= 0) throw new Error("Tệp PDF rỗng hoặc có kích thước không hợp lệ.");
  if (fileSize > PDF_OCR_MAX_FILE_BYTES) throw new Error("Tệp PDF vượt giới hạn 25 MiB dành cho xử lý trên trình duyệt.");
}
export function validatePdfOcrPageCount(pageCount: number): void {
  if (!Number.isInteger(pageCount) || pageCount < 1) throw new Error("Tệp PDF không có trang hợp lệ để nhận dạng.");
  if (pageCount > PDF_OCR_MAX_PAGES) throw new Error("Tệp PDF vượt giới hạn 100 trang dành cho xử lý trên trình duyệt.");
}
export function validatePdfOcrPageDimensions(width: number, height: number): void {
  if (!Number.isFinite(width) || !Number.isFinite(height) || width <= 0 || height <= 0) throw new Error("Kích thước trang PDF không hợp lệ.");
  if (width > PDF_OCR_MAX_DIMENSION || height > PDF_OCR_MAX_DIMENSION || width * height > PDF_OCR_MAX_PIXELS) {
    throw new Error("Trang PDF vượt giới hạn kích thước xử lý OCR trên trình duyệt.");
  }
}

// A page with a meaningful embedded text layer is extracted directly. Sparse/image-only
// pages are rendered and OCR'd. This hybrid decision is deliberately page-by-page.
// Conservative threshold: a short hidden text layer (for example, only a heading,
// page number or form label over a scanned image) must not suppress OCR of the page.
// This may OCR genuinely short text-only pages; the reviewer can inspect the preview.
export const PDF_OCR_MIN_TEXT_LENGTH = 120;
export const PDF_OCR_MIN_MEANINGFUL_CHARACTERS = 60;

/**
 * Vietnamese digital-signature metadata can be the only selectable text on a scanned page.
 * Remove this block only for the page-classification decision; it remains in the original PDF.
 */
export function removeDigitalSignatureMetadata(text: string): string {
  return text.replace(
    /Ký\s*bởi\s*:[\s\S]{0,600}?Ngày\s*ký\s*:[\s\S]{0,160}?(?:\d{1,2}:\d{2}:\d{2}(?:\s*[+-]\d{2}:?\d{2})?)/giu,
    " ",
  ).replace(/\s+/g, " ").trim();
}

export function shouldOcrPdfPage(text: string): boolean {
  const normalized = text.replace(/\s+/g, " ").trim();
  const substantiveText = removeDigitalSignatureMetadata(normalized);
  const meaningfulCharacters = (substantiveText.match(/[\p{L}\p{N}]/gu) || []).length;
  return substantiveText.length < PDF_OCR_MIN_TEXT_LENGTH ||
    meaningfulCharacters < PDF_OCR_MIN_MEANINGFUL_CHARACTERS;
}

export type PdfOcrResult = {
  text: string;
  pages: OcrPageResult[];
  needsReview: boolean;
  textLayerPageCount: number;
  ocrPageCount: number;
};

declare global {
  interface Window {
    pdfjsLib?: any;
    __docuguardOcrScripts?: Record<string, Promise<void>>;
  }
}

function loadLocalScript(url: string, key: string): Promise<void> {
  window.__docuguardOcrScripts ||= {};
  const existingPromise = window.__docuguardOcrScripts[key];
  if (existingPromise) return existingPromise;
  const promise = new Promise<void>((resolve, reject) => {
    const existing = document.querySelector(`script[data-docuguard-ocr="${key}"]`) as HTMLScriptElement | null;
    if (existing?.dataset.loaded === "true") return resolve();
    const script = existing || document.createElement("script");
    script.src = url;
    script.async = true;
    script.dataset.docuguardOcr = key;
    script.onload = () => { script.dataset.loaded = "true"; resolve(); };
    script.onerror = () => {
      delete window.__docuguardOcrScripts?.[key];
      reject(new Error("Không tải được thành phần xử lý PDF nội bộ."));
    };
    if (!existing) document.head.appendChild(script);
  });
  window.__docuguardOcrScripts[key] = promise;
  return promise;
}

async function createVietnameseWorker() {
  return createWorker("vie", 1, {
    workerPath: "/ocr/worker.min.js",
    corePath: "/ocr/core",
    langPath: "/ocr/lang",
    cacheMethod: "write",
    logger: () => undefined,
  });
}

function getPageText(textContent: any): string {
  const items = Array.isArray(textContent?.items) ? textContent.items : [];
  return items
    .map((item: any) => typeof item?.str === "string" ? item.str : "")
    .filter(Boolean)
    .join(" ")
    .replace(/[ \t]+/g, " ")
    .trim();
}

// All PDF bytes, page images, Tesseract worker/WASM and Vietnamese traineddata stay
// in the browser and are served from this application's own origin. No third-party OCR API.
export async function recognizeScannedPdf(file: File): Promise<PdfOcrResult> {
  validatePdfOcrFileSize(file.size);
  await loadLocalScript("/ocr/pdf.min.js", "pdfjs");
  const pdfjs = window.pdfjsLib;
  if (!pdfjs?.getDocument) throw new Error("Bộ đọc PDF nội bộ không khởi tạo được.");
  pdfjs.GlobalWorkerOptions.workerSrc = "/ocr/pdf.worker.min.js";

  const bytes = new Uint8Array(await file.arrayBuffer());
  const pdf = await pdfjs.getDocument({ data: bytes }).promise;
  let worker: any;
  const pages: OcrPageResult[] = [];
  try {
    validatePdfOcrPageCount(pdf.numPages);
    for (let pageNo = 1; pageNo <= pdf.numPages; pageNo++) {
      const page = await pdf.getPage(pageNo);
      let canvas: HTMLCanvasElement | undefined;
      try {
        const textContent = await page.getTextContent();
        const embeddedText = getPageText(textContent);
        if (!shouldOcrPdfPage(embeddedText)) {
          pages.push({
            page: pageNo,
            text: embeddedText,
            confidence: 100,
            status: "dat",
            source: "lop_van_ban",
          });
          continue;
        }

        if (!worker) worker = await createVietnameseWorker();
        const viewport = page.getViewport({ scale: 2 });
        const width = Math.ceil(viewport.width);
        const height = Math.ceil(viewport.height);
        validatePdfOcrPageDimensions(width, height);
        canvas = document.createElement("canvas");
        const context = canvas.getContext("2d");
        if (!context) throw new Error("Trình duyệt không tạo được vùng xử lý ảnh.");
        canvas.width = width;
        canvas.height = height;
        await page.render({ canvasContext: context, viewport }).promise;
        const result = await worker.recognize(canvas);
        const text = String(result?.data?.text || "").trim();
        const confidence = Number(result?.data?.confidence || 0);
        pages.push({
          page: pageNo,
          text,
          confidence,
          status: text.length < 20 ? "khong_doc_duoc" : confidence < 65 ? "can_kiem_tra" : "dat",
          source: "ocr",
        });
      } finally {
        if (canvas) { canvas.width = 0; canvas.height = 0; }
        page.cleanup();
      }
    }
  } catch (error) {
    const message = error instanceof Error ? error.message : String(error);
    throw new Error(`Không xử lý được đầy đủ các trang PDF: ${message}`);
  } finally {
    if (worker) await worker.terminate().catch(() => undefined);
    await pdf.destroy();
  }

  const text = pages.map(page => `[Trang ${page.page}]\n${page.text}`).join("\n\n").trim();
  const textLayerPageCount = pages.filter(page => page.source === "lop_van_ban").length;
  const ocrPageCount = pages.filter(page => page.source === "ocr").length;
  return {
    text,
    pages,
    textLayerPageCount,
    ocrPageCount,
    needsReview: pages.some(page => page.status !== "dat"),
  };
}

export async function recognizeImageText(file: File): Promise<{ text: string; confidence: number }> {
  let worker: any;
  try {
    worker = await createVietnameseWorker();
    const result = await worker.recognize(file);
    return { text: String(result?.data?.text || "").trim(), confidence: Number(result?.data?.confidence || 0) };
  } catch (error) {
    const message = error instanceof Error ? error.message : String(error);
    throw new Error(`Không nhận dạng được ảnh bằng OCR nội bộ: ${message}`);
  } finally {
    if (worker) await worker.terminate().catch(() => undefined);
  }
}


/**
 * Render one original PDF page for optional ruled-table inspection.
 * The returned ImageData and preview are derived from the original page; no PDF bytes
 * or page image are sent to a third-party service.
 */
export async function renderPdfPageImage(
  file: File,
  pageNumber: number,
  scale = 1.5,
): Promise<{ image: ImageData; previewDataUrl: string }> {
  validatePdfOcrFileSize(file.size);
  if (!Number.isInteger(pageNumber) || pageNumber < 1) {
    throw new Error("Số trang cần xem không hợp lệ.");
  }
  await loadLocalScript("/ocr/pdf.min.js", "pdfjs");
  const pdfjs = window.pdfjsLib;
  if (!pdfjs?.getDocument) throw new Error("Bộ đọc PDF nội bộ không khởi tạo được.");
  pdfjs.GlobalWorkerOptions.workerSrc = "/ocr/pdf.worker.min.js";
  const pdf = await pdfjs.getDocument({ data: new Uint8Array(await file.arrayBuffer()) }).promise;
  let canvas: HTMLCanvasElement | undefined;
  try {
    validatePdfOcrPageCount(pdf.numPages);
    if (pageNumber > pdf.numPages) throw new Error("Số trang vượt quá tổng số trang của tệp PDF.");
    const page = await pdf.getPage(pageNumber);
    try {
      const viewport = page.getViewport({ scale });
      const width = Math.ceil(viewport.width);
      const height = Math.ceil(viewport.height);
      validatePdfOcrPageDimensions(width, height);
      canvas = document.createElement("canvas");
      canvas.width = width;
      canvas.height = height;
      const context = canvas.getContext("2d", { willReadFrequently: true });
      if (!context) throw new Error("Trình duyệt không tạo được vùng xem ảnh trang PDF.");
      await page.render({ canvasContext: context, viewport }).promise;
      return { image: context.getImageData(0, 0, width, height), previewDataUrl: canvas.toDataURL("image/png") };
    } finally {
      page.cleanup();
    }
  } finally {
    if (canvas) { canvas.width = 0; canvas.height = 0; }
    await pdf.destroy();
  }
}


/** Create one local Vietnamese OCR worker for a sequential batch of table-cell images. */
export async function createVietnameseImageRecognizer(): Promise<{
  recognize: (file: File) => Promise<{ text: string; confidence: number }>;
  terminate: () => Promise<void>;
}> {
  const worker = await createVietnameseWorker();
  return {
    recognize: async (file: File) => {
      const result = await worker.recognize(file);
      return {
        text: String(result?.data?.text || "").trim(),
        confidence: Number(result?.data?.confidence || 0),
      };
    },
    terminate: async () => { await worker.terminate(); },
  };
}
