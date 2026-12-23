import { detectAdaptiveRuledTableGrid, type AdaptiveGridResult } from "../utils/ocrTableAdaptiveDetection";

type WorkerRequest = { width: number; height: number; data: ArrayBuffer };
type WorkerResponse = { result?: AdaptiveGridResult; error?: string };

const workerScope = self as unknown as {
  onmessage: ((event: MessageEvent<WorkerRequest>) => void) | null;
  postMessage: (message: WorkerResponse) => void;
};

workerScope.onmessage = event => {
  try {
    const { width, height, data } = event.data;
    if (!Number.isInteger(width) || !Number.isInteger(height) || width < 2 || height < 2 ||
        data.byteLength !== width * height * 4) {
      throw new Error("Dữ liệu ảnh gửi đến luồng nền không hợp lệ.");
    }
    const image = new ImageData(new Uint8ClampedArray(data), width, height);
    workerScope.postMessage({ result: detectAdaptiveRuledTableGrid(image) });
  } catch (error) {
    workerScope.postMessage({
      error: error instanceof Error ? error.message : "Luồng nền không thể phân tích ảnh bảng.",
    });
  }
};
