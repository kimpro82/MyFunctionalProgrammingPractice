import Syllogisms
import DetectiveDeduction
import EthicsConsistency
import SocialAssumptions

#print axioms Syllogisms.socratesIsMortal
#print axioms Syllogisms.categoricalChain
#eval IO.println ""

#print axioms DetectiveDeduction.identifySuspect
#print axioms DetectiveDeduction.contradictoryTestimony
#eval IO.println ""

#print axioms EthicsConsistency.boundaryConflict
#print axioms EthicsConsistency.permissionUnderWaiver
#eval IO.println ""

#print axioms SocialAssumptions.outcomeWithExplicitMechanism

def main : IO Unit := do
  IO.println "Lean logic practice modules compiled successfully."
