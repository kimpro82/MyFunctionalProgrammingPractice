import Aesop
import Batteries

/-!
# Binary Existence / Date : 2026.12.10

An exponent list denotes the sum of its corresponding powers of two. The
canonical expansion is built from the number's parity and quotient by two.
The examples use Aesop to apply the general value theorem to concrete inputs.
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

/--
Build the binary expansion least-significant exponent first. Odd inputs add
exponent zero; both branches recurse on the quotient by two.
-/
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
      -- For odd inputs, include the units bit and use the division identity.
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

theorem exponents_pairwise : ∀ n, List.Pairwise (· < ·) (exponents n)
  | 0 => by simp [exponents]
  | n + 1 => by
      simp only [exponents]
      split
      · apply List.Pairwise.cons
        · intro e he
          cases List.mem_map.mp he with
          | intro e' he' =>
              cases he' with
              | intro hm heq =>
                  rw [← heq]
                  omega
        · exact List.Pairwise.map (fun e => e + 1) (by intro a b hab; omega)
            (exponents_pairwise ((n + 1) / 2))
      · exact List.Pairwise.map (fun e => e + 1) (by intro a b hab; omega)
          (exponents_pairwise ((n + 1) / 2))
termination_by n => n
decreasing_by
  all_goals omega

private theorem pairwise_lt_nodup {xs : List Nat}
    (h : List.Pairwise (· < ·) xs) : xs.Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
      have hp := List.pairwise_cons.mp h
      apply List.nodup_cons.mpr
      constructor
      · intro hm
        have haa := hp.1 a hm
        omega
      · exact ih hp.2

theorem exists_duplicate_free_binary_expansion (n : Nat) :
    ∃ xs, xs.Nodup ∧ valueOfExponents xs = n := by
  exact ⟨exponents n, pairwise_lt_nodup (exponents_pairwise n), exponents_value n⟩

attribute [aesop safe] exponents_value

/-- Every natural number has an exponent list whose powers sum to that number. -/
theorem exists_binary_expansion (n : Nat) :
    ∃ exponents, valueOfExponents exponents = n := by
  exact ⟨BinaryExistence.exponents n, exponents_value n⟩

-- Concrete goals demonstrate that Aesop can apply the general value theorem.
theorem concrete_binary_0 : valueOfExponents (exponents 0) = 0 := by aesop
theorem concrete_binary_1 : valueOfExponents (exponents 1) = 1 := by aesop
theorem concrete_binary_2 : valueOfExponents (exponents 2) = 2 := by aesop
theorem concrete_binary_3 : valueOfExponents (exponents 3) = 3 := by aesop
theorem concrete_binary_6 : valueOfExponents (exponents 6) = 6 := by aesop
theorem concrete_binary_7 : valueOfExponents (exponents 7) = 7 := by aesop
theorem concrete_binary_2026 : valueOfExponents (exponents 2026) = 2026 := by aesop
theorem concrete_binary_12345 : valueOfExponents (exponents 12345) = 12345 := by aesop
theorem concrete_binary_65535 : valueOfExponents (exponents 65535) = 65535 := by aesop

end BinaryExistence
