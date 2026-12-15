import { describe, expect, test } from "bun:test";
import { characterErrorRate, compareCriticalTokens, extractNumericTokens, levenshteinDistance, wordErrorRate } from "./ocrQualityMetrics";

describe("ATTP OCR quality metrics", () => {
  test("computes edit distance and normalized character/word error rates", () => {
    expect(levenshteinDistance("kitten", "sitting")).toBe(3);
    expect(characterErrorRate("ATTP 2026", "ATTP 2026")).toBe(0);
    expect(wordErrorRate("Mật ong lên men", "Mật ong lên men")).toBe(0);\n    expect(wordErrorRate("Mật ong lên men", "Mật lên men")).toBe(1 / 4);
    expect(characterErrorRate("ATTP 2026", "ATTP 2025")).toBeGreaterThan(0);
  });

  test("preserves decimal separators and units in critical numeric tokens", () => {
    const tokens = extractNumericTokens("Na: 16,8 mg/100g; pH: 3.99; độ ẩm 12.5%; nhiệt độ 4°C");
    expect(tokens.join("|")).toBe("16,8mg/100g|3.99|12.5%|4°C");
  });

  test("flags a changed decimal value and a missing result", () => {
    const result = compareCriticalTokens("Na 16.8 mg/100g; pH 3.99", "Na 16.3 mg/100g; pH");
    expect(result.exactMatch).toBe(false);
    expect(result.missing.join("|")).toBe("16.8mg/100g|3.99");\n    expect(result.unexpected.join("|")).toBe("16.3mg/100g");
  });

  test("handles an empty reference safely", () => {
    expect(characterErrorRate("", "")).toBe(0);
    expect(wordErrorRate("", "extra")).toBe(1);
  });
});
