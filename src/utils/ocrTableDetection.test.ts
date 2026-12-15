import { describe, expect, test } from "bun:test";
import { detectRuledTableGrid } from "./ocrTableDetection";

function imageWithGrid(width: number, height: number, horizontal: number[], vertical: number[]): ImageData {
  const data = new Uint8ClampedArray(width * height * 4);
  for (let i = 0; i < width * height; i++) {
    data[i * 4] = 255;
    data[i * 4 + 1] = 255;
    data[i * 4 + 2] = 255;
    data[i * 4 + 3] = 255;
  }
  for (const y of horizontal) for (let x = 0; x < width; x++) {
    const i = (y * width + x) * 4;
    data[i] = data[i + 1] = data[i + 2] = 0;
  }
  for (const x of vertical) for (let y = 0; y < height; y++) {
    const i = (y * width + x) * 4;
    data[i] = data[i + 1] = data[i + 2] = 0;
  }
  return { width, height, data, colorSpace: "srgb" } as ImageData;
}

describe("ATTP OCR ruled table detection", () => {
  test("detects a clear 2x2 ruled grid and returns cell coordinates", () => {
    const result = detectRuledTableGrid(imageWithGrid(100, 80, [10, 40, 70], [10, 50, 90]));
    expect(result.detected).toBe(true);
    expect(result.cells).toHaveLength(4);
    expect(result.cells[0]).toEqual({ row: 0, column: 0, x: 11, y: 11, width: 39, height: 29 });
  });

  test("does not invent cells when horizontal rules are absent", () => {
    const result = detectRuledTableGrid(imageWithGrid(100, 80, [], [10, 50, 90]));
    expect(result.detected).toBe(false);
    expect(result.reason).toBe("NO_HORIZONTAL_RULES");
    expect(result.cells).toEqual([]);
  });

  test("does not invent cells for a borderless table", () => {
    const result = detectRuledTableGrid(imageWithGrid(100, 80, [], []));
    expect(result.detected).toBe(false);
    expect(result.cells).toEqual([]);
  });

  test("rejects invalid image dimensions or pixel buffer", () => {
    expect(() => detectRuledTableGrid({ width: 0, height: 10, data: new Uint8ClampedArray() } as ImageData)).toThrow();
  });
});
