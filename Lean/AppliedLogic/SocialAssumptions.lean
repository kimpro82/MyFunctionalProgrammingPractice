import Aesop
import Batteries

/-!
# Social Assumptions / 2026.12.09

The model distinguishes policy adoption from implementation. An incentive
alone does not establish implementation, so the outcome proof must use the
explicit institutional bridge.
-/

namespace SocialAssumptions

axiom Incentive : Prop
axiom PolicyAdopted : Prop
axiom Implemented : Prop
axiom ImprovedOutcome : Prop

-- Incentives promote adoption and provide an explicit implementation premise.
axiom incentivePromotesAdoption : Incentive → PolicyAdopted
axiom incentiveSuppliesImplementation : Incentive → Implemented
axiom policyEffect : PolicyAdopted → Implemented → ImprovedOutcome

-- This unsafe rule branches into adoption and implementation subgoals.
@[aesop unsafe]
theorem adoptionAndImplementationImproveOutcome :
    PolicyAdopted → Implemented → ImprovedOutcome :=
  policyEffect

-- The failed search isolates implementation as the missing premise.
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

-- Audit the assumptions required for the claimed outcome.
#print axioms outcomeWithExplicitMechanism

end SocialAssumptions
