/**
 * Conservative table-grid detector for browser-rendered page images.
 * Detects continuous dark horizontal/vertical rules using pixel projections.
 * Borderless or weak-line tables are intentionally not guessed.
 */
export type TableCellBox = { row: number; column: number; x: number; y: number; width: number; height: number };
export type TableGridDetection = {
  detected: boolean;
  horizontalLines: number[];
  verticalLines: number[];
  cells: TableCellBox[];
  reason: "GRID_DETECTED" | "NO_HORIZONTAL_RULES" | "NO_VERTICAL_RULES" | "INSUFFICIENT_GRID";
};

export type TableDetectionOptions = {
  darknessThreshold?: number;
  lineCoverageThreshold?: number;
  mergeDistance?: number;
  minCellWidth?: number;
  minCellHeight?: number;
};

function mergeCoordinates(values: number[], maxDistance: number): number[] {
  if (!values.length) return [];
  const groups: number[][] = [[values[0]]];
  for (const value of values.slice(1)) {
    const group = groups[groups.length - 1];
    if (value - group[group.length - 1] <= maxDistance) group.push(value);
    else groups.push([value]);
  }
  return groups.map(group => Math.round(group.reduce((sum, value) => sum + value, 0) / group.length));
}

/**
 * Input is ImageData from the original page rendering. No external OCR or network call.
 * Only strong rules spanning most of the image dimension are used to form cells.
 */
export function detectRuledTableGrid(
  image: ImageData,
  options: TableDetectionOptions = {},
): TableGridDetection {
  const { width, height, data } = image;
  if (!Number.isInteger(width) || !Number.isInteger(height) || width < 2 || height < 2 || data.length < width * height * 4) {
    throw new Error("Dữ liệu ảnh không hợp lệ để phát hiện bảng.");
  }
  const darknessThreshold = options.darknessThreshold ?? 110;
  const coverage = options.lineCoverageThreshold ?? 0.68;
  const mergeDistance = options.mergeDistance ?? 2;
  const minCellWidth = options.minCellWidth ?? 12;
  const minCellHeight = options.minCellHeight ?? 8;

  const horizontal: number[] = [];
  for (let y = 0; y < height; y++) {
    let dark = 0;
    for (let x = 0; x < width; x++) {
      const offset = (y * width + x) * 4;
      const luminance = 0.299 * data[offset] + 0.587 * data[offset + 1] + 0.114 * data[offset + 2];
      if (luminance <= darknessThreshold && data[offset + 3] > 0) dark++;
    }
    if (dark / width >= coverage) horizontal.push(y);
  }

  const vertical: number[] = [];
  for (let x = 0; x < width; x++) {
    let dark = 0;
    for (let y = 0; y < height; y++) {
      const offset = (y * width + x) * 4;
      const luminance = 0.299 * data[offset] + 0.587 * data[offset + 1] + 0.114 * data[offset + 2];
      if (luminance <= darknessThreshold && data[offset + 3] > 0) dark++;
    }
    if (dark / height >= coverage) vertical.push(x);
  }

  const horizontalLines = mergeCoordinates(horizontal, mergeDistance);
  const verticalLines = mergeCoordinates(vertical, mergeDistance);
  if (horizontalLines.length < 2) {
    return { detected: false, horizontalLines, verticalLines, cells: [], reason: "NO_HORIZONTAL_RULES" };
  }
  if (verticalLines.length < 2) {
    return { detected: false, horizontalLines, verticalLines, cells: [], reason: "NO_VERTICAL_RULES" };
  }

  const cells: TableCellBox[] = [];
  for (let row = 0; row < horizontalLines.length - 1; row++) {
    const y = horizontalLines[row] + 1;
    const cellHeight = horizontalLines[row + 1] - horizontalLines[row] - 1;
    if (cellHeight < minCellHeight) continue;
    for (let column = 0; column < verticalLines.length - 1; column++) {
      const x = verticalLines[column] + 1;
      const cellWidth = verticalLines[column + 1] - verticalLines[column] - 1;
      if (cellWidth < minCellWidth) continue;
      cells.push({ row, column, x, y, width: cellWidth, height: cellHeight });
    }
  }
  if (!cells.length) {
    return { detected: false, horizontalLines, verticalLines, cells, reason: "INSUFFICIENT_GRID" };
  }
  return { detected: true, horizontalLines, verticalLines, cells, reason: "GRID_DETECTED" };
}
