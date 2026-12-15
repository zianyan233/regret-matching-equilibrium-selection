# Regret Matching Can Select Every Point of an Equilibrium Segment

This repository disproves **Conjecture 3.1** of Qi Ju, Thomas Tellier, Meng Sun, Zhemei Fang, and Yunfeng Luo, [*Preference-CFR: Beyond Nash Equilibrium for Better Game Strategies*](https://proceedings.mlr.press/v267/ju25b.html) (**ICML 2025**, PMLR 267:28463–28480, §3.2; [arXiv:2411.01217](https://arxiv.org/abs/2411.01217)).

## Main Result

For the $3\times 3$ zero-sum payoff matrix with rows $(0,4,-1)$, $(0,-1,4)$, and $(-3,3,3)$, the Nash equilibrium set is the convex segment $E(p) = ((p, 1-p, 0), (1, 0, 0))$ for $p \in [1/5, 4/5]$. Starting ordinary normal-form Regret Matching (equations (4)–(5)) from the full-support initial profile $((1/3,1/3,1/3),\; (10,3p+1,4-3p)/15)$ yields $E(p)$ in every round $t \ge 1$, so the average strategy converges to $E(p)$ — contradicting initialization-independence.

## Artifacts

- [Preprint (PDF)](paper/main.pdf) · [LaTeX source](paper/main.tex)
- [Source question](TARGET.md) · [Proof](PROOF.md) · [Referee & SMT checks](REVIEW.md)
- [Exact Python verification](verification/verify.py) ([log](verification/verify.log))
- [Lean 4.33.1 + Mathlib formalization](lean/RegretSelection.lean) ([build & axiom audit](lean/build.log))

## Reproduce

```bash
set -o pipefail
python3 verification/verify.py | diff -u verification/verify.log -
python3 verification/referee.py
lean/audit.sh
(cd paper && pdflatex -halt-on-error main.tex && pdflatex -halt-on-error main.tex)
```

All seven audited Lean declarations (`column_identity`, `nash_iff`, `cumulative_eq_sum`, `invariant`, `average_formula`, `all_equilibria`, `counterexample`) compile with zero errors, zero `sorry`, and depend only on `propext`, `Classical.choice`, and `Quot.sound`.

Author: Yuanhongde Wang (`zianyan233`). License: MIT.
