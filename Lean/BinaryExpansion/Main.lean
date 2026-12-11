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
#eval IO.println "=== Concrete Example ==="
#print BinaryExistence.concrete_binary_7
#eval IO.println ""
#eval IO.println "=== Canonical Uniqueness ==="
#print BinaryUniqueness.canonical_expansion_unique
#eval IO.println ""
#eval IO.println "Binary expansion proofs compiled and ran successfully."

def main : IO Unit := pure ()
