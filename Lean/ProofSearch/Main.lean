import BinaryExistence
import BinaryUniqueness
import SearchTuning

/-!
# Proof Search Results

These `#print` commands display the declarations Lean has compiled and
type-checked, including their proof terms.
-/

#eval IO.println "==================================================="
#eval IO.println "Lean Proof Search Practice: Binary Expansion Proofs"
#eval IO.println "==================================================="
#eval IO.println ""
#eval IO.println "=== Binary Existence ==="
#print BinaryExistence.exists_binary_expansion
#eval IO.println ""
#eval IO.println "=== Concrete Example ==="
#print BinaryExistence.concrete_binary_7
#eval IO.println ""
#eval IO.println "=== Canonical Uniqueness ==="
#print BinaryUniqueness.canonical_expansion_unique
#eval IO.println ""
#eval IO.println "=== Aesop Rule Search ==="
#print SearchTuning.hasPropertyZero

def main : IO Unit := pure ()
