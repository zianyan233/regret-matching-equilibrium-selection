#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
./locked.sh 2>&1 | tee build.log
if grep -En 'sorry|admit|^axiom |native_decide' RegretSelection.lean build.log; then
  exit 1
fi
for thm in column_identity nash_iff cumulative_eq_sum invariant average_formula all_equilibria counterexample; do
  grep -Fq "'RegretSelection.$thm' depends on axioms: [propext, Classical.choice, Quot.sound]" build.log
done
