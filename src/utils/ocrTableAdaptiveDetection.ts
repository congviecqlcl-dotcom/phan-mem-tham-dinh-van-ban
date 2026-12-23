/**
 * Adaptive, conservative grid detection for low-contrast scanned tables.
 * Uses several luminance thresholds and tolerates limited gaps in rules.
 * It never guesses a borderless/skewed grid and never confirms OCR values.
 */
export type AdaptiveLine = { coordinate: number; support: number };
export type AdaptiveCell = { row: number; column: number; x: number; y: number; width: number; height: number };
export type AdaptiveGridResult = {
  detected: boolean;
  horizontalLines: AdaptiveLine[];
  verticalLines: AdaptiveLine[];
  cells: AdaptiveCell[];
  reason: "GRID_DETECTED" | "NO_STABLE_HORIZONTAL_RULES" | "NO_STABLE_VERTICAL_RULES" | "INVALID_GEOMETRY";
  diagnostics?: { horizontalCoverageThreshold: number; verticalCoverageThreshold: number; effectiveThresholds: number[]; horizontalLineCount: number; verticalLineCount: number };
};
export type AdaptiveGridOptions = {
  thresholds?: number[];
  coverageThreshold?: number;
  verticalCoverageThreshold?: number;
  minimumThresholdVotes?: number;
  mergeDistance?: number;
  minCellWidth?: number;
  minCellHeight?: number;
  maxLineGapRatio?: number;
  verticalMaxLineGapRatio?: number;
};

function groupCoordinates(values: number[], distance: number): number[][] {
  const sorted = [...values].sort((a, b) => a - b);
  const groups: number[][] = [];
  for (const value of sorted) {
    const group = groups[groups.length - 1];
    if (!group || value - group[group.length - 1] > distance) groups.push([value]);
    else group.push(value);
  }
  return groups;
}

function pixelIsDark(data: Uint8ClampedArray, offset: number, threshold: number): boolean {
  const alpha = data[offset + 3];
  if (alpha === 0) return false;
  const luminance = 0.299 * data[offset] + 0.587 * data[offset + 1] + 0.114 * data[offset + 2];
  return luminance <= threshold;
}

/** Counts line support by projection; small broken segments are tolerated. */
function findSupportedLines(
  image: ImageData,
  axis: "horizontal" | "vertical",
  thresholds: number[],
  coverage: number,
  maxGapRatio: number,
): AdaptiveLine[] {
  const length = axis === "horizontal" ? image.height : image.width;
  const span = axis === "horizontal" ? image.width : image.height;
  const votes = new Map<number, number>();
  for (const threshold of thresholds) {
    for (let coordinate = 0; coordinate < length; coordinate++) {
      let dark = 0;
      let longestGap = 0;
      let currentGap = 0;
      for (let position = 0; position < span; position++) {
        const x = axis === "horizontal" ? position : coordinate;
        const y = axis === "horizontal" ? coordinate : position;
        const isDark = pixelIsDark(image.data, (y * image.width + x) * 4, threshold);
        if (isDark) {
          dark++;
          currentGap = 0;
        } else {
          currentGap++;
          longestGap = Math.max(longestGap, currentGap);
        }
      }
      const ratio = dark / span;
      if (ratio >= coverage && longestGap / span <= maxGapRatio) {
        votes.set(coordinate, (votes.get(coordinate) ?? 0) + 1);
      }
    }
  }
  return [...votes.entries()].map(([coordinate, support]) => ({ coordinate, support }));
}

function consolidate(lines: AdaptiveLine[], mergeDistance: number, minVotes: number): AdaptiveLine[] {
  const groups = groupCoordinates(lines.filter(line => line.support >= minVotes).map(line => line.coordinate), mergeDistance);
  return groups.map(group => ({
    coordinate: Math.round(group.reduce((sum, value) => sum + value, 0) / group.length),
    support: Math.max(...group.map(value => lines.find(line => line.coordinate === value)?.support ?? 0)),
  }));
}


/** Approximate percentile from a fixed 256-bin luminance histogram. */
function histogramPercentile(histogram: Uint32Array, sampleCount: number, fraction: number): number {
  if (sampleCount <= 0) return 255;
  const target = Math.max(1, Math.ceil(sampleCount * fraction));
  let cumulative = 0;
  for (let value = 0; value < histogram.length; value++) {
    cumulative += histogram[value];
    if (cumulative >= target) return value;
  }
  return 255;
}

