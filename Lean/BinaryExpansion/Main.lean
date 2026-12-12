import BinaryExistence
import BinaryUniqueness

/-!
# Binary Expansion Results / Date : 2026.12.10

Print representative, type-checked theorems about binary expansion. Blank
output commands separate the generated proof terms for readability.
-/

#eval IO.println "============================"
#eval IO.println "Lean Binary Expansion Proofs"
#eval IO.println "============================"
#eval IO.println ""
#eval IO.println "=== Existence ==="
#print BinaryExistence.exists_binary_expansion
#eval IO.println ""
#eval IO.println "=== Concrete Examples ==="
#eval (2026, BinaryExistence.exponents 2026,
  BinaryExistence.valueOfExponents (BinaryExistence.exponents 2026))
#eval (12345, BinaryExistence.exponents 12345,
  BinaryExistence.valueOfExponents (BinaryExistence.exponents 12345))
#eval (65535, BinaryExistence.exponents 65535,
  BinaryExistence.valueOfExponents (BinaryExistence.exponents 65535))
#eval IO.println ""
#eval IO.println "=== Canonical Uniqueness ==="
#print BinaryUniqueness.canonical_expansion_unique
#eval IO.println ""

def main : IO Unit := do
  IO.println "Binary expansion proofs compiled and ran successfully."
