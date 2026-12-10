import Syllogisms
import DetectiveDeduction
import EthicsConsistency
import SocialAssumptions

/-!
# Applied Logic Main / 2026.12.09

Import each scenario and print one representative proof term under a
descriptive heading.
-/

-- Print a single title before the scenario summaries.
#eval IO.println "================================"
#eval IO.println "Applied Logic: Proof Summaries"
#eval IO.println "================================"
#eval IO.println ""

-- Keep the printed proof terms grouped by scenario.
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
