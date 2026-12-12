import BinaryUniqueness

/-!
# Axiom Audit / Date : 2026.12.10

Run `lake env lean AxiomAudit.lean` after building the project to inspect the
axioms used by the main theorems without adding audit output to normal builds.
-/

#print axioms BinaryExistence.exists_binary_expansion
#print axioms BinaryUniqueness.strictly_increasing_expansions_unique
