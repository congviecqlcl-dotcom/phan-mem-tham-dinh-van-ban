import { describe, expect, test } from "bun:test";
import { removeDigitalSignatureMetadata, shouldOcrPdfPage } from "./browserPdfOcr";

const signatureOnly = `Ký bởi: Đinh Thị Thanh Hà
Cơ quan: SỞ NÔNG NGHIỆP VÀ MÔI TRƯỜNG, ỦY BAN NHÂN DÂN TỈNH PHÚ THỌ
Ngày ký: 18-06-2026 15:31:15 +07:00`;

describe("PDF page text-layer classification", () => {
  test("triggers OCR for a digital-signature-only text layer", () => {
    expect(signatureOnly.length).toBeGreaterThan(120);
    expect((signatureOnly.match(/[\p{L}\p{N}]/gu) || []).length).toBeGreaterThan(60);
    expect(removeDigitalSignatureMetadata(signatureOnly)).toBe("");
    expect(shouldOcrPdfPage(signatureOnly)).toBe(true);
  });
  test("preserves substantive text after signature metadata", () => {
    const text = signatureOnly + "\n\nĐƠN ĐỀ NGHỊ CẤP GIẤY CHỨNG NHẬN CƠ SỞ ĐỦ ĐIỀU KIỆN AN TOÀN THỰC PHẨM. Tên cơ sở sản xuất kinh doanh và địa chỉ. Người đại diện theo pháp luật, mã số đăng ký kinh doanh, quy mô hoạt động, diện tích khu vực sản xuất, quy trình bảo đảm an toàn thực phẩm và danh mục thiết bị.";
    expect(removeDigitalSignatureMetadata(text)).toContain("ĐƠN ĐỀ NGHỊ");
    expect(shouldOcrPdfPage(text)).toBe(false);
  });
  test("triggers OCR for empty or sparse pages", () => {
    expect(shouldOcrPdfPage("Trang 1")).toBe(true);
    expect(shouldOcrPdfPage("")).toBe(true);
  });
  test("does not OCR a sufficiently substantive text layer", () => {
    const body = "CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM. ĐƠN ĐỀ NGHỊ CẤP GIẤY CHỨNG NHẬN CƠ SỞ ĐỦ ĐIỀU KIỆN AN TOÀN THỰC PHẨM. Tên cơ sở sản xuất kinh doanh: Công ty thực phẩm. Địa chỉ trụ sở và địa điểm sản xuất. Người đại diện theo pháp luật, ngành nghề kinh doanh, quy mô và điều kiện sản xuất. Hồ sơ kèm theo gồm bản sao đăng ký kinh doanh, thuyết minh cơ sở vật chất, trang thiết bị và quy trình bảo đảm an toàn thực phẩm.";
    expect(shouldOcrPdfPage(body)).toBe(false);
  });
});
