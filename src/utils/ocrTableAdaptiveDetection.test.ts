import { describe, expect, test } from "bun:test";
import { detectAdaptiveRuledTableGrid } from "./ocrTableAdaptiveDetection";

function makeImage(width: number, height: number, lines: { horizontal?: number[]; vertical?: number[]; grey?: number; backgroundGrey?: number; gaps?: [number, number][] } = {}): ImageData {
  const data = new Uint8ClampedArray(width * height * 4);
  for (let i = 0; i < width * height; i++) {
    data[i * 4] = data[i * 4 + 1] = data[i * 4 + 2] = lines.backgroundGrey ?? 255;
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


function addDeterministicNoise(image: ImageData, amplitude: number): ImageData {
  let state = 123456789;
  for (let i = 0; i < image.width * image.height; i++) {
    state = (1664525 * state + 1013904223) >>> 0;
    const noise = ((state / 0xffffffff) * 2 - 1) * amplitude;
    for (let channel = 0; channel < 3; channel++) {
      image.data[i * 4 + channel] = Math.max(0, Math.min(255, Math.round(image.data[i * 4 + channel] + noise)));
    }
  }
  return image;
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

  test("detects vertical rules that cover the table body but not the full crop", () => {
    const width = 200;
    const height = 200;
    const data = new Uint8ClampedArray(width * height * 4);
    for (let i = 0; i < width * height; i++) {
      data[i * 4] = data[i * 4 + 1] = data[i * 4 + 2] = 255;
      data[i * 4 + 3] = 255;
    }
    // Horizontal rules span the crop; vertical rules span only the table body
    // (81/200 = 40.5%), which is below the old shared 58% threshold.
    for (const y of [60, 100, 140]) for (let x = 20; x <= 180; x++) {
      const i = (y * width + x) * 4;
      data[i] = data[i + 1] = data[i + 2] = 185;
    }
    for (const x of [20, 70, 120, 180]) for (let y = 60; y <= 140; y++) {
      const i = (y * width + x) * 4;
      data[i] = data[i + 1] = data[i + 2] = 185;
    }
    const result = detectAdaptiveRuledTableGrid(
      { width, height, data, colorSpace: "srgb" } as ImageData,
    );
    expect(result.detected).toBe(true);
    expect(result.cells).toHaveLength(6);
    expect(result.diagnostics?.horizontalCoverageThreshold).toBe(0.58);
    expect(result.diagnostics?.verticalCoverageThreshold).toBe(0.35);
    expect(result.diagnostics?.verticalLineCount).toBe(4);
  });

  test("does not invent a grid for a borderless page", () => {
    const result = detectAdaptiveRuledTableGrid(makeImage(100, 80));
    expect(result.detected).toBe(false);
    expect(result.cells).toEqual([]);
  });


  test("detects a faint 3-by-7 table matching the page-17 regression geometry", () => {
    // Synthetic fixture only: dimensions and rule coordinates are measured from
    // the private source crop; no document pixels or business data are committed.
    const result = detectAdaptiveRuledTableGrid(
      makeImage(1350, 245, {
        horizontal: [4, 79, 175, 243],
        vertical: [6, 103, 431, 638, 865, 951, 1039, 1345],
        grey: 225,
      }),
      { thresholds: [225, 245, 250] },
    );
    expect(result.detected).toBe(true);
    expect(result.reason).toBe("GRID_DETECTED");
    expect(result.cells).toHaveLength(21);
    expect(new Set(result.cells.map(cell => cell.row)).size).toBe(3);
    expect(new Set(result.cells.map(cell => cell.column)).size).toBe(7);
  });



  test("recovers faint outer rules with the expanded default threshold set", () => {
    const result = detectAdaptiveRuledTableGrid(
      makeImage(1350, 245, {
        horizontal: [4, 79, 175, 243],
        vertical: [6, 103, 431, 638, 865, 951, 1039, 1345],
        grey: 225,
      }),
    );
    expect(result.detected).toBe(true);
    expect(result.cells).toHaveLength(21);
    expect(new Set(result.cells.map(cell => cell.row)).size).toBe(3);
    expect(new Set(result.cells.map(cell => cell.column)).size).toBe(7);
  });

  test("does not treat a uniformly grey scanned-paper background as a table", () => {
    const result = detectAdaptiveRuledTableGrid(
      makeImage(120, 90, { backgroundGrey: 245 }),
      { thresholds: [225, 245, 250] },
    );
    expect(result.detected).toBe(false);
    expect(result.cells).toEqual([]);
  });


  test("tolerates a small number of obscured rule intersections", () => {
    const image = makeImage(100, 80, {
      horizontal: [10, 40, 70],
      vertical: [10, 50, 90],
      grey: 90,
    });
    // Obscure one complete 5-by-5 junction window without removing the
    // underlying horizontal/vertical projection evidence.
    for (let y = 8; y <= 12; y++) for (let x = 8; x <= 12; x++) {
      const i = (y * image.width + x) * 4;
      image.data[i] = image.data[i + 1] = image.data[i + 2] = 255;
    }
    const result = detectAdaptiveRuledTableGrid(image);
    expect(result.detected).toBe(true);
    expect(result.cells).toHaveLength(4);
  });

  test("rejects a grid when most projected intersections are obscured", () => {
    const image = makeImage(100, 80, {
      horizontal: [10, 40, 70],
      vertical: [10, 50, 90],
      grey: 90,
    });
    // Leave only four of nine junctions visible (< 50%).
    const visible = new Set(["10,10", "50,10", "10,40", "50,40"]);
    for (const y0 of [10, 40, 70]) for (const x0 of [10, 50, 90]) {
      if (visible.has(`${x0},${y0}`)) continue;
      for (let y = y0 - 2; y <= y0 + 2; y++) for (let x = x0 - 2; x <= x0 + 2; x++) {
        const i = (y * image.width + x) * 4;
        image.data[i] = image.data[i + 1] = image.data[i + 2] = 255;
      }
    }
    const result = detectAdaptiveRuledTableGrid(image);
    expect(result.detected).toBe(false);
    expect(result.reason).toBe("INVALID_GEOMETRY");
    expect(result.cells).toEqual([]);
  });

  test("rejects horizontal and vertical projections that never intersect", () => {
    const width = 100;
    const height = 80;
    const data = new Uint8ClampedArray(width * height * 4);
    for (let i = 0; i < width * height; i++) {
      data[i * 4] = data[i * 4 + 1] = data[i * 4 + 2] = 255;
      data[i * 4 + 3] = 255;
    }
    // Horizontal strokes occupy the left 85%; vertical strokes sit on the
    // far right and extend the full height. Each projection looks line-like,
    // but the two families do not intersect and therefore are not a grid.
    for (const y of [10, 40, 70]) for (let x = 0; x < 85; x++) {
      const i = (y * width + x) * 4;
      data[i] = data[i + 1] = data[i + 2] = 90;
    }
    for (const x of [90, 95]) for (let y = 0; y < height; y++) {
      const i = (y * width + x) * 4;
      data[i] = data[i + 1] = data[i + 2] = 90;
    }
    const result = detectAdaptiveRuledTableGrid(
      { width, height, data, colorSpace: "srgb" } as ImageData,
    );
    expect(result.detected).toBe(false);
    expect(result.cells).toEqual([]);
  });


  test("fails closed on noisy grey paper without table rules", () => {
    const image = addDeterministicNoise(makeImage(160, 120, { backgroundGrey: 245 }), 5);
    const result = detectAdaptiveRuledTableGrid(image, { thresholds: [225, 245, 250] });
    expect(result.detected).toBe(false);
    expect(result.cells).toEqual([]);
  });

  test("fails closed on strong clipped noise over a white background", () => {
    const image = addDeterministicNoise(makeImage(160, 120), 40);
    const result = detectAdaptiveRuledTableGrid(image, { thresholds: [225, 245, 250] });
    expect(result.detected).toBe(false);
    expect(result.cells).toEqual([]);
  });

  test("still detects a real grid on mildly noisy grey paper", () => {
    const image = addDeterministicNoise(
      makeImage(100, 80, {
        horizontal: [10, 40, 70],
        vertical: [10, 50, 90],
        grey: 185,
        backgroundGrey: 245,
      }),
      5,
    );
    const result = detectAdaptiveRuledTableGrid(image, { thresholds: [195, 205, 215] });
    expect(result.detected).toBe(true);
    expect(result.cells).toHaveLength(4);
  });

  test("rejects invalid threshold configuration", () => {
    expect(() => detectAdaptiveRuledTableGrid(makeImage(100, 80), { thresholds: [100] })).toThrow();
  });
});
