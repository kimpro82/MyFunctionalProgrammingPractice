import BinaryExistence
import BinaryUniqueness
import SearchTuning

/-!
# Proof Search Results

These `#print` commands display the declarations Lean has compiled and
type-checked, including their proof terms.
-/

#eval IO.println ""
#print BinaryExistence.exists_binary_expansion
#eval IO.println ""
#print BinaryExistence.concrete_binary_7
#eval IO.println ""
#print BinaryUniqueness.canonical_expansion_unique
#eval IO.println ""
#print SearchTuning.hasPropertyZero

def main : IO Unit := pure ()
