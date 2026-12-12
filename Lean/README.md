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
- Choose how to process a Lean file in a vanilla Lean environment without Batteries:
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
- Build and run an isolated Aesop/Batteries Lake project:
  - Usage:
    ```bash
    lake build
    ./run_lake.sh Main.lean
    ```
    The runner uses `lake env lean --run`, and `Main.lean` defines `main`.
  - Both projects use Lean 4.36.0, Batteries, and Aesop without depending on Mathlib.
  - To type-check a Lean file without running `main`, use `lake env lean <LeanFile.lean>` from the relevant project directory.


### \<List>

- [Binary Expansion (2026.12.10)](#binary-expansion-20261210)
- [Applied Logic (2026.12.09)](#applied-logic-20261209)
- [Basic Proofs (2026.11.29)](#basic-proofs-20261129)
- [Fibonacci Sequence (2026.11.23)](#fibonacci-sequence-20261123)



## [Binary Expansion (2026.12.10)](#list)

- Prove that every natural number has a representation as a sum of powers of two, using Lean 4, Aesop, and Batteries without Mathlib. Uniqueness is intentionally excluded because its proof was too complex for this project's scope.
- Each Lean module has a dated docstring and comments describing its definitions and proof strategy.
- Model binary expansions as exponent lists stored least-significant exponent first:
  - [BinaryExistence.lean](./BinaryExpansion/BinaryExistence.lean): recursively construct an expansion using parity and division by two, prove its value, and check concrete examples with Aesop
  - [AxiomAudit.lean](./BinaryExpansion/AxiomAudit.lean): inspect the axioms used by selected theorems
- [Main.lean](./BinaryExpansion/Main.lean) prints representative checked theorems and proof terms.
- Build and run from this directory:
  ```bash
  cd BinaryExpansion
  ./run_lake.sh Main.lean
  ```
- Check the axiom dependencies separately:
  ```bash
  lake build
  lake env lean AxiomAudit.lean
  ```
- Main output
  ```text
  ============================
  Lean Binary Expansion Proofs
  ============================

  === Existence ===
  BinaryExistence.exists_duplicate_free_binary_expansion : ∀ (n : Nat),
    ∃ xs, xs.Nodup ∧ BinaryExistence.valueOfExponents xs = n

  === Concrete Examples ===
  theorem BinaryExistence.concrete_binary_0 : BinaryExistence.valueOfExponents (BinaryExistence.exponents 0) = 0 :=
  BinaryExistence.exponents_value 0
  0: []
  theorem BinaryExistence.concrete_binary_1 : BinaryExistence.valueOfExponents (BinaryExistence.exponents 1) = 1 :=
  BinaryExistence.exponents_value 1
  1: [0]
  theorem BinaryExistence.concrete_binary_2 : BinaryExistence.valueOfExponents (BinaryExistence.exponents 2) = 2 :=
  BinaryExistence.exponents_value 2
  2: [1]
  theorem BinaryExistence.concrete_binary_3 : BinaryExistence.valueOfExponents (BinaryExistence.exponents 3) = 3 :=
  BinaryExistence.exponents_value 3
  3: [0, 1]
  theorem BinaryExistence.concrete_binary_4 : BinaryExistence.valueOfExponents (BinaryExistence.exponents 4) = 4 :=
  BinaryExistence.exponents_value 4
  4: [2]
  theorem BinaryExistence.concrete_binary_5 : BinaryExistence.valueOfExponents (BinaryExistence.exponents 5) = 5 :=
  BinaryExistence.exponents_value 5
  5: [0, 2]
  theorem BinaryExistence.concrete_binary_604 : BinaryExistence.valueOfExponents (BinaryExistence.exponents 604) = 604 :=
  BinaryExistence.exponents_value 604
  604: [2, 3, 4, 6, 9]
  theorem BinaryExistence.concrete_binary_1203 : BinaryExistence.valueOfExponents (BinaryExistence.exponents 1203) = 1203 :=
  BinaryExistence.exponents_value 1203
  1203: [0, 1, 4, 5, 7, 10]
  theorem BinaryExistence.concrete_binary_292513 : BinaryExistence.valueOfExponents (BinaryExistence.exponents 292513) = 292513 :=
  BinaryExistence.exponents_value 292513
  292513: [0, 5, 7, 9, 10, 12, 13, 14, 18]

  Binary expansion proofs compiled and ran successfully.
  ```


## [Applied Logic (2026.12.09)](#list)

- Practice automated proof search with Aesop and standard utilities from Batteries, without Mathlib
- Each module starts with a dated docstring; comments explain the scenario premises and the purpose of its proof tactics.
- Model four kinds of everyday reasoning:
  - [Syllogisms.lean](./AppliedLogic/Syllogisms.lean): chain universal implications and compare named premises with explicit theorem parameters
  - [DetectiveDeduction.lean](./AppliedLogic/DetectiveDeduction.lean): use safe alibi rules and an unsafe branching rule to identify suspects
  - [EthicsConsistency.lean](./AppliedLogic/EthicsConsistency.lean): derive a normative conflict and verify a confidentiality-waiver boundary
  - [SocialAssumptions.lean](./AppliedLogic/SocialAssumptions.lean): expose the implementation premise needed to derive a policy outcome
- [Main.lean](./AppliedLogic/Main.lean) prints a proof term from each scenario
- Build and run from this directory:
  ```bash
  cd AppliedLogic
  lake build
  ./run_lake.sh Main.lean
  ```
- Results
  <details open="">
    <summary>Output</summary>

  ```text
  ================================
  Applied Logic: Proof Summaries
  ================================

  === Syllogisms ===
  theorem Syllogisms.socratesIsMortal : Syllogisms.Mortal Syllogisms.Person.socrates :=
  Syllogisms.universalMortalityRule Syllogisms.socratesHumanPremise

  === Detective Deduction ===
  theorem DetectiveDeduction.identifySuspect : ∀ {s : DetectiveDeduction.Suspect},
    DetectiveDeduction.AtScene s → DetectiveDeduction.HasMotive s → DetectiveDeduction.Culprit s :=
  fun {s} scene motive => DetectiveDeduction.sceneAndMotiveRule scene motive

  === Ethics Consistency ===
  theorem EthicsConsistency.boundaryConflict : EthicsConsistency.WhistleblowerProtected →
    EthicsConsistency.ConfidentialityApplies → False :=
  fun whistleblower confidential =>
    have permitted := EthicsConsistency.protectionPermissionRule whistleblower;
    have forbidden := EthicsConsistency.confidentialityProhibitionRule confidential;
    EthicsConsistency.forbiddenExcludesPermission forbidden permitted

  === Social Assumptions ===
  theorem SocialAssumptions.outcomeWithExplicitMechanism : SocialAssumptions.Incentive →
    SocialAssumptions.ImprovedOutcome :=
  fun incentive =>
    have adopted := SocialAssumptions.incentivePromotesAdoption incentive;
    have implemented := SocialAssumptions.incentiveSuppliesImplementation incentive;
    have outcome := SocialAssumptions.adoptionAndImplementationImproveOutcome adopted implemented;
    outcome

  Lean logic practice modules compiled successfully.
  ```
  </details>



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
