import Aesop
import Batteries

/-!
# Normative rule consistency

The first theorem audits a deliberate conflict when both rules apply. A
confidentiality waiver supplies an explicit boundary where permission is
consistent with the absence of a prohibition.
-/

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
