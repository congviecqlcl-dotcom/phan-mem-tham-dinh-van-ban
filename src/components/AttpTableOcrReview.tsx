import React, { useEffect, useMemo, useState } from "react";
import { getAccessToken, getAuthConfig } from "../utils/auth";
import { createVietnameseImageRecognizer, renderPdfPageImage } from "../utils/browserPdfOcr";
import { detectAdaptiveRuledTableGrid, type AdaptiveGridResult } from "../utils/ocrTableAdaptiveDetection";
import type { TableCellBox } from "../utils/ocrTableDetection";
import { recognizeTableCells, type OcrTableColumnRole, type RecognizedTableCell } from "../utils/ocrTableCells";

type Props = {
  documentName: string;
  storagePath?: string;
  pageNumber: number;
  pageId: string;
  disabled?: boolean;
  onApply: (text: string, reason: string) => void;
};

const ROLE_LABELS: Record<OcrTableColumnRole, string> = {
  parameter: "Chỉ tiêu",
  result: "Kết quả",
  unit: "Đơn vị",
  lod: "LOD",
  loq: "LOQ",
};
const ROLE_OPTIONS: Array<{ value: OcrTableColumnRole | ""; label: string }> = [
  { value: "", label: "Chưa gán vai trò" },
  { value: "parameter", label: "Chỉ tiêu" },
  { value: "result", label: "Kết quả" },
  { value: "unit", label: "Đơn vị" },
  { value: "lod", label: "LOD" },
  { value: "loq", label: "LOQ" },
];

type CellDraft = { text: string; reviewed: boolean; reason: string; originalText: string };
type TableCellAuditEvent = {
  event_id: string; table_id: string; cell_id: string; previous_event_id: string | null;
  row_index: number; column_index: number; column_role: string | null;
  page_image_width: number; page_image_height: number; cell_x: number; cell_y: number; cell_width: number; cell_height: number;
  original_text: string; reviewed_text: string; review_action: "CONFIRMED" | "CORRECTED";
  reason: string | null; actor_user_id: string; actor_display_name: string | null; occurred_at: string;
};
type AuditCellPayload = {
  event_id: string; cell_id: string; previous_event_id: string | null;
  row_index: number; column_index: number; column_role: OcrTableColumnRole | null;
  cell_x: number; cell_y: number; cell_width: number; cell_height: number;
  original_text: string; reviewed_text: string; confidence: number;
  review_action: "CONFIRMED" | "CORRECTED"; reason: string | null;
};
type PendingCellSubmission = {
  submissionId: string; tableId: string; cells: AuditCellPayload[];
  tableText: string; reason: string; pageImageWidth: number; pageImageHeight: number;
};

async function auditRpc<T>(name: string, args: Record<string, unknown>): Promise<T> {
  const { url, anonKey } = getAuthConfig();
  const token = getAccessToken();
  if (!url || !anonKey || !token) throw new Error("Phiên đăng nhập không hợp lệ. Vui lòng đăng nhập lại.");
  const response = await fetch(url.replace(/\/$/, "") + "/rest/v1/rpc/" + name, {
    method: "POST",
    headers: { apikey: anonKey, Authorization: "Bearer " + token, "Content-Type": "application/json" },
    body: JSON.stringify(args),
  });
  const payload = await response.json().catch(() => null);
  if (!response.ok) throw new Error(payload?.message || payload?.details || "Không lưu được nhật ký OCR từng ô (HTTP " + response.status + ").");
  return payload as T;
}
type CropRegion = { x: number; y: number; width: number; height: number };

