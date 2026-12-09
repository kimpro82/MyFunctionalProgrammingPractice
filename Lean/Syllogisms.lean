import Aesop
import Batteries

/-!
# Applied logic with Aesop

Four small scenarios demonstrate classical syllogisms, detective deductions,
ethical consistency, and missing-premise detection in social models.
-/

namespace Syllogisms

inductive Person where
  | socrates
  | plato
  deriving DecidableEq

axiom Human : Person → Prop
axiom Mortal : Person → Prop

axiom socratesIsHuman : Human .socrates
axiom allHumansAreMortal : ∀ person, Human person → Mortal person

@[aesop safe]
theorem socratesHumanPremise : Human .socrates := socratesIsHuman

@[aesop safe]
theorem universalMortalityRule {person} (human : Human person) :
    Mortal person :=
  allHumansAreMortal person human

theorem socratesIsMortal : Mortal .socrates := by
  set_option trace.aesop true in
  set_option trace.aesop.proof true in
  aesop

-- A four-link universal chain is solved by repeatedly instantiating implications.
theorem categoricalChain (A B C D : Person → Prop) (person : Person)
    (hAB : ∀ x, A x → B x) (hBC : ∀ x, B x → C x)
    (hCD : ∀ x, C x → D x) (hA : A person) : D person := by
  aesop?

-- Unlike the first proof, this version records every premise in its interface.
theorem parameterizedSyllogism (person : Person)
    (human : Human person) (mortality : ∀ x, Human x → Mortal x) :
    Mortal person := by
  aesop

#print axioms socratesIsMortal
#print socratesIsMortal
#print axioms categoricalChain

end Syllogisms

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

namespace EthicsConsistency

inductive Action where
  | discloseProtectedInformation
  deriving DecidableEq

axiom WhistleblowerProtected : Prop
axiom ConfidentialityApplies : Prop
axiom Permitted : Action → Prop
axiom Obliged : Action → Prop
axiom Forbidden : Action → Prop
axiom protectionObligesDisclosure :
  WhistleblowerProtected → Obliged .discloseProtectedInformation

axiom protectionPermitsDisclosure :
  WhistleblowerProtected → Permitted .discloseProtectedInformation
axiom confidentialityForbidsDisclosure :
  ConfidentialityApplies → Forbidden .discloseProtectedInformation
axiom forbiddenExcludesPermission :
  ∀ {action}, Forbidden action → ¬ Permitted action
axiom forbiddenRequiresConfidentiality :
  Forbidden .discloseProtectedInformation → ConfidentialityApplies

@[aesop safe]
theorem protectionPermissionRule :
    WhistleblowerProtected → Permitted .discloseProtectedInformation :=
  protectionPermitsDisclosure

@[aesop safe]
theorem confidentialityProhibitionRule :
    ConfidentialityApplies → Forbidden .discloseProtectedInformation :=
  confidentialityForbidsDisclosure

@[aesop safe]
theorem prohibitionRule {action} (forbidden : Forbidden action) :
    ¬ Permitted action :=
  forbiddenExcludesPermission forbidden

@[aesop safe]
theorem waiverRule (waived : ¬ ConfidentialityApplies) :
    ¬ Forbidden .discloseProtectedInformation := by
  intro forbidden
  exact waived (forbiddenRequiresConfidentiality forbidden)

theorem whistleblowerDuty (whistleblower : WhistleblowerProtected) :
    Obliged .discloseProtectedInformation :=
  protectionObligesDisclosure whistleblower

theorem boundaryConflict (whistleblower : WhistleblowerProtected)
    (confidential : ConfidentialityApplies) : False := by
  have permitted : Permitted .discloseProtectedInformation := by
    aesop
  have forbidden : Forbidden .discloseProtectedInformation := by
    aesop
  exact forbiddenExcludesPermission forbidden permitted

theorem permissionUnderWaiver (whistleblower : WhistleblowerProtected)
    (waived : ¬ ConfidentialityApplies) :
    Permitted .discloseProtectedInformation ∧
      ¬ Forbidden .discloseProtectedInformation := by
  constructor
  · aesop?
  · intro forbidden
    exact waived (forbiddenRequiresConfidentiality forbidden)

#print axioms boundaryConflict
#print axioms permissionUnderWaiver

end EthicsConsistency

namespace SocialAssumptions

axiom Incentive : Prop
axiom PolicyAdopted : Prop
axiom Implemented : Prop
axiom ImprovedOutcome : Prop

axiom incentivePromotesAdoption : Incentive → PolicyAdopted
axiom incentiveSuppliesImplementation : Incentive → Implemented
axiom policyEffect : PolicyAdopted → Implemented → ImprovedOutcome

@[aesop unsafe]
theorem adoptionAndImplementationImproveOutcome :
    PolicyAdopted → Implemented → ImprovedOutcome :=
  policyEffect

theorem outcomeWithExplicitMechanism (incentive : Incentive) :
    ImprovedOutcome := by
  have adopted : PolicyAdopted := incentivePromotesAdoption incentive
  have implemented : Implemented := by
    -- Aesop cannot derive implementation from the incentive alone.
    fail_if_success aesop
    exact incentiveSuppliesImplementation incentive
  have outcome : ImprovedOutcome := by
    aesop
  exact outcome

#print axioms outcomeWithExplicitMechanism

end SocialAssumptions

def main : IO Unit := do
  IO.println "Applied logic examples compiled successfully."
