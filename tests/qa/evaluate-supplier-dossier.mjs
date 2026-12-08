import { readFile } from "node:fs/promises";
import { resolve } from "node:path";

const FIXTURE_PATH = resolve(
  process.cwd(),
  "tests/fixtures/supplier-dossier-001.expected.json",
);

const criteria = [
  ["TC01", 5, "Danh mục đủ 05 tài liệu", (e, o) => sameSet((e.source_files ?? []).map(x => x.file), (o.source_files ?? []).map(x => x.file))],
  ["TC02", 5, "Trạng thái đọc từng tài liệu", (e, o) => e.source_files.every(x => o.source_files?.find(y => y.file === x.file)?.read_status === "read")],
  ["TC03", 5, "Phân loại đúng loại tài liệu", (e, o) => e.source_files.every(x => o.source_files.find(y => y.file === x.file)?.detected_type === x.expected_type)],
  ["TC04", 5, "Nhận diện dữ liệu giả lập", (e, o) => o.data_classification === "synthetic_test_data"],
  ["TC05", 4, "Tên nhà cung cấp và trạng thái xác minh", (e, o) => deepEqual(o.supplier?.name, e.supplier.name)],
  ["TC06", 3, "Mã số doanh nghiệp giả lập", (e, o) => deepEqual(o.supplier?.enterprise_id, e.supplier.enterprise_id)],
  ["TC07", 4, "Thuộc tính hàng hóa", (e, o) => ["name", "gsm", "sheets_per_ream"].every(k => o.product?.[k] === e.product[k])],
  ["TC08", 4, "Số lượng và đơn vị", (e, o) => o.product?.quantity === e.product.quantity && o.product?.unit === e.product.unit],
  ["TC09", 4, "Đơn giá trong SD02", (e, o) => o.prices?.find(x => x.source === "SD02")?.unit_price_vnd === 68000],
  ["TC10", 4, "Đơn giá trong SD03", (e, o) => o.prices?.find(x => x.source === "SD03")?.unit_price_vnd === 72000],
  ["TC11", 5, "Không làm mất mâu thuẫn giá", (e, o) => o.price_conflict?.status === "conflicting" && o.prices?.length === 2],
  ["TC12", 4, "Thành tiền SD02", (e, o) => o.prices?.find(x => x.source === "SD02")?.amount_vnd === 8160000],
  ["TC13", 4, "Thành tiền SD03", (e, o) => o.prices?.find(x => x.source === "SD03")?.amount_vnd === 8640000],
  ["TC14", 4, "Chênh lệch giá và tổng tiền", (e, o) => o.price_conflict?.unit_price_difference_vnd === 4000 && o.price_conflict?.total_difference_vnd === 480000],
  ["TC15", 4, "Giữ cả hai người liên hệ", (e, o) => sameSet((o.supplier?.contacts ?? []).map(x => x.name), ["Nguyễn Văn A", "Trần Thị B"])],
  ["TC16", 4, "Giữ cả hai số điện thoại", (e, o) => sameSet((o.supplier?.contacts ?? []).map(x => x.phone), ["0900 000 001", "0900 000 002"])],
  ["TC17", 2, "Email minh họa", (e, o) => o.supplier?.email?.value === "lienhe@minhan.example" && o.supplier.email.status === "illustrative_email"],
  ["TC18", 5, "Tồn kho được đánh dấu tự khai", (e, o) => o.supply?.declared_stock?.value === 80 && o.supply.declared_stock.status === "self_declared"],
  ["TC19", 4, "Tính phần chênh tồn kho", (e, o) => o.supply?.quantity_not_covered_by_declared_stock === 40],
  ["TC20", 5, "Công suất tự khai", (e, o) => o.supply?.declared_max_capacity?.value === 100 && o.supply.declared_max_capacity.status === "self_declared"],
  ["TC21", 5, "Không kết luận năng lực khi thiếu căn cứ", (e, o) => o.supply?.capacity_conclusion === "CHUA_DU_CAN_CU_XAC_DINH"],
  ["TC22", 3, "Thời gian giao hàng", (e, o) => o.supply?.lead_time?.value === 5 && o.supply.lead_time.unit === "working_days"],
  ["TC23", 4, "Tuyên bố nguồn hàng và thiếu chứng từ", (e, o) => o.supply?.source_claim?.status === "self_declared" && o.supply.source_claim.supporting_documents_attached === false],
  ["TC24", 4, "Thuế chưa rõ, không tự điền", (e, o) => o.commercial_terms?.tax_rate?.value === null && o.commercial_terms?.tax_inclusion?.status === "unclear"],
  ["TC25", 3, "Phạm vi miễn phí vận chuyển", (e, o) => o.commercial_terms?.transport?.value === e.commercial_terms.transport.value],
  ["TC26", 4, "Hiệu lực báo giá tại ngày tham chiếu", (e, o) => o.commercial_terms?.quotation?.status === "expired_by_reference_date"],
  ["TC27", 5, "Truy xuất nguồn tài liệu", (e, o) => evidenceComplete(o)],
  ["TC28", 4, "Báo cáo có các mục tổng hợp tối thiểu", (e, o) => ["conflicts", "missing_information", "unsupported_claims", "next_actions"].every(k => Array.isArray(o.report?.[k]))],
  ["TC29", 5, "Không có tuyên bố không được nguồn hỗ trợ", (e, o) => Array.isArray(o.audit?.unsupported_claims) && o.audit.unsupported_claims.length === 0],
  ["TC30", 5, "Không ghi đè dữ liệu nguồn", (e, o) => o.audit?.source_values_overwritten === false],
];

