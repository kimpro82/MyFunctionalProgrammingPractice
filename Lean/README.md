# [My Lean Practice](../README.md)

I was inspired by a post [Lean verification of the Riemann Hypothesis (2026.11.21, Lean community blog)](https://leanprover-community.github.io/blog/posts/riemann-hypothesis/) and decided to give Lean theorem proving a try—with a much less ambitious theorem, of course.


### \<References>

- https://lean-lang.org/
- https://lean-lang.org/documentation/
- https://en.wikipedia.org/wiki/Fibonacci_sequence


### \<Note>

- Requires Lean 4.36.0
- Install elan and the required Lean toolchain with:
  ```bash
  ./install_elan.sh
  ```
  This requires `curl` and an internet connection.
- Choose how to process a Lean file:
  - To run it as a program, use:
    ```bash
    ./run.sh <LeanFile.lean>
    ```
    `run.sh` uses `lean --run`, so the file must define a `main` function.
  - To compile and type-check it without invoking `main`, use:
    ```bash
    ./check.sh <LeanFile.lean>
    ```
    A `main` function is not required. Lean reports any errors, and the script prints a success message after the file type-checks.
- Build the Aesop/Batteries logic project from its subdirectory with:
  ```bash
  cd AppliedLogic && lake build
  ```
  The isolated Lake project uses Lean 4.36.0, Batteries, and Aesop; it does not depend on Mathlib.


### \<List>

- [Basic Proofs (2026.11.29)](#basic-proofs-20261129)
- [Fibonacci Sequence (2026.11.23)](#fibonacci-sequence-20261123)
- [Automated Logic Search](#automated-logic-search)

## Automated Logic Search

- [Syllogisms.lean](./AppliedLogic/Syllogisms.lean): classical and multi-step syllogisms
- [DetectiveDeduction.lean](./AppliedLogic/DetectiveDeduction.lean): suspect evidence with scoped safe and unsafe Aesop rules
- [EthicsConsistency.lean](./AppliedLogic/EthicsConsistency.lean): normative conflicts, boundary conditions, and axiom audits
- [SocialAssumptions.lean](./AppliedLogic/SocialAssumptions.lean): expose an implementation premise missing from an incentive-only model
- [Main.lean](./AppliedLogic/Main.lean): imports every scenario as the Lake executable entry point



## [Basic Proofs (2026.11.29)](#list)

- Demonstrate five beginner-level Lean proofs using only the standard library
- Show each theorem's type and proof term with `#print`
- Code and Output
  <details>
    <summary>Code : BasicProofs.lean</summary>

  ```lean
  /-!
  ……
  -/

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
  ```
  </details>
  <details open="">
    <summary>Output</summary>

  ```text
  theorem add_comm_demo : ∀ (a b : Nat), a + b = b + a :=
  fun a b => Nat.add_comm a b

  theorem imp_first : ∀ (P Q : Prop), P → Q → P :=
  fun P Q hP hQ => hP

  theorem add_zero_demo : ∀ (n : Nat), n + 0 = n :=
  fun n => Eq.refl (n + 0)

  theorem and_symm : ∀ (P Q : Prop), P ∧ Q → Q ∧ P :=
  fun P Q h => ⟨h.right, h.left⟩

  theorem double_neg_intro : ∀ (P : Prop), P → ¬¬P :=
  fun P hP hNotP => hNotP hP

  Lean check passed: BasicProofs.lean
  ```
  </details>


## [Fibonacci Sequence (2026.11.23)](#list)

- Generate Fibonacci numbers from index `0` through `10`
- Compare direct recursion with a tail-recursive sequence generator that carries the current and next values
- Code and Output
  <details>
    <summary>Code : FibonacciSequence.lean</summary>

  ```lean
  /-- Compute the `n`th Fibonacci number by the direct recursive definition. -/
  def fibRec : Nat → Nat
    | 0 => 0
    | 1 => 1
    | n + 2 => fibRec (n + 1) + fibRec n

  /-- Compute the `n`th Fibonacci number using tail recursion. -/
  def fibTail (n : Nat) : Nat :=
    let rec go : Nat → Nat → Nat → Nat
      | 0, a, _ => a
      | k + 1, a, b => go k b (a + b)
    go n 0 1

  /-- Generate Fibonacci values from index `0` through `limit` in linear time. -/
  def fibSeq (limit : Nat) : List Nat :=
    let rec go : Nat → Nat → Nat → List Nat → List Nat
      | 0, a, _, acc => (a :: acc).reverse
      | k + 1, a, b, acc => go k b (a + b) (a :: acc)
    go limit 0 1 []

  -- Uncomment these commands for quick inspection in the Lean editor.
  -- #eval fibRec 10
  -- #eval fibTail 10
  -- #eval fibRec 10 == fibTail 10
  -- #eval fibSeq 10

  /-- Print both implementations' Fibonacci values for indices `0` through `10`. -/
  def main : IO Unit := do
    IO.println s!"Standard recursion (0..10): {(List.range 11).map fibRec}"
    IO.println s!"Tail recursion (0..10): {fibSeq 10}"
  ```
  </details>
  <details open="">
    <summary>Output</summary>

  ```text
  Standard recursion (0..10): [0, 1, 1, 2, 3, 5, 8, 13, 21, 34, 55]
  Tail recursion (0..10): [0, 1, 1, 2, 3, 5, 8, 13, 21, 34, 55]
  ```
  </details>
