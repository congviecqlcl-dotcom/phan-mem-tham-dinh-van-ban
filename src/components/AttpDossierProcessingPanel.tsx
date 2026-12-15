import React, { useCallback, useEffect, useMemo, useState } from "react";
import { getAccessToken, getAuthConfig } from "../utils/auth";
import { recognizeScannedPdf } from "../utils/browserPdfOcr";
import { AttpTableOcrReview } from "./AttpTableOcrReview";

type DocumentItem = { id: string; name: string; type: string; storagePath?: string; size: number };
type Run = { run_id: string; run_no: number; run_status: string; started_at: string; completed_at: string | null; total_pages: number; text_layer_pages: number; ocr_pages: number; is_current: boolean; needs_review: boolean; engine_name: string; engine_version: string | null; error_message: string | null };
type Page = { page_id: string; page_number: number; extraction_source: string; recognized_text: string; confidence: number; page_status: string; review_status: string; reviewed_text: string | null; correction_note: string | null; reviewer_name: string | null; reviewed_at: string | null };
type CaseRow = { id: string; case_code: string; procedure_type: string; status: string; created_at: string };
type Lineage = { link_id: string; link_type: string; link_status: string; case_id: string; case_code: string; procedure_type: string; case_status: string; version_no: number | null; version_type: string | null; submitted_at: string | null; run_code: string | null; run_status: string | null; run_started_at: string | null };
type ProcessingPageInput = { page_number: number; extraction_source: string; recognized_text: string; confidence: number; page_status: string };
type PendingSave = { runId: string; pages: ProcessingPageInput[]; textLayerPages: number; ocrPages: number; totalPages: number; hash: string | null };

async function rpc<T>(name: string, args: Record<string, unknown>): Promise<T> {
  const { url, anonKey } = getAuthConfig();
  const token = getAccessToken();
  if (!url || !anonKey || !token) throw new Error("Phiên đăng nhập không hợp lệ. Vui lòng đăng nhập lại.");
  const response = await fetch(url.replace(/\/$/, "") + "/rest/v1/rpc/" + name, {
    method: "POST",
    headers: { apikey: anonKey, Authorization: "Bearer " + token, "Content-Type": "application/json" },
    body: JSON.stringify(args),
  });
  const payload = await response.json().catch(() => null);
  if (!response.ok) throw new Error(payload?.message || payload?.details || "Không thực hiện được thao tác nghiệp vụ (HTTP " + response.status + ").");
  return payload as T;
}

async function sha256(file: File): Promise<string | null> {
  try {
    const digest = await crypto.subtle.digest("SHA-256", await file.arrayBuffer());
    return Array.from(new Uint8Array(digest), byte => byte.toString(16).padStart(2, "0")).join("");
  } catch { return null; }
}

const fmt = (value?: string | null) => value ? new Date(value).toLocaleString("vi-VN") : "—";
const labelFrom = (labels: Record<string, string>, value: string) => labels[value] || value;
const runStatusLabel = (value: string) => labelFrom({ PROCESSING: "Đang xử lý", COMPLETED: "Đã xử lý", PARTIAL: "Một phần", FAILED: "Thất bại", CANCELLED: "Đã hủy" }, value);
const pageStatusLabel = (value: string) => labelFrom({ DAT: "Có văn bản trích xuất – chưa xác nhận", CAN_KIEM_TRA: "Cần kiểm tra", KHONG_DOC_DUOC: "Không đọc được" }, value);
const reviewStatusLabel = (value: string) => labelFrom({ PENDING: "Chờ rà soát", CONFIRMED: "Đã xác nhận", CORRECTED: "Đã chỉnh sửa", REJECTED: "Đã từ chối" }, value);
const operationLabel = (value?: string) => value ? labelFrom({ INSERT: "Tạo mới", UPDATE: "Cập nhật", DELETE: "Xóa" }, value) : "Sự kiện";
const STALE_RUN_MS = 2 * 60 * 60 * 1000;
const isStaleProcessingRun = (run: Run) => run.run_status === "PROCESSING" && Date.now() - new Date(run.started_at).getTime() >= STALE_RUN_MS;

