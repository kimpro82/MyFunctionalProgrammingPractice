import BinaryExistence

/-!
# Binary Expansion Uniqueness / Date : 2026.12.10

An expansion is unique up to ordering when each exponent occurs at most once.
-/

namespace BinaryUniqueness

open BinaryExistence

private theorem pow_two_even (e : Nat) (he : 0 < e) : 2 ^ e % 2 = 0 := by
  cases e with
  | zero => omega
  | succ e => simp [Nat.pow_succ]

private theorem value_even_of_positive_exponents (xs : List Nat)
    (h : ∀ e ∈ xs, 0 < e) : valueOfExponents xs % 2 = 0 := by
  induction xs with
  | nil => simp [valueOfExponents]
  | cons e xs ih =>
      have he := h e (by simp)
      have hxs : ∀ x ∈ xs, 0 < x := by
        intro x hx
        exact h x (by simp [hx])
      simp only [valueOfExponents]
      rw [Nat.add_mod, pow_two_even e he, ih hxs]

private theorem value_odd_of_zero_head (xs : List Nat)
    (h : List.Pairwise (· < ·) (0 :: xs)) :
    valueOfExponents (0 :: xs) % 2 = 1 := by
  have hp := List.pairwise_cons.mp h
  have hpos : ∀ e ∈ xs, 0 < e := by
    intro e he
    exact hp.1 e he
  simp only [valueOfExponents, Nat.pow_zero]
  rw [Nat.add_mod, value_even_of_positive_exponents xs hpos]

private theorem all_positive_of_sorted_cons {a : Nat} {xs : List Nat}
    (h : List.Pairwise (· < ·) (a :: xs)) (ha : 0 < a) :
    ∀ e ∈ a :: xs, 0 < e := by
  intro e he
  cases List.mem_cons.mp he with
  | inl heq =>
      rw [heq]
      exact ha
  | inr he =>
      have hp := List.pairwise_cons.mp h
      have hlt := hp.1 e he
      omega

private theorem map_succ_pred_of_positive_exponents (xs : List Nat)
    (h : ∀ e ∈ xs, 0 < e) :
    List.map (· + 1) (xs.map (· - 1)) = xs := by
  induction xs with
  | nil => rfl
  | cons e xs ih =>
      have he := h e (by simp)
      have hxs : ∀ x ∈ xs, 0 < x := by
        intro x hx
        exact h x (by simp [hx])
      simp only [List.map_cons]
      congr 1
      · omega
      · exact ih hxs

private theorem pairwise_pred_of_positive_exponents (xs : List Nat)
    (hs : List.Pairwise (· < ·) xs) (hp : ∀ e ∈ xs, 0 < e) :
    List.Pairwise (· < ·) (xs.map (· - 1)) := by
  induction xs with
  | nil => exact List.Pairwise.nil
  | cons a xs ih =>
      have hs' := List.pairwise_cons.mp hs
      have ha := hp a (by simp)
      have hpTail : ∀ e ∈ xs, 0 < e := by
        intro e he
        exact hp e (by simp [he])
      have htail := ih hs'.2 hpTail
      apply List.Pairwise.cons
      · intro b hb
        cases List.mem_map.mp hb with
        | intro c hc =>
            cases hc with
            | intro hc hEq =>
                rw [← hEq]
                have hlt := hs'.1 c hc
                have hcpos := hp c (by simp [hc])
                exact Nat.sub_lt_sub_right (Nat.succ_le_iff.mpr ha) hlt
      · exact htail

