/**
 * Row-level validation for manually transcribed OCR benchmark data.
 * This does not extract table cells from images and must not auto-confirm OCR.
 */
export type OcrTableRow = {
  parameter: string;
  result: string;
  unit: string;
};

export type OcrTableIssue = {
  code: "MISSING_ROW" | "UNEXPECTED_ROW" | "DUPLICATE_PARAMETER" | "MISSING_RESULT" | "RESULT_MISMATCH" | "UNIT_MISMATCH";
  parameter: string;
  expected?: string;
  actual?: string;
};

function normalizeLabel(value: string): string {
  return value.normalize("NFC").trim().replace(/\\s+/gu, " ").toLocaleLowerCase("vi");
}

function normalizeValue(value: string): string {
  return value.normalize("NFC").trim().replace(/\\s+/gu, "").replace(/,/g, ".");
}

/**
 * Compare rows by exact normalized parameter label, then compare result and unit.
 * Ambiguous or duplicate labels are reported rather than guessed or fuzzy-matched.
 */
export function validateOcrTableRows(reference: OcrTableRow[], actual: OcrTableRow[]): OcrTableIssue[] {
  const issues: OcrTableIssue[] = [];
  const expectedByLabel = new Map<string, OcrTableRow>();
  const actualByLabel = new Map<string, OcrTableRow[]>();

  for (const row of reference) {
    const key = normalizeLabel(row.parameter);
    if (!key || expectedByLabel.has(key)) {
      issues.push({ code: "DUPLICATE_PARAMETER", parameter: row.parameter });
    } else {
      expectedByLabel.set(key, row);
    }
  }

  for (const row of actual) {
    const key = normalizeLabel(row.parameter);
    const bucket = actualByLabel.get(key) || [];
    bucket.push(row);
    actualByLabel.set(key, bucket);
  }

  for (const [key, expected] of expectedByLabel) {
    const matches = actualByLabel.get(key) || [];
    if (matches.length === 0) {
      issues.push({ code: "MISSING_ROW", parameter: expected.parameter });
      continue;
    }
    if (matches.length > 1) {
      issues.push({ code: "DUPLICATE_PARAMETER", parameter: expected.parameter });
      continue;
    }
    const observed = matches[0];
    if (!observed.result.trim()) {
      issues.push({ code: "MISSING_RESULT", parameter: expected.parameter, expected: expected.result });
    } else if (normalizeValue(observed.result) !== normalizeValue(expected.result)) {
      issues.push({ code: "RESULT_MISMATCH", parameter: expected.parameter, expected: expected.result, actual: observed.result });
    }
    if (normalizeLabel(observed.unit) !== normalizeLabel(expected.unit)) {
      issues.push({ code: "UNIT_MISMATCH", parameter: expected.parameter, expected: expected.unit, actual: observed.unit });
    }
  }

  for (const [key, rows] of actualByLabel) {
    if (!expectedByLabel.has(key)) {
      for (const row of rows) issues.push({ code: "UNEXPECTED_ROW", parameter: row.parameter, actual: row.result });
    }
  }
  return issues;
}
