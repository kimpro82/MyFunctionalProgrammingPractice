import Aesop
import Batteries

/-!
# Detective Deduction / 2026.12.09

The alibi rule safely excludes a suspect from the scene. The unsafe culprit
rule branches into separate scene and motive obligations. The final theorem
shows how conflicting testimony yields `False`.
-/

namespace DetectiveDeduction

inductive Suspect where
  | ada
  | ben
  | cy
  deriving DecidableEq

-- These predicates record the evidence and conclusion for each suspect.
axiom AtScene : Suspect → Prop
axiom HasMotive : Suspect → Prop
axiom HasAlibi : Suspect → Prop
axiom Culprit : Suspect → Prop

axiom alibiExcludesScene : ∀ {s}, HasAlibi s → ¬ AtScene s

-- An alibi safely rules out presence at the scene.
@[aesop safe]
theorem alibiRulesOutScene {s} (alibi : HasAlibi s) : ¬ AtScene s :=
  alibiExcludesScene alibi

axiom sceneAndMotiveIdentifyCulprit : ∀ {s}, AtScene s → HasMotive s → Culprit s

-- Proving a culprit branches into the two evidence obligations.
@[aesop unsafe]
theorem sceneAndMotiveRule {s} (scene : AtScene s) (motive : HasMotive s) :
    Culprit s :=
  sceneAndMotiveIdentifyCulprit scene motive

-- Aesop uses the unsafe rule and discharges both obligations from the inputs.
theorem identifySuspect {s} (scene : AtScene s) (motive : HasMotive s) :
    Culprit s := by
  aesop

-- The alibi contradicts direct scene evidence.
theorem contradictoryTestimony {s} (alibi : HasAlibi s) (scene : AtScene s) :
    False := by
  have noScene : ¬ AtScene s := alibiRulesOutScene alibi
  exact noScene scene

-- Audit the premises behind identification and contradiction.
#print axioms identifySuspect
#print axioms contradictoryTestimony

end DetectiveDeduction
