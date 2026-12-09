import Syllogisms
import DetectiveDeduction
import EthicsConsistency
import SocialAssumptions

#eval IO.println "================================"
#eval IO.println "Applied Logic: Proof Summaries"
#eval IO.println "================================"
#eval IO.println ""

#eval IO.println "=== Syllogisms ==="
#print Syllogisms.socratesIsMortal
#eval IO.println ""

#eval IO.println "=== Detective Deduction ==="
#print DetectiveDeduction.identifySuspect
#eval IO.println ""

#eval IO.println "=== Ethics Consistency ==="
#print EthicsConsistency.boundaryConflict
#eval IO.println ""

#eval IO.println "=== Social Assumptions ==="
#print SocialAssumptions.outcomeWithExplicitMechanism
#eval IO.println ""

def main : IO Unit := do
  IO.println "Lean logic practice modules compiled successfully."
