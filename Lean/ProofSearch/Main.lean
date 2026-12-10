import BinaryExistence
import BinaryUniqueness
import SearchTuning

/-!
# Proof Search Results

These `#print` commands display the declarations Lean has compiled and
type-checked, including their proof terms.
-/

#print BinaryExistence.exists_binary_expansion
#print BinaryExistence.concrete_binary_7
#print BinaryUniqueness.canonical_expansion_unique
#print SearchTuning.hasPropertyZero

def main : IO Unit := pure ()