private theorem increasing_expansions_unique_aux :
    ∀ n left right,
      List.Pairwise (· < ·) left →
      List.Pairwise (· < ·) right →
      valueOfExponents left = n →
      valueOfExponents right = n →
      left = right := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
      intro left right hleft hright hvalueLeft hvalueRight
      cases left with
      | nil =>
          cases right with
          | nil => rfl
          | cons b ys =>
              simp only [valueOfExponents] at hvalueLeft hvalueRight
              have hbpos : 0 < 2 ^ b := Nat.pow_pos (by omega)
              omega
      | cons a xs =>
          cases right with
          | nil =>
              simp only [valueOfExponents] at hvalueLeft hvalueRight
              have hapos : 0 < 2 ^ a := Nat.pow_pos (by omega)
              omega
          | cons b ys =>
              have hparityLeft :
                  valueOfExponents (a :: xs) % 2 = if a = 0 then 1 else 0 := by
                by_cases ha0 : a = 0
                · have hsorted : List.Pairwise (· < ·) (0 :: xs) := by
                    simpa [ha0] using hleft
                  simpa [ha0] using value_odd_of_zero_head xs hsorted
                · have ha : 0 < a := Nat.pos_of_ne_zero ha0
                  have hpos := all_positive_of_sorted_cons hleft ha
                  have heven := value_even_of_positive_exponents (a :: xs) hpos
                  simpa [ha0] using heven
              have hparityRight :
                  valueOfExponents (b :: ys) % 2 = if b = 0 then 1 else 0 := by
                by_cases hb0 : b = 0
                · have hsorted : List.Pairwise (· < ·) (0 :: ys) := by
                    simpa [hb0] using hright
                  simpa [hb0] using value_odd_of_zero_head ys hsorted
                · have hb : 0 < b := Nat.pos_of_ne_zero hb0
                  have hpos := all_positive_of_sorted_cons hright hb
                  have heven := value_even_of_positive_exponents (b :: ys) hpos
                  simpa [hb0] using heven
              have hmodEq :
                  valueOfExponents (a :: xs) % 2 =
                    valueOfExponents (b :: ys) % 2 := by
                rw [hvalueLeft, hvalueRight]
              have hzero : (a = 0) = (b = 0) := by
                rw [hparityLeft, hparityRight] at hmodEq
                by_cases ha0 : a = 0 <;> by_cases hb0 : b = 0 <;>
                  simp [ha0, hb0] at hmodEq ⊢
              by_cases ha0 : a = 0
              · have hb0 : b = 0 := by
                  rw [hzero] at ha0
                  exact ha0
                have htailLeft := (List.pairwise_cons.mp hleft).2
                have htailRight := (List.pairwise_cons.mp hright).2
                have hvalueTailLeft : 1 + valueOfExponents xs = n := by
                  simpa [valueOfExponents, ha0] using hvalueLeft
                have hvalueTailRight : 1 + valueOfExponents ys = n := by
                  simpa [valueOfExponents, hb0] using hvalueRight
                have htailValue : valueOfExponents xs = valueOfExponents ys := by
                  omega
                have hlt : valueOfExponents xs < n := by
                  omega
                have htailEq :=
                  ih (valueOfExponents xs) hlt xs ys htailLeft htailRight rfl
                    htailValue.symm
                simpa [ha0, hb0] using congrArg (List.cons 0) htailEq
              · have ha : 0 < a := Nat.pos_of_ne_zero ha0
                have hbNe : b ≠ 0 := by
                  intro hb0
                  apply ha0
                  rw [hzero]
                  exact hb0
                have hb : 0 < b := Nat.pos_of_ne_zero hbNe
                have hposLeft := all_positive_of_sorted_cons hleft ha
                have hposRight := all_positive_of_sorted_cons hright hb
                let leftDown := (a :: xs).map (· - 1)
                let rightDown := (b :: ys).map (· - 1)
                have hleftShift :
                    List.map (· + 1) leftDown = a :: xs := by
                  simpa [leftDown] using
                    map_succ_pred_of_positive_exponents (a :: xs) hposLeft
                have hrightShift :
                    List.map (· + 1) rightDown = b :: ys := by
                  simpa [rightDown] using
                    map_succ_pred_of_positive_exponents (b :: ys) hposRight
                have hleftDownSorted :=
                  pairwise_pred_of_positive_exponents (a :: xs) hleft hposLeft
                have hrightDownSorted :=
                  pairwise_pred_of_positive_exponents (b :: ys) hright hposRight
                have hleftDownValue :
                    2 * valueOfExponents leftDown = n := by
                  calc
                    2 * valueOfExponents leftDown =
                        valueOfExponents (List.map (· + 1) leftDown) :=
                      (valueOfExponents_map_succ leftDown).symm
                    _ = valueOfExponents (a :: xs) :=
                      congrArg valueOfExponents hleftShift
                    _ = n := hvalueLeft
                have hrightDownValue :
                    2 * valueOfExponents rightDown = n := by
                  calc
                    2 * valueOfExponents rightDown =
                        valueOfExponents (List.map (· + 1) rightDown) :=
                      (valueOfExponents_map_succ rightDown).symm
                    _ = valueOfExponents (b :: ys) :=
                      congrArg valueOfExponents hrightShift
                    _ = n := hvalueRight
                have hdownValue :
                    valueOfExponents leftDown = valueOfExponents rightDown := by
                  omega
                have hnpos : 0 < n := by
                  rw [← hvalueLeft]
                  simp only [valueOfExponents]
                  have hpow : 0 < 2 ^ a := Nat.pow_pos (by omega)
                  omega
                have hlt : valueOfExponents leftDown < n := by
                  omega
                have hdownEq := ih (valueOfExponents leftDown) hlt leftDown
                  rightDown hleftDownSorted hrightDownSorted rfl hdownValue.symm
                calc
                  a :: xs = List.map (· + 1) leftDown := hleftShift.symm
                  _ = List.map (· + 1) rightDown :=
                    congrArg (List.map (· + 1)) hdownEq
                  _ = b :: ys := hrightShift

