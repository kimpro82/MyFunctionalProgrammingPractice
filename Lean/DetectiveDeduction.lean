import Aesop
import Batteries

/-!
# Detective deduction

Evidence rules are scoped to Aesop: the alibi rule is safe, while identifying a
culprit branches into the two independent evidence obligations.
-/

namespace DetectiveDeduction

inductive Suspect where
  | ada
  | ben
  | cy
  deriving DecidableEq

axiom AtScene : Suspect → Prop
axiom HasMotive : Suspect → Prop
axiom HasAlibi : Suspect → Prop
axiom Culprit : Suspect → Prop

axiom alibiExcludesScene : ∀ {s}, HasAlibi s → ¬ AtScene s

@[aesop safe]
theorem alibiRulesOutScene {s} (alibi : HasAlibi s) : ¬ AtScene s :=
  alibiExcludesScene alibi

axiom sceneAndMotiveIdentifyCulprit : ∀ {s}, AtScene s → HasMotive s → Culprit s

@[aesop unsafe]
theorem sceneAndMotiveRule {s} (scene : AtScene s) (motive : HasMotive s) :
    Culprit s :=
  sceneAndMotiveIdentifyCulprit scene motive

theorem identifySuspect {s} (scene : AtScene s) (motive : HasMotive s) :
    Culprit s := by
  aesop?

theorem contradictoryTestimony {s} (alibi : HasAlibi s) (scene : AtScene s) :
    False := by
  have noScene : ¬ AtScene s := alibiRulesOutScene alibi
  exact noScene scene

#print axioms identifySuspect
#print axioms contradictoryTestimony

end DetectiveDeduction