export const AttpDossierProcessingPanel: React.FC<{ dossierId: string; documents: DocumentItem[] }> = ({ dossierId, documents }) => {
  const [runsByDoc, setRunsByDoc] = useState<Record<string, Run[]>>({});
  // Keep OCR output in component memory only; never persist unreviewed text in localStorage/sessionStorage.
  const [pendingSaves, setPendingSaves] = useState<Record<string, PendingSave>>({});
  const [selectedRun, setSelectedRun] = useState<Record<string, string>>({});
  const [pagesByRun, setPagesByRun] = useState<Record<string, Page[]>>({});
  const [drafts, setDrafts] = useState<Record<string, string>>({});
  const [reasons, setReasons] = useState<Record<string, string>>({});
  const [cases, setCases] = useState<CaseRow[]>([]);
  const [lineage, setLineage] = useState<Lineage[]>([]);
  const [timeline, setTimeline] = useState<any[]>([]);
  const [isLeader, setIsLeader] = useState(false);
  const [linkCaseId, setLinkCaseId] = useState("");
  const [linkType, setLinkType] = useState<"PRIMARY" | "RELATED">("PRIMARY");
  const [busy, setBusy] = useState("");
  const [notice, setNotice] = useState("Chưa thực hiện xử lý OCR trong phiên này.");

  const loadRuns = useCallback(async (docId: string) => {
    const data = await rpc<Run[]>("get_attp_dossier_processing_runs", { p_document_id: docId });
    setRunsByDoc(prev => ({ ...prev, [docId]: data || [] }));
    if (data?.length) setSelectedRun(prev => ({ ...prev, [docId]: prev[docId] || data[0].run_id }));
  }, []);

  const loadPages = useCallback(async (runId: string) => {
    const data = await rpc<Page[]>("get_attp_document_processing_pages", { p_run_id: runId });
    setPagesByRun(prev => ({ ...prev, [runId]: data || [] }));
    setDrafts(prev => {
      const next = { ...prev };
      (data || []).forEach(page => { next[page.page_id] = page.reviewed_text ?? page.recognized_text; });
      return next;
    });
  }, []);

  const loadTimeline = useCallback(async () => {
    const events = await rpc<any[]>("get_attp_dossier_audit_timeline", { p_dossier_id: dossierId, p_before: null, p_limit: 50 });
    setTimeline(events || []);
  }, [dossierId]);

  const loadCaseData = useCallback(async () => {
    const { url, anonKey } = getAuthConfig();
    const token = getAccessToken();
    if (!url || !anonKey || !token) return;
    const headers = { apikey: anonKey, Authorization: "Bearer " + token };
    const [roleResponse, caseResponse] = await Promise.all([
      fetch(url.replace(/\/$/, "") + "/rest/v1/user_roles?select=role_code", { headers }),
      fetch(url.replace(/\/$/, "") + "/rest/v1/cases?select=id,case_code,procedure_type,status,created_at&order=created_at.desc", { headers }),
    ]);
    if (roleResponse.ok) {
      const roles = await roleResponse.json();
      setIsLeader(Array.isArray(roles) && roles.some((row: any) => row.role_code === "LANH_DAO" || row.role_code === "QUAN_TRI"));
    }
    if (caseResponse.ok) setCases(await caseResponse.json());
    const [links] = await Promise.all([
      rpc<Lineage[]>("get_attp_dossier_case_lineage", { p_dossier_id: dossierId }),
      loadTimeline(),
    ]);
    setLineage(links || []);
  }, [dossierId, loadTimeline]);

  useEffect(() => {
    let active = true;
    Promise.all([loadCaseData(), ...documents.filter(d => d.storagePath && /\.pdf$/i.test(d.name)).map(d => loadRuns(d.id))])
      .catch(error => { if (active) setNotice(error instanceof Error ? error.message : "Không tải được dữ liệu xử lý hồ sơ."); });
    return () => { active = false; };
  }, [documents, loadCaseData, loadRuns]);

  useEffect(() => {
    Object.values(selectedRun).forEach(runId => {
      if (runId && !pagesByRun[runId]) void loadPages(runId).catch(error => setNotice(error instanceof Error ? error.message : "Không tải được nội dung các trang."));
    });
  }, [selectedRun, pagesByRun, loadPages]);

  const pdfDocuments = useMemo(() => documents.filter(d => d.storagePath && (/\.pdf$/i.test(d.name) || d.type === "application/pdf")), [documents]);

  const persistRunResult = async (doc: DocumentItem, pending: PendingSave) => {
    try {
      await rpc<void>("save_attp_document_processing_pages", {
        p_run_id: pending.runId, p_pages: pending.pages, p_run_status: "COMPLETED",
        p_text_layer_pages: pending.textLayerPages, p_ocr_pages: pending.ocrPages,
        p_error_code: null, p_error_message: null,
      });
    } catch (saveError) {
      // A lost HTTP response can occur after PostgreSQL committed. Read the run before offering retry.
      let latest: Run[];
      try {
        latest = await rpc<Run[]>("get_attp_dossier_processing_runs", { p_document_id: doc.id });
      } catch {
        setPendingSaves(prev => ({ ...prev, [doc.id]: pending }));
        throw saveError;
      }
      const saved = (latest || []).find(run => run.run_id === pending.runId && run.run_status !== "PROCESSING");
      if (!saved) {
        setPendingSaves(prev => ({ ...prev, [doc.id]: pending }));
        throw saveError;
      }
      setPendingSaves(prev => { const next = { ...prev }; delete next[doc.id]; return next; });
      setRunsByDoc(prev => ({ ...prev, [doc.id]: latest || [] }));
      setSelectedRun(prev => ({ ...prev, [doc.id]: pending.runId }));
      try {
        await loadPages(pending.runId);
        setNotice("Máy chủ đã ghi nhận lượt xử lý dù phản hồi mạng bị gián đoạn. Đã tải lại kết quả; vui lòng rà soát từng trang.");
      } catch {
        setNotice("Máy chủ đã ghi nhận lượt xử lý. Không tải lại được nội dung trang; hãy chọn lại lượt xử lý trong lịch sử để tải dữ liệu.");
      }
      return;
    }

    setPendingSaves(prev => { const next = { ...prev }; delete next[doc.id]; return next; });
    try {
      await loadRuns(doc.id);
      setSelectedRun(prev => ({ ...prev, [doc.id]: pending.runId }));
      await loadPages(pending.runId);
      setNotice("Đã lưu lượt xử lý #" + pending.runId + ". " + pending.totalPages + " trang đang chờ công chức rà soát; mã SHA-256 " + (pending.hash || "không tính được") + ". Chưa đưa nội dung vào hồ sơ thẩm định.");
    } catch {
      setNotice("Đã lưu kết quả OCR lên máy chủ nhưng không tải lại được lịch sử/trang. Hãy tải lại dữ liệu hồ sơ; không cần chạy OCR lại.");
    }
  };

  const retryPendingSave = async (doc: DocumentItem) => {
    const pending = pendingSaves[doc.id];
    if (!pending) return;
    setBusy("save:" + doc.id);
    setNotice("Đang thử lưu lại kết quả OCR còn giữ trong bộ nhớ của phiên làm việc…");
    try {
      await persistRunResult(doc, pending);
    } catch (error) {
      setNotice("Chưa lưu được kết quả. Dữ liệu OCR vẫn được giữ trong bộ nhớ của tab hiện tại; không đóng hoặc tải lại trang. Chi tiết: " + (error instanceof Error ? error.message : "lỗi không xác định"));
    } finally { setBusy(""); }
  };

  const markRunInterrupted = async (doc: DocumentItem, run: Run) => {
    if (!isStaleProcessingRun(run)) return;
    if (!window.confirm("Lượt xử lý này đã ở trạng thái Đang xử lý quá 2 giờ. Chỉ đánh dấu gián đoạn khi chắc chắn không còn tiến trình OCR đang chạy ở tab khác. Hệ thống không thể khôi phục văn bản OCR chưa được gửi lên máy chủ. Tiếp tục?")) return;
    setBusy("recover:" + run.run_id);
    try {
      await rpc<void>("mark_attp_document_processing_run_interrupted", { p_run_id: run.run_id });
      await loadRuns(doc.id);
      await loadTimeline();
      setNotice("Đã đánh dấu lượt xử lý bị gián đoạn. Không có nội dung OCR chưa lưu nào được phục hồi; hãy mở một lượt OCR mới nếu cần xử lý lại.");
    } catch (error) {
      setNotice(error instanceof Error ? error.message : "Không thể đánh dấu lượt xử lý bị gián đoạn.");
    } finally { setBusy(""); }
  };

  const processPdf = async (doc: DocumentItem) => {
    if (!doc.storagePath) return;
    setBusy(doc.id); setNotice("Đang tải tệp gốc từ kho riêng tư và xử lý OCR trong trình duyệt…");
    let runCreated = false;
    try {
      const { url, anonKey } = getAuthConfig();
      const token = getAccessToken();
      if (!url || !anonKey || !token) throw new Error("Phiên đăng nhập không hợp lệ.");
      const path = doc.storagePath.split("/").map(encodeURIComponent).join("/");
      const response = await fetch(url.replace(/\/$/, "") + "/storage/v1/object/attp-dossiers-private/" + path, { headers: { apikey: anonKey, Authorization: "Bearer " + token } });
      if (!response.ok) throw new Error("Không đọc được tệp gốc từ kho riêng tư (HTTP " + response.status + ").");
      const file = new File([await response.blob()], doc.name, { type: "application/pdf" });
      const result = await recognizeScannedPdf(file);
      const hash = await sha256(file);
      const runId = await rpc<string>("start_attp_document_processing_run", {
        p_dossier_id: dossierId, p_document_id: doc.id, p_processing_type: "PDF_HYBRID_OCR",
        p_engine_name: "PDF.js + Tesseract.js (trình duyệt)", p_engine_version: "pdfjs-dist 3.11.174; tesseract.js 6.0.1",
        p_language_code: "vie", p_file_sha256: hash, p_total_pages: result.pages.length,
      });
      runCreated = true;
      const pages: ProcessingPageInput[] = result.pages.map(page => ({
        page_number: page.page, extraction_source: page.source === "lop_van_ban" ? "LOP_VAN_BAN" : "OCR",
        recognized_text: page.text, confidence: page.confidence,
        page_status: page.status === "dat" ? "DAT" : page.status === "can_kiem_tra" ? "CAN_KIEM_TRA" : "KHONG_DOC_DUOC",
      }));
      const pending: PendingSave = {
        runId, pages, textLayerPages: result.textLayerPageCount,
        ocrPages: result.ocrPageCount, totalPages: result.pages.length, hash,
      };
      setPendingSaves(prev => ({ ...prev, [doc.id]: pending }));
      await persistRunResult(doc, pending);
    } catch (error) {
      const detail = error instanceof Error ? error.message : "lỗi không xác định";
      if (runCreated) {
        setNotice("Đã tạo lượt OCR nhưng có lỗi trong bước lưu/tải lại. Nếu xuất hiện nút “Thử lưu lại kết quả OCR”, hãy dùng nút đó và không đóng tab; nếu không có nút này, hãy kiểm tra lịch sử lượt xử lý trước khi chạy lại. Chi tiết: " + detail);
      } else {
        setNotice(detail || "Không xử lý được PDF.");
      }
    } finally { setBusy(""); }
  };

  const reviewPage = async (page: Page, status: "CONFIRMED" | "CORRECTED" | "REJECTED") => {
    const reason = (reasons[page.page_id] || "").trim();
    const text = drafts[page.page_id] ?? page.recognized_text;
    if (status === "CORRECTED" && (!text.trim() || !reason)) { setNotice("Khi chỉnh sửa phải nhập nội dung đúng và lý do chỉnh sửa."); return; }
    if (status === "REJECTED" && !reason) { setNotice("Khi từ chối kết quả nhận dạng phải ghi rõ lý do."); return; }
    setBusy(page.page_id);
    try {
      await rpc<void>("review_attp_document_processing_page", {
        p_page_id: page.page_id, p_review_status: status,
        p_reviewed_text: status === "REJECTED" ? null : text,
        p_reason: reason || null,
      });
      const runId = Object.entries(pagesByRun as Record<string, Page[]>).find(([, rows]) => rows.some(row => row.page_id === page.page_id))?.[0];
      if (runId) await loadPages(runId);
      await loadTimeline();
      setNotice(status === "CONFIRMED" ? "Đã xác nhận trang " + page.page_number + "." : status === "CORRECTED" ? "Đã lưu nội dung chỉnh sửa trang " + page.page_number + "." : "Đã ghi nhận từ chối trang " + page.page_number + ".");
    } catch (error) { setNotice(error instanceof Error ? error.message : "Không lưu được kết quả rà soát trang."); }
    finally { setBusy(""); }
  };

  const finalizeRun = async (runId: string) => {
    const pages = pagesByRun[runId] || [];
    if (!pages.length || pages.length !== pages.filter(p => p.review_status === "CONFIRMED" || p.review_status === "CORRECTED").length) {
      setNotice("Chưa thể hoàn tất: phải xác nhận hoặc chỉnh sửa toàn bộ trang; không còn trang đang chờ hoặc bị từ chối."); return;
    }
    if (!window.confirm("Xác nhận hoàn tất lượt OCR? Nội dung đã xác nhận của toàn bộ trang sẽ được ghi vào trường văn bản trích xuất của tài liệu.")) return;
    setBusy(runId);
    try {
      await rpc<void>("finalize_attp_document_processing_run", { p_run_id: runId });
      const doc = pdfDocuments.find(d => (runsByDoc[d.id] || []).some(r => r.run_id === runId));
      if (doc) await loadRuns(doc.id);
      await loadPages(runId);
      setNotice("Đã hoàn tất lượt xử lý. Nội dung sau xác nhận được đưa vào hồ sơ làm việc; công chức vẫn phải thẩm định nội dung và căn cứ pháp lý.");
    } catch (error) { setNotice(error instanceof Error ? error.message : "Không hoàn tất được lượt xử lý."); }
    finally { setBusy(""); }
  };

  const linkCase = async () => {
    if (!isLeader || !linkCaseId) return;
    setBusy("link");
    try {
      await rpc<string>("link_attp_dossier_case", { p_dossier_id: dossierId, p_case_id: linkCaseId, p_link_type: linkType, p_note: "Liên kết do lãnh đạo lựa chọn trên giao diện hồ sơ ATTP." });
      setLinkCaseId("");
      const rows = await rpc<Lineage[]>("get_attp_dossier_case_lineage", { p_dossier_id: dossierId });
      setLineage(rows || []);
      await loadTimeline();
      setNotice("Đã ghi nhận liên kết hồ sơ theo lựa chọn của lãnh đạo.");
    } catch (error) { setNotice(error instanceof Error ? error.message : "Không thiết lập được liên kết hồ sơ."); }
    finally { setBusy(""); }
  };

  const revokeLink = async (linkId: string) => {
    const reason = window.prompt("Nhập lý do hủy liên kết:");
    if (!reason?.trim()) return;
    setBusy(linkId);
    try {
      await rpc<void>("revoke_attp_dossier_case_link", { p_link_id: linkId, p_reason: reason.trim() });
      setLineage(await rpc<Lineage[]>("get_attp_dossier_case_lineage", { p_dossier_id: dossierId }));
      await loadTimeline();
      setNotice("Đã ghi nhận hủy liên kết và lý do.");
    } catch (error) { setNotice(error instanceof Error ? error.message : "Không hủy được liên kết."); }
    finally { setBusy(""); }
  };

  return <div className="space-y-4">
    <section className="rounded-xl border border-sky-200 bg-sky-50 p-4 space-y-3">
      <div><h3 className="font-semibold text-sky-950">Xử lý PDF theo từng trang</h3><p className="text-xs text-sky-900">OCR chạy trong trình duyệt; dữ liệu trang được lưu riêng theo từng lượt. Độ tin cậy chỉ là chỉ báo kỹ thuật, không thay thế việc đối chiếu bản gốc.</p></div>
      {pdfDocuments.length === 0 ? <p className="text-sm text-neutral-500">Hồ sơ chưa có tệp PDF có đường dẫn lưu trữ.</p> : pdfDocuments.map(doc => <div key={doc.id} className="rounded-lg border bg-white p-3 space-y-2">
        <div className="flex flex-wrap items-center justify-between gap-2"><div className="min-w-0"><div className="font-medium text-sm truncate">{doc.name}</div><div className="text-xs text-neutral-500">{Math.ceil(doc.size / 1024)} KB · {runsByDoc[doc.id]?.length || 0} lượt xử lý đã lưu</div></div>
          <button disabled={!!busy} onClick={() => void processPdf(doc)} className="rounded-lg bg-sky-800 px-3 py-2 text-xs font-semibold text-white disabled:opacity-50">{busy === doc.id ? "Đang xử lý…" : "Xử lý / OCR lại"}</button></div>
        {pendingSaves[doc.id] && <div className="rounded border border-amber-300 bg-amber-50 p-3 text-xs text-amber-900 space-y-2">
          <p>Kết quả OCR đã tạo nhưng chưa xác nhận lưu thành công. Nội dung đang được giữ tạm trong bộ nhớ tab này, chưa đưa vào hồ sơ thẩm định.</p>
          <button disabled={!!busy} onClick={() => void retryPendingSave(doc)} className="rounded bg-amber-700 px-3 py-2 font-semibold text-white disabled:opacity-50">{busy === "save:" + doc.id ? "Đang thử lưu…" : "Thử lưu lại kết quả OCR"}</button>
        </div>}
        {(runsByDoc[doc.id] || []).length > 0 && <div className="space-y-2">
          <label className="block text-xs font-medium">Lịch sử xử lý<select className="ml-2 rounded border p-1" value={selectedRun[doc.id] || ""} onChange={e => setSelectedRun(prev => ({ ...prev, [doc.id]: e.target.value }))}>{(runsByDoc[doc.id] || []).map(run => <option key={run.run_id} value={run.run_id}>Lượt #{run.run_no} · {runStatusLabel(run.run_status)} · {fmt(run.started_at)}{run.is_current ? " · Hiện hành" : ""}</option>)}</select></label>
          {(() => {
            const activeRun = (runsByDoc[doc.id] || []).find(run => run.run_id === selectedRun[doc.id]);
            return activeRun && isStaleProcessingRun(activeRun) ? <div className="rounded border border-amber-300 bg-amber-50 p-3 text-xs text-amber-900 space-y-2">
              <p>Lượt này đã ở trạng thái “Đang xử lý” ít nhất 2 giờ. Có thể đây là lượt bị gián đoạn, nhưng hệ thống không thể tự xác định tab cũ còn đang chạy hay không.</p>
              <button disabled={!!busy} onClick={() => void markRunInterrupted(doc, activeRun)} className="rounded bg-amber-700 px-3 py-2 font-semibold text-white disabled:opacity-50">Đánh dấu lượt bị gián đoạn</button>
            </div> : null;
          })()}
          {(pagesByRun[selectedRun[doc.id]] || []).map(page => <article key={page.page_id} className="rounded-lg border border-neutral-200 p-3 space-y-2">
            <div className="flex flex-wrap items-center justify-between gap-2 text-xs"><strong>Trang {page.page_number}</strong><span>{page.extraction_source === "OCR" ? "Nhận dạng ảnh · Confidence OCR " + Number(page.confidence).toFixed(1) + "%" : "Lớp văn bản PDF · Không áp dụng confidence OCR"} · {pageStatusLabel(page.page_status)} · {reviewStatusLabel(page.review_status)}</span></div>
            {page.extraction_source === "OCR" && <AttpTableOcrReview
              documentName={doc.name}
              storagePath={doc.storagePath}
              pageNumber={page.page_number}
              pageId={page.page_id}
              disabled={!!busy}
              onApply={(tableText, reason) => {
                const current = drafts[page.page_id] ?? page.reviewed_text ?? page.recognized_text;
                const marker = "BẢNG SỐ LIỆU ĐÃ RÀ SOÁT TỪ ẢNH TRANG";
                const base = current.includes(marker) ? current.slice(0, current.indexOf(marker)).trimEnd() : current.trimEnd();
                setDrafts(prev => ({ ...prev, [page.page_id]: [base, tableText].filter(Boolean).join("\\n\\n") }));
                setReasons(prev => ({ ...prev, [page.page_id]: reason }));
              }}
            />}
            <textarea value={drafts[page.page_id] ?? page.reviewed_text ?? page.recognized_text} onChange={e => setDrafts(prev => ({ ...prev, [page.page_id]: e.target.value }))} rows={5} className="w-full rounded border p-2 text-xs" />
            <input value={reasons[page.page_id] || page.correction_note || ""} onChange={e => setReasons(prev => ({ ...prev, [page.page_id]: e.target.value }))} placeholder="Lý do chỉnh sửa/từ chối (bắt buộc với hai thao tác này)" className="w-full rounded border p-2 text-xs" />
            <div className="flex flex-wrap gap-2"><button disabled={!!busy || page.review_status !== "PENDING" && page.review_status !== "REJECTED"} onClick={() => void reviewPage(page,"CONFIRMED")} className="rounded bg-emerald-700 px-3 py-1.5 text-xs text-white disabled:opacity-40">Xác nhận đúng</button><button disabled={!!busy || page.review_status !== "PENDING" && page.review_status !== "REJECTED"} onClick={() => void reviewPage(page,"CORRECTED")} className="rounded bg-amber-600 px-3 py-1.5 text-xs text-white disabled:opacity-40">Lưu nội dung sửa</button><button disabled={!!busy || page.review_status !== "PENDING" && page.review_status !== "REJECTED"} onClick={() => void reviewPage(page,"REJECTED")} className="rounded bg-red-700 px-3 py-1.5 text-xs text-white disabled:opacity-40">Từ chối kết quả</button></div>
            {page.reviewed_at && <p className="text-xs text-neutral-500">Đã rà soát: {page.reviewer_name || "Công chức"} · {fmt(page.reviewed_at)} · {page.correction_note || ""}</p>}
          </article>)}
          {selectedRun[doc.id] && <button disabled={!!busy} onClick={() => void finalizeRun(selectedRun[doc.id])} className="rounded-lg border border-emerald-700 px-3 py-2 text-xs font-semibold text-emerald-800 disabled:opacity-50">Hoàn tất lượt xử lý sau khi rà soát đủ trang</button>}
        </div>}
      </div>)}
    </section>
    <section className="rounded-xl border bg-white p-4 space-y-3">
      <div><h3 className="font-semibold">Liên kết hồ sơ ATTP với hồ sơ thẩm định</h3><p className="text-xs text-neutral-500">Không tự động ghép. Lãnh đạo phải xác định hồ sơ chính (PRIMARY) hoặc liên quan (RELATED) dựa trên mã hồ sơ và nghiệp vụ.</p></div>
      {isLeader ? <div className="flex flex-wrap gap-2"><select value={linkCaseId} onChange={e => setLinkCaseId(e.target.value)} className="min-w-64 flex-1 rounded border p-2 text-sm"><option value="">Chọn hồ sơ thẩm định cần liên kết…</option>{cases.map(item => <option key={item.id} value={item.id}>{item.case_code} · {item.procedure_type} · {item.status}</option>)}</select><select value={linkType} onChange={e => setLinkType(e.target.value as "PRIMARY"|"RELATED")} className="rounded border p-2 text-sm"><option value="PRIMARY">Liên kết chính</option><option value="RELATED">Liên kết liên quan</option></select><button disabled={!linkCaseId || !!busy} onClick={() => void linkCase()} className="rounded bg-neutral-900 px-3 py-2 text-sm text-white disabled:opacity-50">Thiết lập liên kết</button></div> : <p className="text-xs text-amber-800">Chỉ tài khoản có vai trò lãnh đạo hoặc quản trị mới được thiết lập/hủy liên kết. Tài khoản hiện tại chỉ xem được liên kết nếu có quyền hồ sơ.</p>}
      {cases.length > 1 && <p className="text-xs text-amber-800">Có {cases.length} hồ sơ thẩm định trong danh sách. Không chọn sẵn; cần đối chiếu mã hồ sơ, thủ tục và tình trạng trước khi xác lập.</p>}
      {lineage.length ? <div className="space-y-2">{lineage.map(item => <div key={item.link_id + ":" + (item.version_no ?? "none")} className="rounded border p-3 text-xs"><div className="font-semibold">{item.case_code} · {item.link_type === "PRIMARY" ? "Liên kết chính" : "Liên kết liên quan"} · {item.link_status}</div><div>{item.procedure_type} · {item.case_status}</div><div>Phiên bản: {item.version_no ?? "Chưa có"} {item.version_type || ""} · Nộp: {fmt(item.submitted_at)}</div><div>Lượt thẩm định: {item.run_code || "Chưa có"} · {item.run_status || "—"} · {fmt(item.run_started_at)}</div>{isLeader && item.link_status === "ACTIVE" && <button disabled={!!busy} onClick={() => void revokeLink(item.link_id)} className="mt-2 text-red-700 underline">Hủy liên kết (bắt buộc nêu lý do)</button>}</div>)}</div> : <p className="text-xs text-neutral-500">Chưa có liên kết nào được xác lập.</p>}
    </section>
    <section className="rounded-xl border bg-white p-4 space-y-2"><h3 className="font-semibold">Nhật ký xử lý hồ sơ</h3>{timeline.length ? timeline.map((event:any) => <div key={event.event_id} className="border-l-2 border-neutral-300 pl-3 py-1 text-xs"><div className="font-medium">{operationLabel(event.operation)} · {event.entity_table}</div><div>{event.actor_display_name || event.actor_source} · {fmt(event.occurred_at)}</div><div className="text-neutral-500">Trường thay đổi: {(event.changed_fields || []).join(", ") || "—"}</div></div>) : <p className="text-xs text-neutral-500">Chưa có sự kiện nhật ký hoặc tài khoản không có quyền xem.</p>}</section>
    <div role="status" className="rounded border bg-neutral-50 p-2 text-xs text-neutral-600">{notice}</div>
  </div>;
};
