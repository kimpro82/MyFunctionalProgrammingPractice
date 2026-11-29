-- `exact` applies the standard-library commutativity theorem.
theorem add_comm_demo (a b : Nat) : a + b = b + a := by
  exact Nat.add_comm a b

-- `intro` introduces the propositions and hypotheses; `exact` returns the first proof.
theorem imp_first (P Q : Prop) : P → Q → P := by
  intro hP hQ
  exact hP

-- `rfl` closes this equality because addition by zero reduces definitionally.
theorem add_zero_demo (n : Nat) : n + 0 = n := by
  rfl

-- The pair constructor rebuilds the conjunction with its two proofs reversed.
theorem and_symm (P Q : Prop) : P ∧ Q → Q ∧ P := by
  intro h
  exact ⟨h.2, h.1⟩

-- Assume the negation and apply it to the proof of `P` to derive `False`.
theorem double_neg_intro (P : Prop) : P → ¬¬P := by
  intro hP hNotP
  exact hNotP hP

-- Print each theorem's type and proof term when this file is checked.
#print add_comm_demo
#eval IO.println ""
#print imp_first
#eval IO.println ""
#print add_zero_demo
#eval IO.println ""
#print and_symm
#eval IO.println ""
#print double_neg_intro
#eval IO.println ""
