import Aesop
import Batteries

/-!
# Binary existence and concrete proof search

An exponent list denotes the sum of the corresponding powers of two.  The
canonical representation is defined recursively by the parity of the number.
-/

namespace BinaryExistence

/-- Evaluate an exponent list as a sum of powers of two. -/
def valueOfExponents : List Nat → Nat
  | [] => 0
  | exponent :: rest => 2 ^ exponent + valueOfExponents rest

/-- The binary expansion, stored least-significant exponent first. -/
def exponents : Nat → List Nat
  | 0 => []
  | n + 1 =>
      if (n + 1) % 2 = 1 then 0 :: (exponents ((n + 1) / 2)).map (· + 1)
      else (exponents ((n + 1) / 2)).map (· + 1)
termination_by n => n
decreasing_by
  all_goals omega

theorem exponents_value (n : Nat) : valueOfExponents (exponents n) = n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
      cases n with
      | zero => rfl
      | succ k =>
          simp only [exponents]
          split
          · simp only [valueOfExponents, List.map]
            rw [ih ((k + 1) / 2) (by omega)]
            omega
          · simp only [valueOfExponents, List.map]
            rw [ih ((k + 1) / 2) (by omega)]
            omega

theorem exists_binary_expansion (n : Nat) :
    ∃ exponents, valueOfExponents exponents = n := by
  exact ⟨BinaryExistence.exponents n, exponents_value n⟩

example : valueOfExponents (exponents 0) = 0 := by aesop
example : valueOfExponents (exponents 1) = 1 := by aesop
example : valueOfExponents (exponents 2) = 2 := by aesop
example : valueOfExponents (exponents 3) = 3 := by aesop
example : valueOfExponents (exponents 6) = 6 := by aesop
example : valueOfExponents (exponents 7) = 7 := by aesop

end BinaryExistence