function cropImageRegion(source: ImageData, region: CropRegion): ImageData {
  const { x, y, width, height } = region;
  if (![x, y, width, height].every(Number.isInteger) || x < 0 || y < 0 || width < 2 || height < 2 || x + width > source.width || y + height > source.height) {
    throw new Error("Vùng bảng phải nằm hoàn toàn trong ảnh trang và có chiều rộng/chiều cao hợp lệ.");
  }
  const data = new Uint8ClampedArray(width * height * 4);
  for (let row = 0; row < height; row++) {
    const start = ((y + row) * source.width + x) * 4;
    data.set(source.data.subarray(start, start + width * 4), row * width * 4);
  }
  return new ImageData(data, width, height);
}

async function cropToFile(crop: ImageData): Promise<File> {
  const canvas = document.createElement("canvas");
  canvas.width = crop.width;
  canvas.height = crop.height;
  const context = canvas.getContext("2d");
  if (!context) throw new Error("Không tạo được vùng ảnh để nhận dạng ô.");
  context.putImageData(crop, 0, 0);
  try {
    const blob = await new Promise<Blob>((resolve, reject) => {
      canvas.toBlob(value => value ? resolve(value) : reject(new Error("Không tạo được ảnh ô OCR.")), "image/png");
    });
    return new File([blob], "attp-table-cell.png", { type: "image/png" });
  } finally {
    canvas.width = 0;
    canvas.height = 0;
  }
}

