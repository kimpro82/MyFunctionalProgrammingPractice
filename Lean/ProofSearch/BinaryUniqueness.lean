import BinaryExistence

/-!
# Uniqueness of canonical binary expansions

Canonical representations are the exponent lists produced by `exponents`.
Since the construction is a function, each natural number has exactly one such
list.
-/

namespace BinaryUniqueness

open BinaryExistence

theorem canonical_expansion_unique (n : Nat) (left right : List Nat)
    (hleft : left = exponents n) (hright : right = exponents n) :
    left = right := by
  aesop

theorem equal_values_have_equal_canonical_expansions (n m : Nat)
    (h : n = m) : exponents n = exponents m := by
  cases h
  rfl

#print axioms BinaryExistence.exists_binary_expansion
#print axioms canonical_expansion_unique

end BinaryUniqueness
