import { describe, expect, test } from "bun:test";
import { validateOcrTableRows, type OcrTableRow } from "./ocrTableValidation";

const reference: OcrTableRow[] = [
  { parameter: "Natri", result: "16,8", unit: "mg/100g" },
  { parameter: "pH", result: "3,99", unit: "" },
  { parameter: "Độ ẩm", result: "12,5", unit: "%" },
];

describe("ATTP OCR table row validation", () => {
  test("accepts exact rows independent of row order and decimal separator", () => {
    const actual = [
      { parameter: "Độ ẩm", result: "12.5", unit: "%" },
      { parameter: "pH", result: "3,99", unit: "" },
      { parameter: "Natri", result: "16.8", unit: "mg/100g" },
    ];
    expect(validateOcrTableRows(reference, actual)).toEqual([]);
  });

  test("detects changed numeric result and changed unit in the same parameter row", () => {
    const actual = [
      { parameter: "Natri", result: "16,3", unit: "mg/kg" },
      { parameter: "pH", result: "3,99", unit: "" },
      { parameter: "Độ ẩm", result: "12,5", unit: "%" },
    ];
    const issues = validateOcrTableRows(reference, actual);
    expect(issues.map(issue => issue.code)).toEqual(["RESULT_MISMATCH", "UNIT_MISMATCH"]);
  });

  test("detects missing result, missing row and unexpected row", () => {
    const actual = [
      { parameter: "Natri", result: "", unit: "mg/100g" },
      { parameter: "Chỉ tiêu lạ", result: "10", unit: "mg/kg" },
    ];
    const issues = validateOcrTableRows(reference, actual);
    expect(issues.map(issue => issue.code)).toEqual(["MISSING_RESULT", "MISSING_ROW", "MISSING_ROW", "UNEXPECTED_ROW"]);
  });

  test("does not silently accept duplicate parameter labels", () => {
    const actual = [
      { parameter: "Natri", result: "16,8", unit: "mg/100g" },
      { parameter: "Natri", result: "16,8", unit: "mg/100g" },
      { parameter: "pH", result: "3,99", unit: "" },
      { parameter: "Độ ẩm", result: "12,5", unit: "%" },
    ];
    expect(validateOcrTableRows(reference, actual)).toContainEqual({ code: "DUPLICATE_PARAMETER", parameter: "Natri" });
  });
});
