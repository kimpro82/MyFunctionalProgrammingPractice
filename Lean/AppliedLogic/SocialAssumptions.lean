import Aesop
import Batteries

/-!
# Missing-premise detection in a social model

The search for implementation below intentionally fails with only the stated
incentive. The named institutional bridge is the additional premise needed
before the outcome rule can be applied.
-/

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
