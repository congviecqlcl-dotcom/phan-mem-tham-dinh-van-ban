declare module "bun:test" {
  export const describe: (name: string, fn: () => void) => void;
  export const test: (name: string, fn: () => void | Promise<void>) => void;
  export const expect: (actual: unknown) => {
    toBe(expected: unknown): void;
    toBeGreaterThan(expected: number): void;
    toContain(expected: string): void;
    toHaveLength(expected: number): void;
    toEqual(expected: unknown): void;
    toContainEqual(expected: unknown): void;
    toThrow(expected?: string | RegExp | Error): void;
  };
}
