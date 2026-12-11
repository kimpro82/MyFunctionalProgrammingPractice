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
- Build and run an isolated Aesop/Batteries Lake project from its subdirectory:
  ```bash
  cd AppliedLogic
  lake build
  ./run_lake.sh Main.lean
  ```
  In `AppliedLogic`, `run_lake.sh` runs the selected file with `lake env lean --run`; `Main.lean` defines `main`. The `ProofSearch` runner uses an explicit `--run` option:
  ```bash
  cd ../ProofSearch
  ./run_lake.sh --run Main.lean
  ```
  Omit `--run` to show only requested diagnostics, for example `./run_lake.sh --trace` or `./run_lake.sh --stats`. Both projects use Lean 4.36.0, Batteries, and Aesop without depending on Mathlib. To type-check a Lean file without running `main`, use `lake env lean <LeanFile.lean>` from the relevant project directory.


### \<List>

- [Proof Search (2026.12.10)](#proof-search-20261210)
- [Applied Logic (2026.12.09)](#applied-logic-20261209)
- [Basic Proofs (2026.11.29)](#basic-proofs-20261129)
- [Fibonacci Sequence (2026.11.23)](#fibonacci-sequence-20261123)



## [Proof Search (2026.12.10)](#list)

- Practice Aesop proof search and Lean theorem inspection with a lightweight Lake project using Batteries and Aesop, without Mathlib.
- Each Lean module has a dated docstring and comments describing its definitions and proof strategy.
- Model binary expansions as exponent lists stored least-significant exponent first:
  - [BinaryExistence.lean](./ProofSearch/BinaryExistence.lean): recursively construct an expansion using parity and division by two, prove its value, and check concrete examples with Aesop
  - [BinaryUniqueness.lean](./ProofSearch/BinaryUniqueness.lean): establish equality for lists assumed to be the canonical output of the expansion function; this is not uniqueness for arbitrary equal-valued exponent lists
  - [SearchTuning.lean](./ProofSearch/SearchTuning.lean): register a deterministic constructor as an Aesop safe rule and solve example goals
  - [AxiomAudit.lean](./ProofSearch/AxiomAudit.lean): inspect the axioms used by selected theorems
- [Main.lean](./ProofSearch/Main.lean) prints a representative checked theorem and proof term from each topic.
- Build and run from this directory:
  ```bash
  cd ProofSearch
  ./run_lake.sh --run Main.lean
  ```
- To control Aesop search diagnostics for a fresh goal:
  ```bash
  ./run_lake.sh --trace
  ./run_lake.sh --stats
  ```
  These options run [TraceSearch.lean](./ProofSearch/TraceSearch.lean), which
  asks Aesop to prove a goal using the registered safe constructor rule. They
  print diagnostics only; `Main.lean` runs only when selected with `--run`.
- Main output
  <details open="">
    <summary><code>./run_lake.sh --run Main.lean</code></summary>

  ```text
  ===================================================
  Lean Proof Search Practice: Binary Expansion Proofs
  ===================================================

  === Binary Existence ===
  theorem BinaryExistence.exists_binary_expansion : ∀ (n : Nat),
    ∃ exponents, BinaryExistence.valueOfExponents exponents = n :=
  fun n => Exists.intro (BinaryExistence.exponents n) (BinaryExistence.exponents_value n)

  === Concrete Example ===
  theorem BinaryExistence.concrete_binary_7 : BinaryExistence.valueOfExponents (BinaryExistence.exponents 7) = 7 :=
  BinaryExistence.exponents_value 7

  === Canonical Uniqueness ===
  theorem BinaryUniqueness.canonical_expansion_unique : ∀ (n : Nat) (left right : List Nat),
    left = BinaryExistence.exponents n → right = BinaryExistence.exponents n → left = right :=
  fun n left right hleft hright => Eq.symm hleft ▸ Eq.symm hright ▸ of_eq_true (eq_self (BinaryExistence.exponents n))

  === Aesop Rule Search ===
  theorem SearchTuning.hasPropertyZero : SearchTuning.HasProperty 0 :=
  SearchTuning.HasProperty.base
  ```
  </details>
- Aesop trace output
  <details>
    <summary><code>./run_lake.sh --trace</code></summary>

  ```text
  === Aesop Detailed Search Trace ===
  [aesop] ✅️ ✅️ (G0) [100.0000%] ⋯ ⊢ SearchTuning.HasProperty 0
  [aesop] Initial goal:
        ⊢ SearchTuning.HasProperty 0
  [aesop] ❌️ ✅️ Normalisation
  [aesop] Goal after normalisation:
        ⊢ SearchTuning.HasProperty 0
  [aesop] ✅️ ✅️ Safe rules
    [aesop] ✅️ ✅️ safe|tactic|global|Aesop.BuiltinRule.preprocess
  [aesop] ✅️ 🆕 ❓️ R0 [100.0000%] safe|tactic|global|Aesop.BuiltinRule.preprocess
    [aesop] ✅️ Metadata
      [aesop] ID: 0
      [aesop] Rule: [0/safe] safe|tactic|global|Aesop.BuiltinRule.preprocess
      [aesop] Success probability: 100.0000%
      [aesop] Parent goal: 0
      [aesop] Child goals: [1]
      [aesop] State: unknown
      [aesop] Irrelevant: false
      [aesop] Introduced metavariables: []
      [aesop] Assigned   metavariables: []
  [aesop] ✅️ 🆕 ❓️ G1 [100.0000%] ⋯ ⊢ SearchTuning.HasProperty 0
    [aesop] ⊢ SearchTuning.HasProperty 0
    [aesop] ✅️ Metadata
      [aesop] ID: 1
      [aesop] ✅️ Pre-normalisation goal (_uniq.14.2):
        [aesop] ⊢ SearchTuning.HasProperty 0
      [aesop] Post-normalisation goal: <goal not normalised>
      [aesop] Metavariables: []
      [aesop] Parent rapp:  some (0)
      [aesop] Child rapps:  []
      [aesop] Origin: subgoal
      [aesop] Depth: 1
      [aesop] State: ❓️ unknown
      [aesop] Forward rule matches: 0
      [aesop] Irrelevant: no
      [aesop] Forced unprovable: no
      [aesop] Added in iteration: 1
      [aesop] Last expanded in iteration: never
      [aesop] ✅️ Forward state
        [aesop]
      [aesop] Unsafe rule queue: <not selected>
      [aesop] Failed rules: <none>
  [aesop] ✅️ 🏁 (G1) [100.0000%] ⋯ ⊢ SearchTuning.HasProperty 0
    [aesop] Initial goal:
          ⊢ SearchTuning.HasProperty 0
    [aesop] ❌️ ✅️ Normalisation
      [aesop] ❌️ ❌️ norm|tactic|global|Aesop.BuiltinRules.intros
        [aesop] nothing to introduce
      [aesop] ❌️ ❌️ <norm unfold>
        [aesop] nothing to unfold
      [aesop] ❌️ ❌️ <norm simp>
        [aesop] norm simp left the goal unchanged
    [aesop] Goal after normalisation:
          ⊢ SearchTuning.HasProperty 0
    [aesop] ✅️ 🏁 Safe rules
      [aesop] ✅️ ❌️ safe|tactic|global|Aesop.BuiltinRules.assumption
        [aesop] Tactic `Aesop.BuiltinRules.assumption` failed: no matching assumption found

            ⊢ SearchTuning.HasProperty 0
      [aesop] ✅️ ❌️ safe|tactic|global|Aesop.BuiltinRules.rfl
        [aesop] Tactic `rfl` failed: Expected the goal to be a binary relation

            Hint: Reflexivity tactics can only be used on goals of the form `x ~ x` or `R x x`

            ⊢ SearchTuning.HasProperty 0
      [aesop] ✅️ 🏁 safe|apply|global|SearchTuning.HasProperty.base
  [aesop] ✅️ 🆕 🏁 R1 [100.0000%] safe|apply|global|SearchTuning.HasProperty.base
    [aesop] ✅️ Metadata
      [aesop] ID: 1
      [aesop] Rule: [1/safe] safe|apply|global|SearchTuning.HasProperty.base
      [aesop] Success probability: 100.0000%
      [aesop] Parent goal: 1
      [aesop] Child goals: []
      [aesop] State: proven
      [aesop] Irrelevant: true
      [aesop] Introduced metavariables: []
      [aesop] Assigned   metavariables: []

  Aesop trace example completed.
  ```
  </details>
- Aesop statistics output
  <details open="">
    <summary><code>./run_lake.sh --stats</code></summary>

  ```text
  === Aesop Search Statistics ===
  [aesop.stats] Total: 19.8ms
  [aesop.stats] Configuration parsing: 0.0ms
  [aesop.stats] Rule set construction: 2.3ms
  [aesop.stats] Script generation: 0.0ms
  [aesop.stats] Script generated: no
  [aesop.stats] ✅️ Search: 17.1ms
    [aesop.stats] Rule selection: 1.4ms
    [aesop.stats] Forward state updates: 0.8ms
    [aesop.stats] ✅️ Rule applications: 5.2ms [total / successful / failed]
      [aesop.stats] [1 2.7ms / 1 2.7ms / 0 0.0ms] safe|tactic|global|Aesop.BuiltinRule.preprocess
      [aesop.stats] [1 0.6ms / 0 0.0ms / 1 0.6ms] safe|tactic|global|Aesop.BuiltinRules.rfl
      [aesop.stats] [1 0.4ms / 1 0.4ms / 0 0.0ms] <norm unfold>
      [aesop.stats] [1 0.4ms / 1 0.4ms / 0 0.0ms] safe|apply|global|SearchTuning.HasProperty.base
      [aesop.stats] [1 0.3ms / 0 0.0ms / 1 0.3ms] safe|tactic|global|Aesop.BuiltinRules.assumption
      [aesop.stats] [1 0.2ms / 0 0.0ms / 1 0.2ms] norm|tactic|global|Aesop.BuiltinRules.intros
      [aesop.stats] [1 0.2ms / 1 0.2ms / 0 0.0ms] <norm simp>

  Aesop trace example completed.
  ```
  </details>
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
