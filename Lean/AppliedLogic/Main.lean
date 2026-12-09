import Syllogisms
import DetectiveDeduction
import EthicsConsistency
import SocialAssumptions

#eval IO.println "=== Syllogisms ==="
#print axioms Syllogisms.socratesIsMortal
#print axioms Syllogisms.categoricalChain
#eval IO.println ""

#eval IO.println "=== Detective Deduction ==="
#print axioms DetectiveDeduction.identifySuspect
#print axioms DetectiveDeduction.contradictoryTestimony
#eval IO.println ""

#eval IO.println "=== Ethics Consistency ==="
#print axioms EthicsConsistency.boundaryConflict
#print axioms EthicsConsistency.permissionUnderWaiver
#eval IO.println ""

#eval IO.println "=== Social Assumptions ==="
#print axioms SocialAssumptions.outcomeWithExplicitMechanism

def main : IO Unit := do
  IO.println "Lean logic practice modules compiled successfully."
