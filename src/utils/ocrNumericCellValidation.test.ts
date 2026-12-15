import { describe, expect, test } from "bun:test";
import { validateOcrNumericCell } from "./ocrNumericCellValidation";

describe("OCR numeric cell validation", () => {
  test("accepts decimal comma, decimal point, sign and comparator", () => {
    expect(validateOcrNumericCell("16,8", "result").valid).toBe(true);
    expect(validateOcrNumericCell("-0.25", "result").valid).toBe(true);
    expect(validateOcrNumericCell("≤ 0,5", "lod").valid).toBe(true);
  });

  test("preserves comparison operators when normalizing numeric candidates", () => {
    const lessThan = validateOcrNumericCell("<0,01", "result");
    expect(lessThan.valid).toBe(true);
    expect(lessThan.comparator).toBe("<");
    expect(lessThan.normalizedCandidate).toBe("0.01");

    const lessThanOrEqual = validateOcrNumericCell("<= 1,5", "lod");
    expect(lessThanOrEqual.comparator).toBe("<=");
    expect(lessThanOrEqual.normalizedCandidate).toBe("1.5");
  });

  test("rejects embedded whitespace instead of joining OCR digits", () => {
    const result = validateOcrNumericCell("1 6,8", "result");
    expect(result.valid).toBe(false);
    expect(result.issues.map(issue => issue.code)).toContain("INTERNAL_WHITESPACE");
    expect(result.normalizedCandidate).toBe(undefined);
  });

  test("flags a trailing decimal separator and ambiguous separators", () => {
    expect(validateOcrNumericCell("3,", "result").issues.map(issue => issue.code)).toContain("TRAILING_DECIMAL_SEPARATOR");
    expect(validateOcrNumericCell("1,234.5", "result").issues.map(issue => issue.code)).toContain("AMBIGUOUS_SEPARATORS");
  });

  test("flags multiple values and unexpected unit text", () => {
    expect(validateOcrNumericCell("1,2 3,4", "result").issues.map(issue => issue.code)).toContain("MULTIPLE_NUMERIC_VALUES");
    expect(validateOcrNumericCell("16,8 mg/kg", "result").issues.map(issue => issue.code)).toContain("UNEXPECTED_TEXT");
  });

  test("does not treat empty cells as valid", () => {
    expect(validateOcrNumericCell("", "result").issues[0].code).toBe("EMPTY_VALUE");
  });
});
