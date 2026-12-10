import BinaryExistence
import BinaryUniqueness
import SearchTuning

/-!
# Proof Search Practice

Summarize the concrete binary expansions and representative theorems.
-/

#eval IO.println "========================================"
#eval IO.println "Lean Proof Search: Binary Representation"
#eval IO.println "========================================"
#eval IO.println ""

#eval IO.println "=== Binary Existence ==="
#eval IO.println "Exponent lists are least-significant first; each entry k denotes 2^k."
#eval IO.println s!"0 = {BinaryExistence.exponents 0} (empty sum)"
#eval IO.println s!"1 = {BinaryExistence.exponents 1} (2^0)"
#eval IO.println s!"2 = {BinaryExistence.exponents 2} (2^1)"
#eval IO.println s!"3 = {BinaryExistence.exponents 3} (2^0 + 2^1)"
#eval IO.println s!"6 = {BinaryExistence.exponents 6} (2^1 + 2^2)"
#eval IO.println s!"7 = {BinaryExistence.exponents 7} (2^0 + 2^1 + 2^2)"
#print BinaryExistence.exists_binary_expansion
#eval IO.println ""

#eval IO.println "=== Uniqueness of Canonical Expansions ==="
#eval IO.println "The canonical list is determined by the input natural number."
#print BinaryUniqueness.canonical_expansion_unique
#print BinaryUniqueness.equal_values_have_equal_canonical_expansions
#eval IO.println ""

#eval IO.println "=== Aesop Search Tuning ==="
#eval IO.println "A safe constructor rule closes the HasProperty 0 goal."
#print SearchTuning.hasPropertyZero
#print SearchTuning.implication_chain
#eval IO.println ""

def main : IO Unit := do
  IO.println "Proof search examples compiled successfully."
