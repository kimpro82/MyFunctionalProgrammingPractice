import BinaryExistence

/-!
# Canonical Binary Uniqueness / Date : 2026.12.10

These results establish equality for lists known to be the canonical output of
`BinaryExistence.exponents`. They do not prove uniqueness for arbitrary lists
with equal sums.
-/

namespace BinaryUniqueness

open BinaryExistence

/- Both lists are assumed equal to the same canonical expansion. -/
theorem canonical_expansion_unique (n : Nat) (left right : List Nat)
    (hleft : left = exponents n) (hright : right = exponents n) :
    left = right := by
  aesop

theorem equal_values_have_equal_canonical_expansions (n m : Nat)
    (h : n = m) : exponents n = exponents m := by
  cases h
  rfl

end BinaryUniqueness