export const AttpTableOcrReview: React.FC<Props> = ({
  documentName, storagePath, pageNumber, pageId, disabled = false, onApply,
}) => {
  const [busy, setBusy] = useState("");
  const [notice, setNotice] = useState("Chưa tải ảnh trang. Phát hiện bảng thích ứng; từ chối lưới không ổn định để kiểm tra thủ công.");
  const [preview, setPreview] = useState("");
  const [regionPreview, setRegionPreview] = useState("");
  const [image, setImage] = useState<ImageData | null>(null);
  const [region, setRegion] = useState<CropRegion | null>(null);
  const [analysisImage, setAnalysisImage] = useState<ImageData | null>(null);
  const [cells, setCells] = useState<TableCellBox[]>([]);
  const [columnCount, setColumnCount] = useState(0);
  const [roles, setRoles] = useState<Record<number, OcrTableColumnRole>>({});
  const [recognized, setRecognized] = useState<RecognizedTableCell[]>([]);
  const [drafts, setDrafts] = useState<Record<string, CellDraft>>({});
  const [detected, setDetected] = useState(false);
  const [tableId, setTableId] = useState("");
  const [cellIds, setCellIds] = useState<Record<string, string>>({});
  const [previousEventIds, setPreviousEventIds] = useState<Record<string, string>>({});
  const [auditHistory, setAuditHistory] = useState<TableCellAuditEvent[]>([]);
  const [pendingSubmission, setPendingSubmission] = useState<PendingCellSubmission | null>(null);

  const loadAuditHistory = async () => {
    const rows = await auditRpc<TableCellAuditEvent[]>("get_attp_document_table_cell_events", { p_page_id: pageId });
    setAuditHistory(rows || []);
  };

  useEffect(() => {
    let active = true;
    auditRpc<TableCellAuditEvent[]>("get_attp_document_table_cell_events", { p_page_id: pageId })
      .then(rows => { if (active) setAuditHistory(rows || []); })
      .catch(error => { if (active) setNotice(error instanceof Error ? error.message : "Không tải được lịch sử OCR từng ô."); });
    return () => { active = false; };
  }, [pageId]);

  const loadPage = async () => {
    if (!storagePath) { setNotice("Không có đường dẫn tệp gốc để tải ảnh trang."); return; }
    setBusy("load");
    setNotice("Đang tải tệp gốc và dựng ảnh trang trong trình duyệt…");
    try {
      const { url, anonKey } = getAuthConfig();
      const token = getAccessToken();
      if (!url || !anonKey || !token) throw new Error("Phiên đăng nhập không hợp lệ. Vui lòng đăng nhập lại.");
      const path = storagePath.split("/").map(encodeURIComponent).join("/");
      const response = await fetch(url.replace(/\/$/, "") + "/storage/v1/object/attp-dossiers-private/" + path, {
        headers: { apikey: anonKey, Authorization: "Bearer " + token },
      });
      if (!response.ok) throw new Error("Không tải được tệp gốc (HTTP " + response.status + ").");
      const file = new File([await response.blob()], documentName, { type: "application/pdf" });
      const rendered = await renderPdfPageImage(file, pageNumber);
      setImage(rendered.image);
      setRegion({ x: 0, y: 0, width: rendered.image.width, height: rendered.image.height });
      setAnalysisImage(null);
      setRegionPreview("");
      setPreview(rendered.previewDataUrl);
      setCells([]);
      setRecognized([]);
      setDrafts({});
      setDetected(false);
      setTableId(""); setCellIds({}); setPreviousEventIds({}); setPendingSubmission(null);
      setNotice("Đã dựng ảnh trang gốc. Nhấn “Phát hiện bảng” để tìm bảng có đường kẻ.");
    } catch (error) {
      setNotice(error instanceof Error ? error.message : "Không tải được ảnh trang PDF.");
    } finally { setBusy(""); }
  };

  const detect = async () => {
    if (!image) return;
    setBusy("detect");
    setNotice("Đang phân tích vùng ảnh trong luồng nền…");
    try {
      // Allow React to paint the busy state before starting worker setup.
      await new Promise<void>(resolve => requestAnimationFrame(() => resolve()));
      if (!region) throw new Error("Chưa xác định vùng bảng.");
      const cropped = cropImageRegion(image, region);
      setAnalysisImage(cropped);
      const cropCanvas = document.createElement("canvas");
      cropCanvas.width = cropped.width;
      cropCanvas.height = cropped.height;
      const cropContext = cropCanvas.getContext("2d");
      if (!cropContext) throw new Error("Không tạo được ảnh xem trước vùng bảng.");
      cropContext.putImageData(cropped, 0, 0);
      setRegionPreview(cropCanvas.toDataURL("image/png"));
      cropCanvas.width = 0;
      cropCanvas.height = 0;

      const result = await new Promise<AdaptiveGridResult>((resolve, reject) => {
        let worker: Worker;
        try {
          worker = new Worker(new URL("../workers/ocrTableGrid.worker.ts", import.meta.url), { type: "module" });
        } catch {
          reject(new Error("Không khởi tạo được luồng nền phát hiện bảng. Hãy tải lại trang hoặc thử trình duyệt mới hơn."));
          return;
        }
        let settled = false;
        const timeoutId = window.setTimeout(() => {
          finish(() => reject(new Error("Quá thời gian chờ luồng nền phát hiện bảng (20 giây). Hãy thử vùng ảnh nhỏ hơn hoặc tải lại trang.")));
        }, 20000);
        const finish = (callback: () => void) => {
          if (settled) return;
          settled = true;
          window.clearTimeout(timeoutId);
          worker.terminate();
          callback();
        };
        worker.onmessage = (event: MessageEvent<{ result?: AdaptiveGridResult; error?: string }>) => {
          if (event.data?.error) {
            finish(() => reject(new Error(event.data.error)));
          } else if (event.data?.result) {
            finish(() => resolve(event.data.result as AdaptiveGridResult));
          } else {
            finish(() => reject(new Error("Luồng nền trả về kết quả không hợp lệ.")));
          }
        };
        worker.onerror = event => {
          event.preventDefault();
          finish(() => reject(new Error(event.message || "Luồng nền phát hiện bảng gặp lỗi.")));
        };
        worker.onmessageerror = () => {
          finish(() => reject(new Error("Không đọc được kết quả từ luồng nền phát hiện bảng.")));
        };
        try {
          // Send a copy so the ImageData retained for preview is not detached.
          const pixelBuffer = cropped.data.slice().buffer as ArrayBuffer;
          worker.postMessage({ width: cropped.width, height: cropped.height, data: pixelBuffer }, [pixelBuffer]);
        } catch (error) {
          finish(() => reject(error instanceof Error ? error : new Error("Không gửi được ảnh tới luồng nền.")));
        }
      });

      if (!result.detected) {
        setCells([]);
        setRecognized([]);
        setDetected(false);
        setNotice("Không phát hiện được lưới bảng đủ ổn định (" + result.reason + "). Chẩn đoán: ngưỡng đường ngang " + Math.round((result.diagnostics?.horizontalCoverageThreshold ?? 0) * 100) + "%; ngưỡng đường dọc " + Math.round((result.diagnostics?.verticalCoverageThreshold ?? 0) * 100) + "%; tìm thấy " + (result.diagnostics?.horizontalLineCount ?? result.horizontalLines.length) + " đường ngang và " + (result.diagnostics?.verticalLineCount ?? result.verticalLines.length) + " đường dọc. Không tự suy đoán ô; cần kiểm tra thủ công trên bản gốc.");
        return;
      }
      const columns = Math.max(...result.cells.map(cell => cell.column)) + 1;
      setCells(result.cells);
      setColumnCount(columns);
      setRoles({});
      setRecognized([]);
      setDrafts({});
      setDetected(true);
      const groups = new Map<string, TableCellAuditEvent[]>();
      auditHistory.forEach(event => groups.set(event.table_id, [...(groups.get(event.table_id) || []), event]));
      const matchingGroup = [...groups.entries()].sort((a, b) => {
        const latestA = Math.max(...a[1].map(event => new Date(event.occurred_at).getTime()));
        const latestB = Math.max(...b[1].map(event => new Date(event.occurred_at).getTime()));
        return latestB - latestA;
      }).find(([, events]) => {
        const latestByCell = new Map<string, TableCellAuditEvent>();
        events.forEach(event => {
          const key = event.row_index + ":" + event.column_index;
          const previous = latestByCell.get(key);
          if (!previous || new Date(event.occurred_at).getTime() > new Date(previous.occurred_at).getTime()) latestByCell.set(key, event);
        });
        return latestByCell.size === result.cells.length && result.cells.every(cell => {
          const previous = latestByCell.get(cell.row + ":" + cell.column);
          return previous
            && previous.page_image_width === image.width && previous.page_image_height === image.height
            && previous.cell_x === region.x + cell.x && previous.cell_y === region.y + cell.y
            && previous.cell_width === cell.width && previous.cell_height === cell.height;
        });
      });
      if (matchingGroup) {
        const [existingTableId, events] = matchingGroup;
        const latestByCell = new Map<string, TableCellAuditEvent>();
        events.forEach(event => {
          const key = event.row_index + ":" + event.column_index;
          const previous = latestByCell.get(key);
          if (!previous || new Date(event.occurred_at).getTime() > new Date(previous.occurred_at).getTime()) latestByCell.set(key, event);
        });
        setTableId(existingTableId);
        setCellIds(Object.fromEntries([...latestByCell.values()].map(event => [event.row_index + ":" + event.column_index, event.cell_id])));
        setPreviousEventIds(Object.fromEntries([...latestByCell.values()].map(event => [event.row_index + ":" + event.column_index, event.event_id])));
        setNotice("Đã nhận diện đúng bảng đã có nhật ký. Các lần rà soát tiếp theo sẽ nối tiếp lịch sử cũ.");
      } else {
        setTableId(crypto.randomUUID());
        setCellIds(Object.fromEntries(result.cells.map(cell => [cell.row + ":" + cell.column, crypto.randomUUID()])));
        setPreviousEventIds({});
        setNotice("Đã tạo nhóm bảng mới: " + result.cells.length + " ô, " + columns + " cột. Mọi lần xác nhận/chỉnh sửa sẽ được lưu thành sự kiện riêng.");
      }
      setPendingSubmission(null);
    } catch (error) {
      setNotice(error instanceof Error ? error.message : "Không phát hiện được lưới bảng.");
    } finally {
      setBusy("");
    }
  };

  const runOcr = async () => {
    if (!analysisImage || !cells.length) return;
    const roleValues = Object.values(roles);
    if (!roles || !Object.values(roles).includes("parameter") || !Object.values(roles).includes("result")) {
      setNotice("Phải gán ít nhất một cột Chỉ tiêu và một cột Kết quả trước khi OCR.");
      return;
    }
    if (new Set(roleValues).size !== roleValues.length) {
      setNotice("Mỗi vai trò chỉ được gán cho một cột. Hãy kiểm tra lại cấu hình cột.");
      return;
    }
    setBusy("ocr");
    setNotice("Đang nhận dạng từng ô tuần tự. Kết quả vẫn cần công chức kiểm tra.");
    try {
      if (cells.length > 200) throw new Error("Vùng chọn có hơn 200 ô. Hãy thu hẹp vùng bảng hoặc chia bảng thành các phần nhỏ để tránh quá tải trình duyệt.");
      const recognizer = await createVietnameseImageRecognizer();
      let result: Awaited<ReturnType<typeof recognizeTableCells>>;
      try {
        result = await recognizeTableCells(analysisImage, cells, roles, async crop => recognizer.recognize(await cropToFile(crop)), 65);
      } finally {
        await recognizer.terminate().catch(() => undefined);
      }
      setRecognized(result.cells);
      const next: Record<string, CellDraft> = {};
      result.cells.forEach(cell => {
        const key = cell.row + ":" + cell.column;
        next[key] = { text: cell.text, originalText: cell.text, reviewed: false, reason: "" };
      });
      setDrafts(next);
      setNotice("Đã nhận dạng " + result.cells.length + " ô. Không ô nào được tự động xác nhận, kể cả khi confidence cao.");
    } catch (error) {
      setNotice(error instanceof Error ? error.message : "OCR từng ô không thành công.");
    } finally { setBusy(""); }
  };

  const updateDraft = (cell: RecognizedTableCell, patch: Partial<CellDraft>) => {
    const key = cell.row + ":" + cell.column;
    setDrafts(prev => ({ ...prev, [key]: { ...prev[key], ...patch } }));
  };

  const submitAudit = async (submission: PendingCellSubmission) => {
    setBusy("audit");
    setNotice("Đang ghi nhật ký bất biến cho từng ô vào máy chủ…");
    try {
      await auditRpc("save_attp_document_table_cell_events", {
        p_page_id: pageId,
        p_table_id: submission.tableId,
        p_submission_id: submission.submissionId,
        p_page_image_width: submission.pageImageWidth,
        p_page_image_height: submission.pageImageHeight,
        p_cells: submission.cells,
      });
      setPreviousEventIds(prev => {
        const next = { ...prev };
        submission.cells.forEach(cell => { next[cell.row_index + ":" + cell.column_index] = cell.event_id; });
        return next;
      });
      setPendingSubmission(null);
      await loadAuditHistory();
      onApply(submission.tableText, submission.reason);
      setNotice("Đã lưu nhật ký cho " + submission.cells.length + " ô, gồm giá trị OCR, giá trị công chức xác nhận, người thực hiện, thời điểm và tọa độ ô. Bảng đã được chuyển vào bản nháp trang.");
    } catch (error) {
      setPendingSubmission(submission);
      setNotice((error instanceof Error ? error.message : "Không lưu được nhật ký OCR từng ô.") + " Dữ liệu gửi được giữ nguyên cùng mã sự kiện; hãy thử lưu lại, không chỉnh sửa ô trong lúc chờ xác minh kết quả.");
    } finally { setBusy(""); }
  };

  const apply = async () => {
    if (pendingSubmission) {
      await submitAudit(pendingSubmission);
      return;
    }
    if (!recognized.length || !image || !region || !tableId) return;
    const missingReview = recognized.filter(cell => !drafts[cell.row + ":" + cell.column]?.reviewed);
    if (missingReview.length) {
      setNotice("Còn " + missingReview.length + " ô chưa được công chức đánh dấu đã kiểm tra.");
      return;
    }
    const corrected = recognized.filter(cell => drafts[cell.row + ":" + cell.column].text !== cell.text);
    const missingReason = corrected.filter(cell => !drafts[cell.row + ":" + cell.column].reason.trim());
    if (missingReason.length) {
      setNotice("Có " + missingReason.length + " ô đã sửa nhưng chưa ghi lý do chỉnh sửa.");
      return;
    }
    const lines = ["BẢNG SỐ LIỆU ĐÃ RÀ SOÁT TỪ ẢNH TRANG " + pageNumber];
    const rows: number[] = Array.from(new Set<number>(recognized.map(cell => cell.row))).sort((a: number, b: number) => a - b);
    rows.forEach(rowNo => {
      const values = recognized.filter(cell => cell.row === rowNo).sort((a, b) => a.column - b.column)
        .map(cell => drafts[cell.row + ":" + cell.column].text.trim());
      lines.push(values.join(" | "));
    });
    const reason = corrected.length
      ? "Rà soát OCR bảng theo từng ô; " + corrected.map(cell => {
          const draft = drafts[cell.row + ":" + cell.column];
          return "dòng " + (cell.row + 1) + ", cột " + (cell.column + 1) + ": " + draft.reason.trim();
        }).join("; ")
      : "Công chức đã kiểm tra từng ô của bảng OCR và đối chiếu với ảnh trang gốc.";
    const payload: AuditCellPayload[] = recognized.map(cell => {
      const key = cell.row + ":" + cell.column;
      const draft = drafts[key];
      const isCorrected = draft.text !== cell.text;
      const cellId = cellIds[key];
      if (!cellId) throw new Error("Thiếu mã định danh ổn định của ô. Hãy phát hiện bảng và OCR lại.");
      return {
        event_id: crypto.randomUUID(),
        cell_id: cellId,
        previous_event_id: previousEventIds[key] || null,
        row_index: cell.row,
        column_index: cell.column,
        column_role: cell.role || null,
        cell_x: region.x + cell.x,
        cell_y: region.y + cell.y,
        cell_width: cell.width,
        cell_height: cell.height,
        original_text: cell.text,
        reviewed_text: draft.text,
        confidence: cell.confidence,
        review_action: isCorrected ? "CORRECTED" : "CONFIRMED",
        reason: isCorrected ? draft.reason.trim() : null,
      };
    });
    const submission: PendingCellSubmission = {
      submissionId: crypto.randomUUID(),
      tableId,
      cells: payload,
      tableText: lines.join("\n"),
      reason,
      pageImageWidth: image.width,
      pageImageHeight: image.height,
    };
    setPendingSubmission(submission);
    await submitAudit(submission);
  };

  const changedCount = useMemo(() => recognized.filter(cell => {
    const draft = drafts[cell.row + ":" + cell.column];
    return draft && draft.text.trim() !== draft.originalText.trim();
  }).length, [recognized, drafts]);

  return <section className="rounded-lg border border-indigo-200 bg-indigo-50/40 p-3 space-y-3">
    <div className="flex flex-wrap items-center justify-between gap-2">
      <div><h4 className="text-sm font-semibold text-indigo-950">Rà soát OCR bảng theo từng ô</h4>
        <p className="text-xs text-indigo-900">Trang {pageNumber} · phát hiện thích ứng, có kiểm tra độ ổn định hình học; không tự suy đoán ô.</p></div>
      <div className="flex flex-wrap gap-2">
        <button type="button" disabled={disabled || !!busy || !!pendingSubmission} onClick={() => void loadPage()} className="rounded border border-indigo-700 px-3 py-1.5 text-xs font-semibold text-indigo-800 disabled:opacity-40">{busy === "load" ? "Đang tải…" : "Tải ảnh trang gốc"}</button>
        <button type="button" disabled={disabled || !!busy || !!pendingSubmission || !image} onClick={() => void detect()} className="rounded border border-indigo-700 px-3 py-1.5 text-xs font-semibold text-indigo-800 disabled:opacity-40">{busy === "detect" ? "Đang phát hiện bảng…" : "Phát hiện bảng trong vùng chọn"}</button>
      </div>
    </div>
    {image && region && <div className="rounded border bg-white p-3 space-y-2">
      <p className="text-xs font-semibold">Khoanh vùng bảng trên ảnh trang (đơn vị pixel)</p>
      <p className="text-xs text-neutral-500">Kích thước ảnh: {image.width} × {image.height} px. Mặc định là toàn trang; nên nhập vùng bao quanh bảng để các đường kẻ được đánh giá trong phạm vi bảng, không phải toàn trang.</p>
      <div className="grid grid-cols-2 gap-2 sm:grid-cols-4">
        {(["x", "y", "width", "height"] as const).map(key => <label key={key} className="text-xs">{key.toUpperCase()}
          <input type="number" min={key === "width" || key === "height" ? 2 : 0} max={key === "x" || key === "width" ? image.width : image.height} value={region[key]} onChange={event => setRegion(prev => prev ? { ...prev, [key]: Number(event.target.value) } : prev)} className="mt-1 w-full rounded border p-2" />
        </label>)}
      </div>
    </div>}
    {preview && <div className="grid gap-3 md:grid-cols-2">
      <div className="space-y-1"><p className="text-xs font-medium">Ảnh trang PDF gốc</p><img src={preview} alt={"Ảnh trang " + pageNumber + " của tài liệu gốc"} className="max-h-[520px] w-full rounded border bg-white object-contain" /></div>
      <div className="space-y-1"><p className="text-xs font-medium">Vùng bảng được chọn</p>
        {regionPreview ? <img src={regionPreview} alt="Ảnh cắt vùng bảng đã chọn" className="max-h-[520px] w-full rounded border bg-white object-contain" /> : <div className="rounded border bg-white p-3 text-xs text-neutral-700">Chưa tạo ảnh cắt vùng bảng.</div>}
        <p className="text-xs text-neutral-500">{detected ? cells.length + " ô · " + columnCount + " cột được phát hiện." : "Bảng không viền, nghiêng hoặc nhiễu có thể không được nhận diện."} Không có kết quả không đồng nghĩa tài liệu không có bảng.</p>
      </div>
    </div>}
    {detected && <>
      <div className="rounded border bg-white p-3 space-y-2">
        <p className="text-xs font-semibold">Gán vai trò cột – không tự suy đoán</p>
        <div className="grid gap-2 sm:grid-cols-2 lg:grid-cols-3">{Array.from({ length: columnCount }, (_, column) =>
          <label key={column} className="text-xs">Cột {column + 1}
            <select value={roles[column] || ""} onChange={event => setRoles(prev => {
              const next = { ...prev };
              if (event.target.value) next[column] = event.target.value as OcrTableColumnRole;
              else delete next[column];
              return next;
            })} className="mt-1 block w-full rounded border p-2">{ROLE_OPTIONS.map(option => <option key={option.value} value={option.value}>{option.label}</option>)}</select>
          </label>)}</div>
        <button type="button" disabled={!!busy || !!pendingSubmission} onClick={() => void runOcr()} className="rounded bg-indigo-800 px-3 py-2 text-xs font-semibold text-white disabled:opacity-40">{busy === "ocr" ? "Đang nhận dạng từng ô…" : "Nhận dạng OCR từng ô"}</button>
      </div>
    </>}
    {recognized.length > 0 && <div className="space-y-2">
      <div className="flex flex-wrap items-center justify-between gap-2"><p className="text-xs font-semibold">Kết quả nhận dạng và rà soát</p><span className="text-xs text-neutral-600">{recognized.length} ô · {changedCount} ô đã sửa</span></div>
      {recognized.map(cell => {
        const key = cell.row + ":" + cell.column;
        const draft = drafts[key];
        return <div key={key} className="grid gap-2 rounded border bg-white p-2 md:grid-cols-[100px_1fr_1fr]">
          <div className="text-xs text-neutral-600"><strong>Dòng {cell.row + 1}, cột {cell.column + 1}</strong><div>{cell.role ? ROLE_LABELS[cell.role] : "Chưa gán vai trò"}</div><div>Confidence: {cell.confidence.toFixed(1)}%</div><div>{cell.status === "LOW_CONFIDENCE" ? "Độ tin cậy thấp" : cell.status === "EMPTY" ? "Ô trống" : "Chờ kiểm tra"}</div></div>
          <label className="text-xs">Nội dung OCR<input readOnly value={cell.text} className="mt-1 w-full rounded border bg-neutral-50 p-2" /></label>
          <div className="space-y-1"><label className="block text-xs">Nội dung công chức xác nhận/sửa<input value={draft?.text ?? ""} disabled={!!pendingSubmission} onChange={event => updateDraft(cell, { text: event.target.value, reviewed: false })} className="mt-1 w-full rounded border p-2" /></label>
            {draft?.text.trim() !== draft?.originalText.trim() && <label className="block text-xs">Lý do sửa ô (bắt buộc)<input value={draft?.reason || ""} disabled={!!pendingSubmission} onChange={event => updateDraft(cell, { reason: event.target.value })} className="mt-1 w-full rounded border p-2" /></label>}
            <label className="flex items-center gap-2 text-xs"><input type="checkbox" checked={!!draft?.reviewed} disabled={!!pendingSubmission} onChange={event => updateDraft(cell, { reviewed: event.target.checked })} />Đã đối chiếu với ảnh gốc</label>
          </div>
        </div>;
      })}
      <button type="button" disabled={!!busy} onClick={() => void apply()} className="rounded bg-emerald-800 px-3 py-2 text-xs font-semibold text-white disabled:opacity-40">{pendingSubmission ? "Thử lưu lại đúng lần gửi trước" : "Lưu nhật ký từng ô và chuyển vào bản nháp trang"}</button>
      {pendingSubmission && <p className="text-xs text-amber-800">Đang giữ nguyên mã sự kiện và nội dung gửi để chống ghi trùng khi thử lại. Không sửa ô hoặc tải lại ảnh trong lúc chờ máy chủ xác nhận.</p>}
    </div>}
    {auditHistory.length > 0 && <details className="rounded border bg-white p-2">
      <summary className="cursor-pointer text-xs font-semibold">Lịch sử kiểm toán từng ô ({auditHistory.length} sự kiện)</summary>
      <div className="mt-2 max-h-64 space-y-2 overflow-auto">{[...auditHistory].reverse().slice(0, 100).map(event =>
        <div key={event.event_id} className="border-b pb-2 text-xs">
          <div className="font-medium">Dòng {event.row_index + 1}, cột {event.column_index + 1} · {event.review_action === "CORRECTED" ? "Đã chỉnh sửa" : "Đã xác nhận"}</div>
          <div>OCR: <span className="break-words">{event.original_text || "(trống)"}</span></div>
          <div>Đã rà soát: <span className="break-words">{event.reviewed_text || "(trống)"}</span></div>
          <div>Người thực hiện: {event.actor_display_name || event.actor_user_id} · {new Date(event.occurred_at).toLocaleString("vi-VN")}</div>
          {event.reason && <div>Lý do: {event.reason}</div>}
        </div>)}</div>
    </details>}
    <div role="status" className="rounded border bg-white p-2 text-xs text-neutral-700">{notice}</div>
  </section>;
};
