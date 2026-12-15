# Adversarial checks for the referee

**Independent referee report pending.** The checks below are supplied to support it.

**Result on 15 December 2026.** No unresolved mathematical gap found.
This is a computational review. I wrote the report and the challenges.
Z3 5.5.0 and cvc5 1.4.2 independently decided the challenges, with cvc5's
proof and model checking enabled. No separate human or AI referee is
credited. The source interpretation below is my assessment.

The [standalone SMT-LIB file](verification/referee.smt2) imports nothing
from the Lean proof or Python replay. It tests a different invariant that
does not prescribe the magnitudes of unused regrets. The two solvers
[agree on every query](verification/referee.log). The check can be replayed
with [referee.py](verification/referee.py).

## Scope and possible objections

1. **A limit for each start could depend on that start.** In isolation the
   quantifier in Conjecture 3.1 could be read this way. The paragraph
   immediately following it discusses steering the limit by initialization
   alone. [Section 5.1, PDF p. 6](https://raw.githubusercontent.com/mlresearch/v267/main/assets/ju25b/ju25b.pdf#page=6)
   explicitly invokes that conjecture to assert invariance of the final
   point under changes in the initial state. A single common strategy
   profile is the claim at issue. This example has pointwise convergence
   for all the starts used. It disproves independence even if “iteration”
   refers to the average.
2. **An arbitrary starting strategy might be a disguised prior regret.**
   Both runs start with empty cumulative histories. The sum in equation
   (4) begins at 1 and the conjecture names the given strategy with index
   0. Numbering the first played profile 1 aligns these conventions.
   Equation (5) governs every subsequent play. Forcing the very first play
   to be uniform for both players regardless of the input would discard
   the initial strategy varied in §5.1. No preference multipliers,
   truncation of the signed history, or asynchronous updates are used.
3. **Payoff ties and state variables matter.** The result concerns the
   profile. On these paths its successive values agree from round 2.
   The signed scores change. Reapplying the update with an erased history
   would change the dynamics. Average positive regret goes to zero but
   is positive at every finite time. Taking a limit inside the normalization
   would be invalid. No such step occurs in the proof.
4. **Source and priority.** The proceedings version, arXiv copy and the four
   archived reviews of the ICML paper were checked as documented in
   [TARGET.md](TARGET.md). The cited reviews concern the source paper only.
   The bounded literature search cannot certify priority over unpublished
   results.

## Independent mathematical tests

For the first query, write $r_i$ and $c_j$ for the row payoffs at pure
row and column deviations from an arbitrary legal profile. Then
$\min_j c_j\le u\le\max_i r_i$. The nine inequalities $r_i\le c_j$
are equivalent to a saddle by the sandwich and linearity. This lets the
solvers test the complete set of equilibria without assuming a value or
a best-response support.

For the trajectory, keep the signed scores in the larger region
$$
 (p,1-p,k),\quad (1,m,n),\qquad k,m,n<0.
$$
This permits arbitrary negative values, including ones which no play could
actually reach. A failed preservation test in that larger region would
require further analysis. The tests quantify over real coordinates and
$1/5\le p\le4/5$. Query 04 allows any positive common scale. The
normalization relation includes the uniform fallback and multiplies
through by the positive mass in the other branch. An exclusive-or test
detects failure to accept the claimed output as well as acceptance of
an extra output.

| Query | Attempt to invalidate the proof | Z3 | cvc5 |
|---|---|---|---|
| 01 | A legal profile belongs to exactly one of the saddle set and the proposed segment | unsat | unsat |
| 02 | A proposed initial profile is illegal, lacks full support or is already Nash | unsat | unsat |
| 03 | First-round signed increments from zero miss the larger region | unsat | unsat |
| 04 | At some positive scale the RM graph differs from the prescribed play in this region | unsat | unsat |
| 05 | That play is illegal, exploitable or its increments take the state outside the region | unsat | unsat |
| 06 | An average coordinate violates the $\varepsilon$ estimate after $T>|f-g|/\varepsilon$ for first value $f$ and tail $g$ | unsat | unsat |
| 07 | Feasibility control for the lower endpoint start | sat | sat |
| 08 | Feasibility control for a signed state selecting the upper endpoint | sat | sat |

The seed equations give a real solution for each $p$ by division by
positive constants. The prescribed output is likewise explicit. Thus
03–05 imply induction over all finite histories starting from those seeds.
For 06 the equation $T\bar v=f+(T-1)g$ follows by counting terms.
For arbitrary $\varepsilon>0$ the Archimedean property gives an integer
past the threshold. There are just six coordinates. The same proof works
at the endpoints because all strict signs concern cumulative scores.

Finally, swapping only the last two initial column probabilities,
$2/15$ and $3/15$, interchanges the first two positive row scores
$1/3$ and $2/3$. The limiting probability of row 1 changes by $1/3$.
All profiles are expressed in one fixed action labeling. Even the
distribution of play against a fixed column-2 deviation changes, since
the payoffs $5p-1$ differ. This discrepancy suffices regardless of the
shared equilibrium payoff.

## Formal coverage

The Lean development uses real mixed deviations, the actual average
regret denominator, and the time average of played profiles. Its
`cumulative_eq_sum` connects the recurrence to the history sum and
`counterexample` excludes both common limits. The logical bridge from
an explicit affine segment to a convex polyhedron and the source
interpretation are spelled out in the written proof. The finite Python
runs serve as arithmetic checks. The argument for unbounded horizons
uses induction.