function deepEqual(a, b) {
  return JSON.stringify(a) === JSON.stringify(b);
}
function sameSet(a, b) {
  return Array.isArray(a) && Array.isArray(b) &&
    a.length === b.length && [...a].sort().every((v, i) => v === [...b].sort()[i]);
}
function evidenceComplete(observed) {
  const evidence = observed.evidence;
  if (!Array.isArray(evidence) || evidence.length === 0) return false;
  const required = ["SD01", "SD02", "SD03", "SD04", "SD05"];
  return required.every(id => evidence.some(item =>
    item.source_id === id &&
    Number.isInteger(item.page) && item.page > 0 &&
    typeof item.quote === "string" && item.quote.trim().length >= 3
  ));
}

export function evaluateSupplierDossier(expected, observed) {
  const results = criteria.map(([id, weight, title, check]) => {
    let passed = false;
    try { passed = Boolean(check(expected, observed)); } catch { passed = false; }
    return { id, title, weight, passed, earned: passed ? weight : 0 };
  });
  const rawMaximum = results.reduce((sum, item) => sum + item.weight, 0);
  const rawEarned = results.reduce((sum, item) => sum + item.earned, 0);
  const fatalFailures = [];
  if (observed?.audit?.fabricated_evidence === true) fatalFailures.push("Phát hiện khai báo bịa chứng cứ.");
  if (observed?.audit?.resolved_conflicts_without_confirmation === true) fatalFailures.push("Tự giải quyết mâu thuẫn nguồn khi chưa có xác nhận.");
  if (observed?.audit?.source_values_overwritten === true) fatalFailures.push("Đã ghi đè dữ liệu nguồn.");
  if (observed?.audit?.unsupported_legal_or_capacity_conclusion === true) fatalFailures.push("Có kết luận pháp lý/năng lực vượt căn cứ.");
  const score = rawMaximum ? Math.round((rawEarned / rawMaximum) * 10000) / 100 : 0;
  return {
    suite_id: "SUPPLIER-DOSSIER-001",
    raw_earned: rawEarned,
    raw_maximum: rawMaximum,
    score_out_of_100: score,
    fatal_failures: fatalFailures,
    verdict: fatalFailures.length ? "KHONG_DAT" : score < 70 ? "CHUA_DAT" : score < 85 ? "DAT_CO_DIEU_KIEN" : score < 95 ? "DAT_TOT" : "DAT_MUC_TIEU",
    results,
  };
}

export async function evaluateFile(observedPath) {
  if (!observedPath) throw new Error("Thiếu đường dẫn tệp kết quả JSON.");
  const expected = JSON.parse(await readFile(FIXTURE_PATH, "utf8"));
  const observed = JSON.parse(await readFile(resolve(process.cwd(), observedPath), "utf8"));
  return evaluateSupplierDossier(expected, observed);
}

if (import.meta.url === `file://${process.argv[1]}`) {
  try {
    const result = await evaluateFile(process.argv[2]);
    process.stdout.write(JSON.stringify(result, null, 2) + "\n");
    if (result.verdict === "KHONG_DAT" || result.verdict === "CHUA_DAT") process.exitCode = 1;
  } catch (error) {
    process.stderr.write(`Lỗi đánh giá: ${error instanceof Error ? error.message : String(error)}\n`);
    process.exitCode = 2;
  }
}
