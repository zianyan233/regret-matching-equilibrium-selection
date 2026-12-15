# One game in which the initial profile selects every equilibrium

**Claim.** Conjecture 3.1 of Ju et al. is false. With zero prior regrets and
a fixed, uniform first strategy for the row player, varying the column
player's first strategy through fully mixed strategies can select every point
of a nontrivial equilibrium segment. Both players follow ordinary simultaneous
regret matching. The current strategies become constant after one update, and
the average strategies converge to that same pair.

## Rules and geometry

Let the row player maximize and the column player minimize the row payoff

$$
 A=\begin{pmatrix}0&4&-1\\0&-1&4\\-3&3&3\end{pmatrix}.
$$

For a played profile $s=(x,y)$ let $u=x^\top Ay$. The two instantaneous
external regret vectors are $Ay-u\mathbf 1$ and $u\mathbf 1-A^\top x$.
In equations (4)–(5) of [the source](https://raw.githubusercontent.com/mlresearch/v267/main/assets/ju25b/ju25b.pdf#page=3),
one sums the signed increments through round $T$, divides by $T$, then
normalizes the positive parts separately for each player. The fallback is
uniform when all entries are nonpositive. Scaling by $1/T>0$ leaves this
rule unchanged. The initial strategy of the conjecture is the first played
profile. There is no earlier play or artificial regret.

The row mixture $(1/2,1/2,0)$ earns $3(y_2+y_3)/2$ against $y$, and
column 1 holds any $x$ to $-3x_3$. At equilibrium these bound $u$ below
and above respectively. Thus $y=(1,0,0)$, $x_3=0$ and $u=0$. Write
$x=(p,1-p,0)$. Columns 2 and 3 pay the row player $5p-1$ and $4-5p$,
so the minimizer cannot improve precisely for $1/5\le p\le4/5$.
The row player cannot improve against column 1. By linearity this checks
all mixed deviations and the entire equilibrium set is the closed segment

$$
 E(p)=\big((p,1-p,0),(1,0,0)\big),\qquad p\in[1/5,4/5].
$$

It is a convex polyhedron, directly given by linear equalities and inequalities.
There is no pure saddle. Each row is uniquely best against some column
mixture (use columns 2 and 3 and their equal mixture, respectively). Each
column is uniquely best for the minimizer against some row mixture (use
the equal mixture of rows 1 and 2, row 2, and row 1, respectively).

## Selection by the first update

The construction makes the first two row regrets positive and proportional to
the desired mixture. At the uniform row strategy the column payoffs to row
are $(-1,2,2)$. Putting probability $2/3$ on column 1 makes the realized
expected payoff zero, while leaving a free split of the remaining $1/3$.
Setting $4y_2-y_3=p$ now gives the first play

$$
 S(p)=\left((1/3,1/3,1/3),\left(2/3,(3p+1)/15,(4-3p)/15\right)\right).
$$

All six probabilities are positive on the closed parameter interval. At this
profile the two regret vectors are $(p,1-p,-1)$ and $(1,-2,-2)$.
Normalizing their positive parts gives $E(p)$. There the increments are
$(0,0,-3)$ and $(0,1-5p,5p-4)$. Consequently the cumulative vectors
after $T\ge1$ rounds are

$$
 (p,1-p,-1-3(T-1)),\quad
 (1,-2-(T-1)(5p-1),-2-(T-1)(4-5p)).
$$

Indeed the formula holds at $T=1$. Its positive parts always have mass one
and prescribe $E(p)$ again, so adding the displayed increments proves the
next step. At either endpoint one off-support increment vanishes but its
cumulative coordinate stays at $-2$. The uniform fallback never occurs.

Thus $s_t=E(p)$ for every $t\ge2$ and

$$
 \bar s_T=E(p)+\frac{S(p)-E(p)}{T}\longrightarrow E(p).
$$

For example $p=1/3$ and $p=2/3$ yield distinct limits from initial column
vectors $(10,2,3)/15$ and $(10,3,2)/15$. This contradicts the independence
asserted immediately after the conjecture and in §5.1 of the paper. The
profiles are stationary along their respective histories. The full signed
regret states need not be stationary. Restarting with erased history would
be a different experiment. No assertion about convergence for every game
from each individually fixed start, or about the modified Preference-CFR
update, is needed.
