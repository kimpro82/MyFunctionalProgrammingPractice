import BinaryExistence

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
#check BinaryExistence.exists_duplicate_free_binary_expansion
#eval IO.println ""
#eval IO.println "=== Concrete Examples ==="
#print BinaryExistence.concrete_binary_604
#eval IO.println s!"604: {BinaryExistence.exponents 604}"
#print BinaryExistence.concrete_binary_1203
#eval IO.println s!"1203: {BinaryExistence.exponents 1203}"
#print BinaryExistence.concrete_binary_292513
#eval IO.println s!"292513: {BinaryExistence.exponents 292513}"
#eval IO.println ""

def main : IO Unit := do
  IO.println "Binary expansion proofs compiled and ran successfully."
