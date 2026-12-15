/**
 * OCR từng ô của bảng đã được xác định tọa độ.
 * Không tự suy đoán cột: vai trò cột phải do cấu hình/người dùng cung cấp.
 * Mọi ô luôn ở trạng thái cần người kiểm tra, bất kể confidence.
 */
import type { TableCellBox } from "./ocrTableDetection";

export type OcrTableColumnRole = "parameter" | "result" | "unit" | "lod" | "loq";
export type OcrCellStatus = "NEEDS_REVIEW" | "LOW_CONFIDENCE" | "EMPTY";
export type OcrCellText = { text: string; confidence: number };
export type OcrCellRecognizer = (crop: ImageData) => Promise<OcrCellText>;

export type RecognizedTableCell = TableCellBox & {
  role?: OcrTableColumnRole;
  text: string;
  confidence: number;
  status: OcrCellStatus;
};

export type RecognizedTableRow = {
  row: number;
  parameter?: string;
  result?: string;
  unit?: string;
  lod?: string;
  loq?: string;
};

export type OcrTableRecognition = {
  cells: RecognizedTableCell[];
  rows: RecognizedTableRow[];
  requiresHumanReview: true;
};

function validateImage(image: ImageData): void {
  if (!Number.isInteger(image.width) || !Number.isInteger(image.height) ||
      image.width < 1 || image.height < 1 ||
      image.data.length < image.width * image.height * 4) {
    throw new Error("Dữ liệu ảnh không hợp lệ để OCR từng ô.");
  }
}

/** Cắt một ô từ ảnh gốc; không thay đổi ảnh nguồn. */
export function cropTableCell(image: ImageData, cell: TableCellBox): ImageData {
  validateImage(image);
  const values = [cell.x, cell.y, cell.width, cell.height, cell.row, cell.column];
  if (!values.every(Number.isInteger) || cell.x < 0 || cell.y < 0 ||
      cell.width < 1 || cell.height < 1 ||
      cell.x + cell.width > image.width || cell.y + cell.height > image.height) {
    throw new Error("Tọa độ ô nằm ngoài ảnh hoặc không hợp lệ.");
  }

  const data = new Uint8ClampedArray(cell.width * cell.height * 4);
  for (let y = 0; y < cell.height; y++) {
    const sourceStart = ((cell.y + y) * image.width + cell.x) * 4;
    const targetStart = y * cell.width * 4;
    data.set(image.data.subarray(sourceStart, sourceStart + cell.width * 4), targetStart);
  }
  // Bun/Node test runners may not expose the browser ImageData constructor.
  // Keep the same structural shape for the injected OCR adapter in those runtimes.
  if (typeof ImageData === "undefined") {
    return { data, width: cell.width, height: cell.height, colorSpace: "srgb" } as ImageData;
  }
  return new ImageData(data, cell.width, cell.height);
}

/**
 * OCR tuần tự để giới hạn tải CPU/RAM. columnRoles ánh xạ chỉ số cột sang vai trò;
 * cột không được cấu hình vẫn OCR nhưng không gán nhãn nghiệp vụ.
 */
export async function recognizeTableCells(
  image: ImageData,
  cells: TableCellBox[],
  columnRoles: Record<number, OcrTableColumnRole>,
  recognize: OcrCellRecognizer,
  lowConfidenceThreshold = 65,
): Promise<OcrTableRecognition> {
  validateImage(image);
  if (!Number.isFinite(lowConfidenceThreshold) || lowConfidenceThreshold < 0 || lowConfidenceThreshold > 100) {
    throw new Error("Ngưỡng confidence phải nằm trong khoảng 0 đến 100.");
  }

  const recognized: RecognizedTableCell[] = [];
  const rowMap = new Map<number, RecognizedTableRow>();
  const orderedCells = [...cells].sort((a, b) => a.row - b.row || a.column - b.column);

  for (const cell of orderedCells) {
    const crop = cropTableCell(image, cell);
    const result = await recognize(crop);
    const text = String(result.text ?? "").normalize("NFC").trim();
    const confidence = Number(result.confidence);
    if (!Number.isFinite(confidence) || confidence < 0 || confidence > 100) {
      throw new Error("OCR trả về confidence không hợp lệ.");
    }
    const role = columnRoles[cell.column];
    const status: OcrCellStatus = !text ? "EMPTY" :
      confidence < lowConfidenceThreshold ? "LOW_CONFIDENCE" : "NEEDS_REVIEW";
    recognized.push({ ...cell, role, text, confidence, status });

    if (role) {
      const row = rowMap.get(cell.row) || { row: cell.row };
      row[role] = text;
      rowMap.set(cell.row, row);
    }
  }

  return {
    cells: recognized,
    rows: [...rowMap.values()].sort((a, b) => a.row - b.row),
    requiresHumanReview: true,
  };
}
