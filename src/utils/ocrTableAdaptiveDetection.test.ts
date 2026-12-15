import { describe, expect, test } from "bun:test";
import { detectAdaptiveRuledTableGrid } from "./ocrTableAdaptiveDetection";

function makeImage(width: number, height: number, lines: { horizontal?: number[]; vertical?: number[]; grey?: number; gaps?: [number, number][] } = {}): ImageData {
  const data = new Uint8ClampedArray(width * height * 4);
  for (let i = 0; i < width * height; i++) {
    data[i * 4] = data[i * 4 + 1] = data[i * 4 + 2] = 255;
    data[i * 4 + 3] = 255;
  }
  const grey = lines.grey ?? 90;
  for (const y of lines.horizontal ?? []) for (let x = 0; x < width; x++) {
    if ((lines.gaps ?? []).some(([start, end]) => x >= start && x < end)) continue;
    const i = (y * width + x) * 4;
    data[i] = data[i + 1] = data[i + 2] = grey;
  }
  for (const x of lines.vertical ?? []) for (let y = 0; y < height; y++) {
    const i = (y * width + x) * 4;
    data[i] = data[i + 1] = data[i + 2] = grey;
  }
  return { width, height, data, colorSpace: "srgb" } as ImageData;
}

describe("adaptive ATTP OCR table grid detection", () => {
  test("detects a low-contrast grey grid across multiple thresholds", () => {
    const result = detectAdaptiveRuledTableGrid(makeImage(100, 80, { horizontal: [10, 40, 70], vertical: [10, 50, 90], grey: 185 }));
    expect(result.detected).toBe(true);
    expect(result.cells).toHaveLength(4);
  });

  test("tolerates a limited broken segment in a horizontal rule", () => {
    const result = detectAdaptiveRuledTableGrid(makeImage(100, 80, { horizontal: [10, 40, 70], vertical: [10, 50, 90], grey: 130, gaps: [[20, 30]] }));
    expect(result.detected).toBe(true);
    expect(result.cells).toHaveLength(4);
  });

  test("does not invent a grid for a borderless page", () => {
    const result = detectAdaptiveRuledTableGrid(makeImage(100, 80));
    expect(result.detected).toBe(false);
    expect(result.cells).toEqual([]);
  });

  test("rejects invalid threshold configuration", () => {
    expect(() => detectAdaptiveRuledTableGrid(makeImage(100, 80), { thresholds: [100] })).toThrow();
  });
});
