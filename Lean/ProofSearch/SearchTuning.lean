import Aesop

/-!
# Aesop search-space experiments

Keep deterministic facts in the safe rule set.  Registering a branching rule
as safe can make proof search explore unnecessary alternatives.
-/

namespace SearchTuning

inductive HasProperty : Nat → Prop where
  | base : HasProperty 0

attribute [aesop safe] HasProperty.base

theorem hasPropertyZero : HasProperty 0 := by
  aesop

theorem implication_chain (P Q R : Prop) (hp : P) (h₁ : P → Q)
    (h₂ : Q → R) : R := by
  aesop

example : HasProperty 0 := by
  aesop

end SearchTuning
