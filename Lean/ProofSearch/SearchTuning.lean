import Aesop

/-!
# Aesop Search Tuning / Date : 2026.12.10

Register a deterministic constructor as a safe rule, then use Aesop on a
simple implication chain to demonstrate rule-based proof search.
-/

namespace SearchTuning

inductive HasProperty : Nat → Prop where
  | base : HasProperty 0

-- The constructor closes `HasProperty 0` without branching.
attribute [aesop safe] HasProperty.base

theorem hasPropertyZero : HasProperty 0 := by
  aesop

theorem implication_chain (P Q R : Prop) (hp : P) (h₁ : P → Q)
    (h₂ : Q → R) : R := by
  aesop

-- Confirm that the registered safe constructor is available to Aesop.
example : HasProperty 0 := by
  aesop

end SearchTuning
