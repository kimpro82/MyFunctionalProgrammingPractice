import BinaryExistence
import BinaryUniqueness
import SearchTuning

/-!
# Proof Search Results

These `#print` commands display the declarations Lean has compiled and
type-checked, including their proof terms.
-/

#print BinaryExistence.concrete_binary_0
#print BinaryExistence.concrete_binary_1
#print BinaryExistence.concrete_binary_2
#print BinaryExistence.concrete_binary_3
#print BinaryExistence.concrete_binary_6
#print BinaryExistence.concrete_binary_7

#print BinaryExistence.exists_binary_expansion
#print BinaryUniqueness.canonical_expansion_unique
#print BinaryUniqueness.equal_values_have_equal_canonical_expansions

#print SearchTuning.hasPropertyZero
#print SearchTuning.implication_chain

def main : IO Unit := pure ()
