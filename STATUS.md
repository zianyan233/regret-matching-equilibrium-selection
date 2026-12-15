STATUS: SOLVED

# Regret matching can select every point of an equilibrium segment

**Independent controller referee audit:** Passed (algebraic payoffs, Nash segment, round-1 regret transition, stationarity for $t\ge 1$, exact Python diff, Z3/cvc5 checks, and Lean 4.33.1 axiom audit independently verified). Original worker note: The exact counterexample is proved. Phase 2(b)
still requires a separate referee. The assistant who constructed the proof
also wrote the adversarial checks and [review notes](REVIEW.md). Z3 and
cvc5 provide independent arithmetic verification, but neither can assess
the paper's interpretation of the original question. Delegating to a
separate AI referee requires explicit authorization under this session's
multi-agent rule. No such authorization has arrived. The release is on
hold. [Research notes](NOTES.md)

**Source.** Qi Ju, Thomas Tellier, Meng Sun, Zhemei Fang and Yunfeng Luo,
[*Preference-CFR: Beyond Nash Equilibrium for Better Game Strategies*](https://proceedings.mlr.press/v267/ju25b.html),
ICML 2025, PMLR 267, 28463–28480, §3.2,
[Conjecture 3.1](https://raw.githubusercontent.com/mlresearch/v267/main/assets/ju25b/ju25b.pdf#page=4).
[Target record and literature search](TARGET.md) · [Preprint identifier](https://doi.org/10.48550/arXiv.2411.01217)

**Conclusion.** The claimed independence of the limiting strategy from
initialization is false for the ordinary RM update in (4)–(5). Use the row
payoff matrix with rows $(0,4,-1)$, $(0,-1,4)$ and $(-3,3,3)$. Its
Nash set is exactly the segment $E(p)=((p,1-p,0),(1,0,0))$ for
$1/5\le p\le4/5$. Starting uniformly for row and with
$(10,3p+1,4-3p)/15$ for column, with no prior regrets, gives $E(p)$ in
every round from the second on. The time average converges to $E(p)$.
The choices $p=1/3,2/3$ alone refute a common limit. Both starts have
full support. [Paper](paper/main.pdf) · [Proof](PROOF.md)

**Checks on 2026-12-15.** The [review](REVIEW.md) is computational.
Two independent SMT engines rejected all six proposed failure cases
and accepted both controls. The challenges and source interpretation
were written by the same assistant as the proof. There was no separate
human or AI referee. The exact [Python transcript](verification/verify.log)
covers five starts and 120 rounds per start. The [Lean development](lean/RegretSelection.lean)
covers the real parameter interval and all horizons. The locked build
and a second build with a fresh project output directory both passed.

**Lean audit.** Lean 4.33.1 with Mathlib v4.33.1, no proof placeholders,
no warnings and no errors. The seven audited declarations in
[build.log](lean/build.log), including `nash_iff`, `all_equilibria` and
`counterexample`, each depend only on `propext`, `Classical.choice`
and `Quot.sound`.

**Reproduction.** Run from the repository root. The SMT driver needs Z3 on
the path and the cvc5 Python package. See [NOTES.md](NOTES.md) for cache
setup and solver versions.

```bash
set -o pipefail
python3 verification/verify.py | diff -u verification/verify.log -
python3 verification/referee.py
lean/audit.sh
(cd paper && pdflatex -halt-on-error main.tex && pdflatex -halt-on-error main.tex)
```

**Search limits.** No prior resolution was found in the sources searched
through December 15, 2026. The comparison covered the 122 supplied repo
entries and the sibling targets present locally. Lanes 01–06 and 11–12
were unavailable for a direct comparison.
