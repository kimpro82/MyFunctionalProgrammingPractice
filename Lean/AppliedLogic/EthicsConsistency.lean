import Aesop
import Batteries

/-!
# Ethics Consistency / 2026.12.09

This model separates permission, obligation, and prohibition. Applying
whistleblower protection and confidentiality together creates a conflict;
waiving confidentiality provides a consistent boundary case.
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

-- These policy premises intentionally expose the assumptions being audited.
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

-- Register the policy implications as safe Aesop rules.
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

-- Both rules apply here, so permission and prohibition contradict.
theorem boundaryConflict (whistleblower : WhistleblowerProtected)
    (confidential : ConfidentialityApplies) : False := by
  have permitted : Permitted .discloseProtectedInformation := by
    aesop
  have forbidden : Forbidden .discloseProtectedInformation := by
    aesop
  exact forbiddenExcludesPermission forbidden permitted

-- When confidentiality is waived, disclosure is permitted and not forbidden.
theorem permissionUnderWaiver (whistleblower : WhistleblowerProtected)
    (waived : ¬ ConfidentialityApplies) :
    Permitted .discloseProtectedInformation ∧
      ¬ Forbidden .discloseProtectedInformation := by
  constructor
  · aesop
  · intro forbidden
    exact waived (forbiddenRequiresConfidentiality forbidden)

-- Display the policy assumptions used in both boundary cases.
#print axioms boundaryConflict
#print axioms permissionUnderWaiver

end EthicsConsistency
