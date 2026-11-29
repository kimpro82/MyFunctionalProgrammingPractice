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
- From this directory, run any Lean file with:
  ```bash
  ./run.sh <LeanFile.lean>
  ```
- `run.sh` uses `lean --run`; to execute a file as a program, define a `main` function in it.
- To compile and type-check a Lean file without running it, use:
  ```bash
  ./check.sh <LeanFile.lean>
  ```
- `BasicProofs.lean` uses `#print` to show each theorem's type and proof term. `check.sh` prints a success message after the file type-checks; Lean errors are reported normally.


### \<List>

- [Fibonacci Sequence (2026.11.23)](#fibonacci-sequence-20261123)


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
