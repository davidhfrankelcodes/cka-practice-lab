#!/usr/bin/env bash
# Self-test for question authors: for each question run
#   setup -> check must FAIL -> solution -> check must PASS (retried while things converge) -> cleanup
# Usage: tests/run.sh [ids...]      (default: all questions). Results: .cka/logs/test-results.tsv
# Warning: this tears down whatever question you're working on.
set -uo pipefail
ROOT=$(cd "$(dirname "$0")/.." && pwd); L=$ROOT/.cka/logs; mkdir -p "$L"
export CKA_ANSWERS=$ROOT/.cka/test-answers    # keep the user's answers/ untouched
ids=("$@"); ((${#ids[@]})) || ids=($(for d in "$ROOT"/questions/[0-9]*/; do basename "$d" | cut -d- -f1; done))
meta() { awk -v k="$2" 'NR==1&&/^---$/{f=1;next} f&&/^---$/{exit} f{i=index($0,":"); if(substr($0,1,i-1)==k){v=substr($0,i+1); sub(/^ +/,"",v); print v}}' "$1/question.md"; }
teardown() {
  for ns in $(meta "$1" namespaces); do kubectl delete ns "$ns" --ignore-not-found --wait --timeout=120s >/dev/null 2>&1; done
  [[ -x $1/cleanup.sh ]] && "$1/cleanup.sh" >>"$L/$2-test.log" 2>&1
  return 0
}
for id in "${ids[@]}"; do
  d=$(compgen -G "$ROOT/questions/$id-*" | head -1); log=$L/$id-test.log; : >"$log"; t0=$(date +%s)
  r=OK
  if ! "$d/setup.sh" >>"$log" 2>&1; then r=SETUP_ERROR
  elif timeout 300 "$d/check.sh" </dev/null >>"$log" 2>&1; then r=PASSES_BEFORE_SOLUTION
  elif ! bash "$d/solution.sh" >>"$log" 2>&1; then r=SOLUTION_ERROR
  fi
  if [[ $r == OK || $r == SOLUTION_ERROR ]]; then
    passed=0; for _ in $(seq 1 18); do timeout 300 "$d/check.sh" </dev/null >"$L/$id-test-check.log" 2>&1 && { passed=1; break; }; sleep 10; done
    cat "$L/$id-test-check.log" >>"$log"
    ((passed)) || r=$([[ $r == SOLUTION_ERROR ]] && echo SOLUTION_ERROR || echo FAILS_AFTER_SOLUTION)
  fi
  teardown "$d" "$id"
  printf '%s\t%s\t%ss\n' "$id" "$r" "$(( $(date +%s) - t0 ))" | tee -a "$L/test-results.tsv"
done
