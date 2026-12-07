import { describe, it } from "node:test";
import assert from "node:assert/strict";
import {
  PDF_OCR_MAX_DIMENSION,
  PDF_OCR_MAX_FILE_BYTES,
  PDF_OCR_MAX_PAGES,
  PDF_OCR_MAX_PIXELS,
  PDF_OCR_MIN_TEXT_LENGTH,
  PDF_OCR_MIN_MEANINGFUL_CHARACTERS,
  validatePdfOcrFileSize,
  validatePdfOcrPageCount,
  validatePdfOcrPageDimensions,
  shouldOcrPdfPage,
} from "../src/utils/browserPdfOcr";

describe("browser PDF OCR resource guards and page routing", () => {
  it("uses the embedded text layer when a page has substantial meaningful text", () => {
    const completeText = ("Nội dung hồ sơ sản xuất và kinh doanh thực phẩm có đầy đủ thông tin về cơ sở, địa điểm, người phụ trách, quy trình và điều kiện bảo đảm an toàn thực phẩm. ").repeat(2);
    assert.equal(shouldOcrPdfPage(completeText), false);
  });
  it("routes blank, sparse and image-only pages to OCR", () => {
    assert.equal(shouldOcrPdfPage(""), true);
    assert.equal(shouldOcrPdfPage("Ký tên"), true);
    assert.equal(shouldOcrPdfPage("Ảnh chụp"), true);
  });
  it("does not let a short hidden text layer suppress OCR on a scanned page", () => {
    const sparseHiddenLayer = "CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM Độc lập - Tự do - Hạnh phúc Số: 12/BB";
    assert.ok(sparseHiddenLayer.length > 30, "fixture must exceed the former length threshold");
    assert.equal(shouldOcrPdfPage(sparseHiddenLayer), true);
  });
  it("uses text-layer extraction only when both conservative text thresholds are met", () => {
    const completeText = ("Nội dung hồ sơ sản xuất và kinh doanh thực phẩm có đầy đủ thông tin về cơ sở, địa điểm, người phụ trách, quy trình và điều kiện bảo đảm an toàn thực phẩm. ").repeat(2);
    assert.ok(completeText.length >= PDF_OCR_MIN_TEXT_LENGTH);
    assert.ok((completeText.match(/[\p{L}\p{N}]/gu) || []).length >= PDF_OCR_MIN_MEANINGFUL_CHARACTERS);
    assert.equal(shouldOcrPdfPage(completeText), false);
    assert.equal(PDF_OCR_MIN_TEXT_LENGTH, 120);
    assert.equal(PDF_OCR_MIN_MEANINGFUL_CHARACTERS, 60);
  });
  it("accepts a PDF at the configured file-size boundary", () => {
    assert.doesNotThrow(() => validatePdfOcrFileSize(PDF_OCR_MAX_FILE_BYTES));
  });
  it("rejects empty and oversized PDF files", () => {
    assert.throws(() => validatePdfOcrFileSize(0));
    assert.throws(() => validatePdfOcrFileSize(PDF_OCR_MAX_FILE_BYTES + 1));
  });
  it("accepts the configured page-count boundary and rejects invalid counts", () => {
    assert.doesNotThrow(() => validatePdfOcrPageCount(PDF_OCR_MAX_PAGES));
    assert.throws(() => validatePdfOcrPageCount(0));
    assert.throws(() => validatePdfOcrPageCount(PDF_OCR_MAX_PAGES + 1));
  });
  it("accepts pages within dimension and pixel limits", () => {
    assert.doesNotThrow(() => validatePdfOcrPageDimensions(4000, 4000));
    assert.equal(PDF_OCR_MAX_DIMENSION, 10_000);
    assert.equal(PDF_OCR_MAX_PIXELS, 20_000_000);
  });
  it("rejects pages exceeding dimensions or total pixels", () => {
    assert.throws(() => validatePdfOcrPageDimensions(PDF_OCR_MAX_DIMENSION + 1, 100));
    assert.throws(() => validatePdfOcrPageDimensions(5000, 5000));
    assert.throws(() => validatePdfOcrPageDimensions(Number.NaN, 100));
  });
});
