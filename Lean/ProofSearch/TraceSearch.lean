import SearchTuning

/-!
# Aesop Search Trace / Date : 2026.12.11

Run this file through `./run_lake.sh --trace` or `--stats` to inspect Aesop
search on a fresh goal.
-/

namespace TraceSearch

-- Aesop searches for the registered safe constructor that proves this goal.
theorem traced_safe_constructor : SearchTuning.HasProperty 0 := by
  aesop

end TraceSearch

#eval IO.println ""

def main : IO Unit :=
  IO.println "Aesop trace example completed."
