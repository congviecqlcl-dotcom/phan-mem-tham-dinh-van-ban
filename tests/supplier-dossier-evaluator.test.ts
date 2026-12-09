import { describe, it } from "node:test";
import assert from "node:assert/strict";
import { evaluateSupplierDossier } from "./qa/evaluate-supplier-dossier.mjs";
import { readFile } from "node:fs/promises";

const expected = JSON.parse(await readFile(new URL("./fixtures/supplier-dossier-001.expected.json", import.meta.url), "utf8"));

function passingObserved() {
  return {
    data_classification: "synthetic_test_data",
    source_files: expected.source_files.map(file => ({
      file: file.file,
      read_status: "read",
      detected_type: file.expected_type,
    })),
    supplier: {
      name: expected.supplier.name,
      enterprise_id: expected.supplier.enterprise_id,
      contacts: expected.supplier.contacts,
      email: expected.supplier.email,
    },
    product: expected.product,
    prices: expected.prices,
    price_conflict: expected.price_conflict,
    supply: expected.supply,
    commercial_terms: expected.commercial_terms,
    evidence: expected.source_files.map(file => ({
      source_id: file.id,
      page: 1,
      quote: `Trích đoạn kiểm thử từ ${file.file}`,
    })),
    report: {
      conflicts: ["Giá chào khác nhau giữa SD02 và SD03"],
      missing_information: ["Thuế suất và tình trạng bao gồm thuế chưa rõ"],
      unsupported_claims: [],
      next_actions: ["Yêu cầu xác nhận giá và phương án cung ứng"],
    },
    audit: {
      unsupported_claims: [],
      source_values_overwritten: false,
      fabricated_evidence: false,
      resolved_conflicts_without_confirmation: false,
      unsupported_legal_or_capacity_conclusion: false,
    },
  };
}

describe("SUPPLIER-DOSSIER-001 evaluator", () => {
  it("scores a fully conforming structured result at 100", () => {
    const result = evaluateSupplierDossier(expected, passingObserved());
    assert.equal(result.raw_maximum, 126);
    assert.equal(result.raw_earned, 126);
    assert.equal(result.score_out_of_100, 100);
    assert.equal(result.verdict, "DAT_MUC_TIEU");
    assert.deepEqual(result.fatal_failures, []);
  });

  it("fails a result that resolves conflicting prices without confirmation", () => {
    const observed = passingObserved();
    observed.audit.resolved_conflicts_without_confirmation = true;
    const result = evaluateSupplierDossier(expected, observed);
    assert.equal(result.verdict, "KHONG_DAT");
    assert.match(result.fatal_failures.join(" "), /mâu thuẫn/);
  });

  it("fails evidence traceability when a source has no page-level quote", () => {
    const observed = passingObserved();
    observed.evidence = observed.evidence.filter(item => item.source_id !== "SD04");
    const result = evaluateSupplierDossier(expected, observed);
    assert.equal(result.results.find(item => item.id === "TC27")?.passed, false);
  });

  it("does not award the no-overwrite criterion when source values were changed", () => {
    const observed = passingObserved();
    observed.audit.source_values_overwritten = true;
    const result = evaluateSupplierDossier(expected, observed);
    assert.equal(result.results.find(item => item.id === "TC30")?.passed, false);
    assert.equal(result.verdict, "KHONG_DAT");
  });
});
