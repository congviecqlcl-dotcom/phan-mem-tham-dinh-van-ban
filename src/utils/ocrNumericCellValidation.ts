/**
 * Conservative lexical checks for OCR numeric cells in laboratory tables.
 * Flags suspicious text; it does not correct values or confirm OCR.
 */
export type NumericCellRole = "result" | "lod" | "loq";
export type NumericCellComparator = "<" | ">" | "<=" | ">=" | "≤" | "≥";
export type NumericCellIssueCode =
  | "EMPTY_VALUE" | "INVALID_NUMERIC_FORMAT" | "AMBIGUOUS_SEPARATORS"
  | "TRAILING_DECIMAL_SEPARATOR" | "MULTIPLE_NUMERIC_VALUES" | "UNEXPECTED_TEXT"
  | "INTERNAL_WHITESPACE";
export type NumericCellIssue = { code: NumericCellIssueCode; message: string; value: string };
export type NumericCellValidation = {
  valid: boolean;
  comparator?: NumericCellComparator;
  normalizedCandidate?: string;
  issues: NumericCellIssue[];
};

const NUMBER_PATTERN = /^[+-]?(?:\d+(?:[.,]\d+)?|[.,]\d+)(?:[eE][+-]?\d+)?$/u;
const COMPARATOR_PATTERN = /^(?:<=|>=|<|>|≤|≥)\s*/u;
const NUMERIC_TOKEN_PATTERN = /[+-]?(?:\d+(?:[.,]\d+)?|[.,]\d+)(?:[eE][+-]?\d+)?/gu;

/** Accepts decimal comma or decimal point, optional sign/comparator and scientific notation. */
export function validateOcrNumericCell(value: string, role: NumericCellRole): NumericCellValidation {
  const raw = value.normalize("NFC").trim();
  const issues: NumericCellIssue[] = [];
  const add = (code: NumericCellIssueCode, message: string) => issues.push({ code, message, value });
  if (!raw) {
    add("EMPTY_VALUE", "Ô dữ liệu đang để trống; phải đối chiếu ảnh gốc.");
    return { valid: false, issues };
  }
  if (role !== "result" && role !== "lod" && role !== "loq") {
    add("UNEXPECTED_TEXT", "Vai trò ô dữ liệu không hợp lệ.");
    return { valid: false, issues };
  }

  const comparatorMatch = raw.match(COMPARATOR_PATTERN);
  const comparator = comparatorMatch?.[0].trim() as NumericCellComparator | undefined;
  const withoutComparator = comparatorMatch ? raw.slice(comparatorMatch[0].length).trim() : raw;
  // Do not collapse internal spaces: "1 6,8" must not silently become "16,8".
  const numericToken = withoutComparator;
  if (/\s/u.test(numericToken)) {
    add("INTERNAL_WHITESPACE", "Giá trị có khoảng trắng bên trong; không tự ghép các chữ số OCR.");
  }
  if (/[,.]$/u.test(numericToken)) {
    add("TRAILING_DECIMAL_SEPARATOR", "Giá trị kết thúc bằng dấu thập phân; có thể OCR bị mất chữ số.");
  }
  const mantissa = numericToken.replace(/^[+-]/u, "").split(/[eE]/u)[0];
  if (mantissa.includes(",") && mantissa.includes(".")) {
    add("AMBIGUOUS_SEPARATORS", "Giá trị đồng thời có dấu phẩy và dấu chấm; cần kiểm tra định dạng gốc.");
  }

  const numericMatches = withoutComparator.match(NUMERIC_TOKEN_PATTERN) ?? [];
  if (numericMatches.length > 1) {
    add("MULTIPLE_NUMERIC_VALUES", "Ô chứa nhiều cụm số; không tự chọn một giá trị.");
  } else if (!NUMBER_PATTERN.test(numericToken)) {
    add("INVALID_NUMERIC_FORMAT", "Không nhận diện được một giá trị số đơn nhất.");
  }

  const remainder = withoutComparator.replace(NUMBER_PATTERN, "").trim();
  if (remainder && !/^\s*$/u.test(remainder)) {
    add("UNEXPECTED_TEXT", "Ô có ký tự hoặc đơn vị đi kèm; cần kiểm tra cột và ảnh gốc.");
  }

  return {
    valid: issues.length === 0,
    comparator,
    normalizedCandidate: NUMBER_PATTERN.test(numericToken) ? numericToken.replace(",", ".") : undefined,
    issues,
  };
}
