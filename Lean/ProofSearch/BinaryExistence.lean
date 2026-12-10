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

/-- Raising every exponent by one doubles the represented value. -/
theorem valueOfExponents_map_succ (xs : List Nat) :
    valueOfExponents (xs.map (· + 1)) = 2 * valueOfExponents xs := by
  induction xs with
  | nil => rfl
  | cons exponent rest ih =>
      simp only [List.map_cons, valueOfExponents]
      rw [ih]
      simp [Nat.pow_succ]
      omega

/-- The binary expansion, stored least-significant exponent first. -/
def exponents : Nat → List Nat
  | 0 => []
  | n + 1 =>
      if (n + 1) % 2 = 1 then 0 :: (exponents ((n + 1) / 2)).map (· + 1)
      else (exponents ((n + 1) / 2)).map (· + 1)
termination_by n => n
decreasing_by
  all_goals omega

theorem exponents_value : ∀ n, valueOfExponents (exponents n) = n
  | 0 => by simp [valueOfExponents, exponents]
  | n + 1 => by
      simp only [exponents]
      split
      · simp only [valueOfExponents]
        rw [valueOfExponents_map_succ, exponents_value ((n + 1) / 2)]
        simp only [Nat.pow_zero]
        have hdiv := Nat.mod_add_div (n + 1) 2
        rw [‹(n + 1) % 2 = 1›] at hdiv
        omega
      · rw [valueOfExponents_map_succ, exponents_value ((n + 1) / 2)]
        have hdiv := Nat.mod_add_div (n + 1) 2
        have hmod : (n + 1) % 2 = 0 := by omega
        rw [hmod] at hdiv
        omega
termination_by n => n
decreasing_by
  all_goals omega

attribute [aesop safe] exponents_value

theorem exists_binary_expansion (n : Nat) :
    ∃ exponents, valueOfExponents exponents = n := by
  exact ⟨BinaryExistence.exponents n, exponents_value n⟩

theorem concrete_binary_0 : valueOfExponents (exponents 0) = 0 := by aesop
theorem concrete_binary_1 : valueOfExponents (exponents 1) = 1 := by aesop
theorem concrete_binary_2 : valueOfExponents (exponents 2) = 2 := by aesop
theorem concrete_binary_3 : valueOfExponents (exponents 3) = 3 := by aesop
theorem concrete_binary_6 : valueOfExponents (exponents 6) = 6 := by aesop
-- set_option trace.aesop true in
-- set_option trace.aesop.stats true in
theorem concrete_binary_7 : valueOfExponents (exponents 7) = 7 := by aesop

end BinaryExistence