export function detectAdaptiveRuledTableGrid(
  image: ImageData,
  options: AdaptiveGridOptions = {},
): AdaptiveGridResult {
  const { width, height, data } = image;
  if (!Number.isInteger(width) || !Number.isInteger(height) || width < 2 || height < 2 || data.length < width * height * 4) {
    throw new Error("Dữ liệu ảnh không hợp lệ để phát hiện bảng.");
  }
  const thresholds = [...new Set(options.thresholds ?? [165, 195, 225, 245, 250])].filter(value => Number.isFinite(value) && value >= 0 && value <= 255).sort((a, b) => a - b);
  if (thresholds.length < 2) throw new Error("Cần ít nhất hai ngưỡng sáng để phát hiện thích nghi.");
  const coverage = options.coverageThreshold ?? 0.58;
  // Vertical rules often span only the table body while the selected crop includes margins.
  // Keep horizontal coverage conservative; use a separately calibrated vertical threshold.
  const verticalCoverage = options.verticalCoverageThreshold ?? 0.35;
  const minVotes = options.minimumThresholdVotes ?? 2;
  const mergeDistance = options.mergeDistance ?? 3;
  const minCellWidth = options.minCellWidth ?? 12;
  const minCellHeight = options.minCellHeight ?? 8;
  const maxGapRatio = options.maxLineGapRatio ?? 0.18;
  const verticalMaxGapRatio = options.verticalMaxLineGapRatio ?? 0.35;
  if (coverage <= 0 || coverage > 1 || verticalCoverage <= 0 || verticalCoverage > 1 || minVotes < 1 || minVotes > thresholds.length || maxGapRatio < 0 || maxGapRatio >= 1 || verticalMaxGapRatio < 0 || verticalMaxGapRatio >= 1) {
    throw new Error("Tham số phát hiện lưới không hợp lệ.");
  }

  // Estimate broad background variation using the interquartile range.
  // Unlike standard deviation, IQR is less affected by sparse text and table rules.
  // If the image is noisy, cap thresholds below the estimated background noise
  // floor. When fewer than two threshold votes remain, fail closed for manual review.
  let minLuminance = 255;
  let maxLuminance = 0;
  let sampleCount = 0;
  const histogram = new Uint32Array(256);
  for (let offset = 0; offset < width * height * 4; offset += 4) {
    if (data[offset + 3] === 0) continue;
    const luminance = 0.299 * data[offset] + 0.587 * data[offset + 1] + 0.114 * data[offset + 2];
    const bin = Math.max(0, Math.min(255, Math.round(luminance)));
    histogram[bin]++;
    sampleCount++;
    minLuminance = Math.min(minLuminance, luminance);
    maxLuminance = Math.max(maxLuminance, luminance);
  }
  if (maxLuminance - minLuminance <= 1 || sampleCount === 0) {
    return { detected: false, horizontalLines: [], verticalLines: [], cells: [], reason: "NO_STABLE_HORIZONTAL_RULES" };
  }
  const backgroundMedian = histogramPercentile(histogram, sampleCount, 0.5);
  const backgroundIqr = histogramPercentile(histogram, sampleCount, 0.75) -
    histogramPercentile(histogram, sampleCount, 0.25);
  const estimatedNoise = backgroundIqr / 1.349;
  const noiseSafeCeiling = backgroundMedian - Math.max(2, estimatedNoise * 2.5);
  const effectiveThresholds = thresholds.filter(threshold => threshold <= noiseSafeCeiling);
  if (effectiveThresholds.length < 2) {
    return { detected: false, horizontalLines: [], verticalLines: [], cells: [], reason: "NO_STABLE_HORIZONTAL_RULES" };
  }

  const horizontal = consolidate(findSupportedLines(image, "horizontal", effectiveThresholds, coverage, maxGapRatio), mergeDistance, minVotes);
  const vertical = consolidate(findSupportedLines(image, "vertical", effectiveThresholds, verticalCoverage, verticalMaxGapRatio), mergeDistance, minVotes);
  const diagnostics = { horizontalCoverageThreshold: coverage, verticalCoverageThreshold: verticalCoverage, verticalMaxLineGapRatio, effectiveThresholds, horizontalLineCount: horizontal.length, verticalLineCount: vertical.length };
  if (horizontal.length < 2) return { detected: false, horizontalLines: horizontal, verticalLines: vertical, cells: [], reason: "NO_STABLE_HORIZONTAL_RULES", diagnostics };
  if (vertical.length < 2) return { detected: false, horizontalLines: horizontal, verticalLines: vertical, cells: [], reason: "NO_STABLE_VERTICAL_RULES", diagnostics };

  // Projection peaks alone can come from unrelated text strokes. Require
  // evidence that the horizontal and vertical rule families actually meet.
  let supportedIntersections = 0;
  const totalIntersections = horizontal.length * vertical.length;
  for (const hLine of horizontal) {
    for (const vLine of vertical) {
      let intersectionFound = false;
      for (let dy = -2; dy <= 2 && !intersectionFound; dy++) {
        for (let dx = -2; dx <= 2; dx++) {
          const x = vLine.coordinate + dx;
          const y = hLine.coordinate + dy;
          if (x >= 0 && x < width && y >= 0 && y < height &&
              pixelIsDark(data, (y * width + x) * 4, effectiveThresholds[effectiveThresholds.length - 1])) {
            intersectionFound = true;
            break;
          }
        }
      }
      if (intersectionFound) supportedIntersections++;
    }
  }
  if (supportedIntersections < Math.ceil(totalIntersections * 0.5)) {
    return { detected: false, horizontalLines: horizontal, verticalLines: vertical, cells: [], reason: "INVALID_GEOMETRY", diagnostics };
  }

  const cells: AdaptiveCell[] = [];
  for (let row = 0; row < horizontal.length - 1; row++) {
    const y = horizontal[row].coordinate + 1;
    const cellHeight = horizontal[row + 1].coordinate - horizontal[row].coordinate - 1;
    if (cellHeight < minCellHeight) continue;
    for (let column = 0; column < vertical.length - 1; column++) {
      const x = vertical[column].coordinate + 1;
      const cellWidth = vertical[column + 1].coordinate - vertical[column].coordinate - 1;
      if (cellWidth < minCellWidth) continue;
      cells.push({ row, column, x, y, width: cellWidth, height: cellHeight });
    }
  }
  if (!cells.length || cells.some(cell => cell.x < 0 || cell.y < 0 || cell.x + cell.width > width || cell.y + cell.height > height)) {
    return { detected: false, horizontalLines: horizontal, verticalLines: vertical, cells: [], reason: "INVALID_GEOMETRY" };
  }
  return { detected: true, horizontalLines: horizontal, verticalLines: vertical, cells, reason: "GRID_DETECTED", diagnostics };
}
