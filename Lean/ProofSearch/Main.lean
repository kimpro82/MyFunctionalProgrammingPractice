import BinaryExistence
import BinaryUniqueness
import SearchTuning

/-!
# Proof Search Practice

Summarize the concrete binary expansions and representative theorems.
-/

def main : IO Unit := do
  IO.println ""
  IO.println "========================================"
  IO.println "Lean Proof Search: Binary Representation"
  IO.println "========================================"
  IO.println ""

  IO.println "=== Binary Existence ==="
  IO.println "Exponent lists are least-significant first; each entry k denotes 2^k."
  IO.println s!"0 = {BinaryExistence.exponents 0} (empty sum)"
  IO.println s!"1 = {BinaryExistence.exponents 1} (2^0)"
  IO.println s!"2 = {BinaryExistence.exponents 2} (2^1)"
  IO.println s!"3 = {BinaryExistence.exponents 3} (2^0 + 2^1)"
  IO.println s!"6 = {BinaryExistence.exponents 6} (2^1 + 2^2)"
  IO.println s!"7 = {BinaryExistence.exponents 7} (2^0 + 2^1 + 2^2)"
  IO.println "Proved: every natural number has a binary expansion."
  IO.println ""

  IO.println "=== Uniqueness of Canonical Expansions ==="
  IO.println "Proved: equal inputs have equal canonical exponent lists."
  IO.println ""

  IO.println "=== Aesop Search Tuning ==="
  IO.println "Proved: a safe constructor rule closes the HasProperty 0 goal."
  IO.println "Proved: an implication chain derives R from P, P -> Q, and Q -> R."
  IO.println ""
  IO.println "Proof search examples compiled successfully."
