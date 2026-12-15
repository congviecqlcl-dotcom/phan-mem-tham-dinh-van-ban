/**
 * Deterministic quality metrics for OCR benchmark evaluation.
 * These metrics assess transcription similarity; they do not certify legal or food-safety compliance.
 */
export function normalizeOcrText(value: string): string {
  return value.normalize("NFC").replace(/\r\n?/g, "\n").replace(/[\t\u00a0 ]+/g, " ").trim();
}

export function levenshteinDistance(left: string, right: string): number {
  const a = Array.from(left);
  const b = Array.from(right);
  if (a.length === 0) return b.length;
  if (b.length === 0) return a.length;
  let previous = Array.from({ length: b.length + 1 }, (_, index) => index);
  for (let i = 1; i <= a.length; i++) {
    const current = [i];
    for (let j = 1; j <= b.length; j++) {
      current[j] = Math.min(
        current[j - 1] + 1,
        previous[j] + 1,
        previous[j - 1] + (a[i - 1] === b[j - 1] ? 0 : 1),
      );
    }
    previous = current;
  }
  return previous[b.length];
}

export function characterErrorRate(reference: string, hypothesis: string): number {
  const expected = normalizeOcrText(reference).replace(/\s/g, "");
  const actual = normalizeOcrText(hypothesis).replace(/\s/g, "");
  if (expected.length === 0) return actual.length === 0 ? 0 : 1;
  return levenshteinDistance(expected, actual) / Array.from(expected).length;
}

function tokenEditDistance(expected: string[], actual: string[]): number {
  let previous = Array.from({ length: actual.length + 1 }, (_, index) => index);
  for (let i = 1; i <= expected.length; i++) {
    const current = [i];
    for (let j = 1; j <= actual.length; j++) {
      current[j] = Math.min(
        current[j - 1] + 1,
        previous[j] + 1,
        previous[j - 1] + (expected[i - 1] === actual[j - 1] ? 0 : 1),
      );
    }
    previous = current;
  }
  return previous[actual.length];
}

export function wordErrorRate(reference: string, hypothesis: string): number {
  const expected = normalizeOcrText(reference).split(/\\s+/u).filter(Boolean);
  const actual = normalizeOcrText(hypothesis).split(/\\s+/u).filter(Boolean);
  if (expected.length === 0) return actual.length === 0 ? 0 : 1;
  return tokenEditDistance(expected, actual) / expected.length;
}

/**
 * Extract numeric-like tokens with optional decimal comma/dot and attached units.
 * Keep the original token: decimal separator and unit errors are material in ATTP records.
 */
export function extractNumericTokens(value: string): string[] {
  const normalized = normalizeOcrText(value);
  const pattern = /(?<![\p{L}\p{N}])[-+]?\d+(?:[.,]\d+)?(?:\s*(?:%|mg\/kg|mg\/100g|g\/100g|CFU\/g|MPN\/g|°C|pH))?(?![\p{L}\p{N}])/giu;
  return Array.from(normalized.matchAll(pattern), match => (match[0] || "").replace(/\s+/g, ""));
}

export function compareCriticalTokens(reference: string, hypothesis: string): {
  expected: string[];
  actual: string[];
  missing: string[];
  unexpected: string[];
  exactMatch: boolean;
} {
  const expected = extractNumericTokens(reference);
  const actual = extractNumericTokens(hypothesis);
  const missing = expected.filter((token, index) => actual[index] !== token);
  const unexpected = actual.filter((token, index) => expected[index] !== token);
  return { expected, actual, missing, unexpected, exactMatch: expected.length === actual.length && expected.every((token, index) => token === actual[index]) };
}