private theorem strictly_increasing_expansions_unique (left right : List Nat)
    (hleft : List.Pairwise (· < ·) left)
    (hright : List.Pairwise (· < ·) right)
    (hvalue : valueOfExponents left = valueOfExponents right) :
    left = right := by
  exact increasing_expansions_unique_aux (valueOfExponents left) left right
    hleft hright rfl hvalue.symm

private def natLeBool (a b : Nat) : Bool := decide (a ≤ b)

private theorem valueOfExponents_perm {left right : List Nat}
    (h : left.Perm right) :
    valueOfExponents left = valueOfExponents right := by
  induction h with
  | nil => rfl
  | cons exponent h ih => simp [valueOfExponents, ih]
  | swap a b xs => simp only [valueOfExponents]; omega
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

private theorem pairwise_le_nodup_implies_lt {xs : List Nat}
    (hle : List.Pairwise (· ≤ ·) xs) (hnodup : xs.Nodup) :
    List.Pairwise (· < ·) xs := by
  induction xs with
  | nil => exact List.Pairwise.nil
  | cons x xs ih =>
      have hpairwise := List.pairwise_cons.mp hle
      have hnodup' := List.nodup_cons.mp hnodup
      apply List.Pairwise.cons
      · intro y hy
        have hxy := hpairwise.1 y hy
        have hne : x ≠ y := by
          intro heq
          apply hnodup'.1
          simpa [heq] using hy
        omega
      · exact ih hpairwise.2 hnodup'.2

/-- Two duplicate-free exponent lists with the same value differ only by order. -/
theorem expansions_unique_up_to_permutation (left right : List Nat)
    (hleft : left.Nodup) (hright : right.Nodup)
    (hvalue : valueOfExponents left = valueOfExponents right) :
    left.Perm right := by
  let sortedLeft := List.mergeSort left natLeBool
  let sortedRight := List.mergeSort right natLeBool
  have htrans : ∀ a b c : Nat,
      natLeBool a b = true → natLeBool b c = true → natLeBool a c = true := by
    intro a b c hab hbc
    simp [natLeBool] at hab hbc ⊢
    omega
  have htotal : ∀ a b : Nat, (natLeBool a b || natLeBool b a) = true := by
    intro a b
    simp [natLeBool]
    omega
  have hleftSortedLe : List.Pairwise (· ≤ ·) sortedLeft := by
    simpa [sortedLeft, natLeBool] using
      List.pairwise_mergeSort htrans htotal left
  have hrightSortedLe : List.Pairwise (· ≤ ·) sortedRight := by
    simpa [sortedRight, natLeBool] using
      List.pairwise_mergeSort htrans htotal right
  have hleftPerm : sortedLeft.Perm left := List.mergeSort_perm left natLeBool
  have hrightPerm : sortedRight.Perm right := List.mergeSort_perm right natLeBool
  have hleftSortedNodup : sortedLeft.Nodup :=
    (List.Perm.nodup_iff hleftPerm).2 hleft
  have hrightSortedNodup : sortedRight.Nodup :=
    (List.Perm.nodup_iff hrightPerm).2 hright
  have hleftSorted :=
    pairwise_le_nodup_implies_lt hleftSortedLe hleftSortedNodup
  have hrightSorted :=
    pairwise_le_nodup_implies_lt hrightSortedLe hrightSortedNodup
  have hsortedValue : valueOfExponents sortedLeft = valueOfExponents sortedRight := by
    calc
      valueOfExponents sortedLeft = valueOfExponents left :=
        valueOfExponents_perm hleftPerm
      _ = valueOfExponents right := hvalue
      _ = valueOfExponents sortedRight :=
        (valueOfExponents_perm hrightPerm).symm
  have hsortedEq :=
    strictly_increasing_expansions_unique sortedLeft sortedRight
      hleftSorted hrightSorted hsortedValue
  exact hleftPerm.symm.trans (hsortedEq.symm ▸ hrightPerm)

theorem equal_values_have_equal_canonical_expansions (n m : Nat)
    (h : n = m) : exponents n = exponents m := by
  cases h
  rfl

end BinaryUniqueness
