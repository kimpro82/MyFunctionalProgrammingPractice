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
#print BinaryExistence.concrete_binary_2026
#eval IO.println s!"2026: {BinaryExistence.exponents 2026}"
#print BinaryExistence.concrete_binary_12345
#eval IO.println s!"12345: {BinaryExistence.exponents 12345}"
#print BinaryExistence.concrete_binary_65535
#eval IO.println s!"65535: {BinaryExistence.exponents 65535}"
#eval IO.println ""
#eval IO.println "=== Uniqueness for Strictly Increasing Expansions ==="
#check BinaryUniqueness.strictly_increasing_expansions_unique
#eval IO.println ""

def main : IO Unit := do
  IO.println "Binary expansion proofs compiled and ran successfully."
