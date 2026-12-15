STATUS: PARTIAL_OR_BLOCKED

# Proof complete, separate review pending

The sole remaining gate is an independent referee review under Phase 2(b).
No mathematical step is known to be missing. The [complete proof](PROOF.md)
and [typeset proof](paper/main.pdf) concern the conjecture recorded in
[TARGET.md](TARGET.md). The [existing adversarial checks](REVIEW.md)
were prepared by the same assistant that produced the argument. This
session permits sub-agents only on explicit delegation. Permission to
obtain a separate AI review was requested. No separate reviewer was used.

The key test for the referee is whether the common-limit quantifier follows
from §3.2 and §5.1 of the ICML paper. The proof treats the supplied initial
strategy as the first observed profile and starts with no prior regrets.
The same construction covers both current and average play. The independent
review should also verify that the mixed saddle characterization uses the
right payoff signs and that an off-support tie at an endpoint never causes
the uniform fallback.

## Reproduction

Run from the repository root. The Python replay needs only the standard
library. The separate SMT driver used Z3 5.5.0 on the executable path and
cvc5 1.4.2 as a Python package with model and proof checking enabled.

```bash
set -o pipefail
python3 verification/verify.py | diff -u verification/verify.log -
python3 verification/referee.py
```

Both Lean and Mathlib use v4.33.1. With Elan on a fresh checkout the
first command obtains the required Mathlib cache. The audit script
wraps the build with the shared lock and verifies all seven axiom lists.

```bash
lean/locked.sh lake exe cache get $(awk '/^import / {print $2}' lean/RegretSelection.lean)
lean/audit.sh
```

The Lean file [RegretSelection.lean](lean/RegretSelection.lean) proves the
saddle characterization using arbitrary real deviations, the signed history
sum, the recurrence and the exact average. The theorem `all_equilibria`
establishes selection of every point of the segment, and `counterexample`
excludes a common limit for both sequences. [Build log](lean/build.log)

The [proof source](paper/main.tex) builds with two passes of pdfLaTeX.
Release metadata is deferred pending review. No remote repository or
publication was created.
