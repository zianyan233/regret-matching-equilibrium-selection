# Verification scope

The witness refutes an initialization-independent limit of ordinary regret matching, not convergence from each initialization. Lean 4.33.1 formalizes the actual simplex, signed cumulative regrets, trajectory and limits. The proof shows that both instantaneous and average play tend to the selected limit. It does not concern Preference-CFR or the empirical setting.

From repository root:

`python3 -I -B verification/verify.py`

`(cd lean && lake exe cache get)`

`bash lean/verify.sh`

Optional SMT checks: install the `z3` executable and the `cvc5` Python package, then run `python3 verification/referee.py`.

`(cd paper && pdflatex -halt-on-error main.tex && pdflatex -halt-on-error main.tex)`
