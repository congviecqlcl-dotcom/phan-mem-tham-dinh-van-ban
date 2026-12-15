import { describe, expect, test } from "bun:test";
import { cropTableCell, recognizeTableCells } from "./ocrTableCells";
import type { TableCellBox } from "./ocrTableDetection";

function makeImage(width: number, height: number): ImageData {
  const data = new Uint8ClampedArray(width * height * 4);
  for (let i = 0; i < width * height; i++) {
    data[i * 4] = i % 255;
    data[i * 4 + 1] = 20;
    data[i * 4 + 2] = 30;
    data[i * 4 + 3] = 255;
  }
  return { width, height, data, colorSpace: "srgb" } as ImageData;
}

describe("ATTP OCR individual table cells", () => {
  test("crops exact pixel bounds without mutating source", () => {
    const image = makeImage(4, 3);
    const before = image.data.slice();
    const crop = cropTableCell(image, { row: 0, column: 0, x: 1, y: 1, width: 2, height: 1 });
    expect(crop.width).toBe(2);
    expect(crop.height).toBe(1);
    expect(crop.data[0]).toBe(image.data[(1 * 4 + 1) * 4]);
    expect(image.data).toEqual(before);
  });

  test("rejects cells outside the original image", () => {
    expect(() => cropTableCell(makeImage(4, 3), {
      row: 0, column: 0, x: 3, y: 1, width: 2, height: 1,
    })).toThrow();
  });

  test("recognizes cells sequentially and maps explicitly configured columns", async () => {
    const image = makeImage(12, 4);
    const cells: TableCellBox[] = [
      { row: 0, column: 1, x: 4, y: 0, width: 4, height: 4 },
      { row: 0, column: 0, x: 0, y: 0, width: 4, height: 4 },
      { row: 0, column: 2, x: 8, y: 0, width: 4, height: 4 },
    ];
    const seen: number[] = [];
    const result = await recognizeTableCells(image, cells, {
      0: "parameter", 1: "result", 2: "unit",
    }, async crop => {
      seen.push(crop.width);
      return { text: crop.data[0] === image.data[0] ? "Natri" :
        crop.data[0] === image.data[16] ? "16,8" : "mg/100g", confidence: 92 };
    });
    expect(seen).toEqual([4, 4, 4]);
    expect(result.rows).toHaveLength(1);
    expect(result.rows[0]).toEqual({ row: 0, parameter: "Natri", result: "16,8", unit: "mg/100g" });
    expect(result.requiresHumanReview).toBe(true);
    expect(result.cells.every(cell => cell.status === "NEEDS_REVIEW")).toBe(true);
  });

  test("marks low-confidence and empty cells for review", async () => {
    const image = makeImage(8, 2);
    const result = await recognizeTableCells(image, [
      { row: 0, column: 0, x: 0, y: 0, width: 4, height: 2 },
      { row: 0, column: 1, x: 4, y: 0, width: 4, height: 2 },
    ], { 0: "result", 1: "unit" }, async crop => ({
      text: crop.data[0] === image.data[0] ? "16,8" : "", confidence: 40,
    }));
    expect(result.cells[0].status).toBe("LOW_CONFIDENCE");
    expect(result.cells[1].status).toBe("EMPTY");
    expect(result.requiresHumanReview).toBe(true);
  });

  test("rejects invalid confidence threshold", async () => {
    expect(() => recognizeTableCells(makeImage(2, 2), [], {}, async () => ({
      text: "", confidence: 0,
    }), 101)).toThrow();
  });
});
