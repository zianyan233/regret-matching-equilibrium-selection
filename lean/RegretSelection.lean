import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Dependence of regret matching on the initial strategy

This file treats real mixed strategies in a fixed 3 by 3 zero-sum game.
The row payoff matrix has rows (0,4,-1), (0,-1,4), (-3,3,3).
Indices in Lean start at zero. The initial profile is play 0, and
the state indexed by n includes plays 0 through n.
-/

noncomputable section
namespace RegretSelection
open Filter Finset Topology

abbrev V := Fin 3 → ℝ
abbrev Profile := V × V

def Simplex (x : V) : Prop :=
  (∀ i, 0 ≤ x i) ∧ x 0 + x 1 + x 2 = 1

def Full (s : Profile) : Prop :=
  Simplex s.1 ∧ Simplex s.2 ∧ (∀ i, 0 < s.1 i) ∧ (∀ i, 0 < s.2 i)

/-- Expected row payoffs for pure row deviations. -/
def rows (y : V) : V :=
  ![4*y 1 - y 2, 4*y 2 - y 1, -3*y 0 + 3*y 1 + 3*y 2]

/-- Expected row payoffs for pure column deviations. -/
def cols (x : V) : V :=
  ![-3*x 2, 4*x 0 - x 1 + 3*x 2, 4*x 1 - x 0 + 3*x 2]

def dot (x y : V) : ℝ := x 0*y 0 + x 1*y 1 + x 2*y 2
def payoff (x y : V) := dot x (rows y)

theorem column_identity (x y : V) : payoff x y = dot y (cols x) := by
  simp [payoff, dot, rows, cols]
  ring

/-- The saddle inequalities quantify over all real mixed deviations. -/
def Nash (s : Profile) : Prop :=
  Simplex s.1 ∧ Simplex s.2 ∧
  (∀ x, Simplex x → payoff x s.2 ≤ payoff s.1 s.2) ∧
  (∀ y, Simplex y → payoff s.1 s.2 ≤ payoff s.1 y)

def RangeP (p : ℝ) : Prop := 1/5 ≤ p ∧ p ≤ 4/5

def target (p : ℝ) : Profile := (![p, 1-p, 0], ![1, 0, 0])

def start (p : ℝ) : Profile :=
  (![1/3, 1/3, 1/3], ![2/3, (3*p+1)/15, (4-3*p)/15])

theorem start_full {p : ℝ} (hp : RangeP p) : Full (start p) := by
  obtain ⟨hl, hu⟩ := hp
  unfold Full Simplex start
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_⟩
  all_goals first | (intro i; fin_cases i <;> norm_num <;> linarith) | (simp; ring)

theorem target_nash {p : ℝ} (hp : RangeP p) : Nash (target p) := by
  obtain ⟨hl, hu⟩ := hp
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_⟩
  · intro i
    fin_cases i <;> norm_num [target] <;> linarith
  · simp [target]
  · intro i
    fin_cases i <;> norm_num [target]
  · simp [target]
  · intro x hx
    simp [payoff, dot, rows, target]
    linarith [hx.1 2]
  · intro y hy
    rw [column_identity _ y]
    simp [payoff, dot, cols, rows, target]
    nlinarith [mul_nonneg (hy.1 1) (show 0 ≤ 5*p-1 by linarith),
      mul_nonneg (hy.1 2) (show 0 ≤ 4-5*p by linarith)]

theorem nash_iff (s : Profile) : Nash s ↔ ∃ p, RangeP p ∧ s = target p := by
  constructor
  · rintro ⟨hx, hy, hr, hc⟩
    have lo := hr ![1/2, 1/2, 0] (by
      constructor
      · intro i; fin_cases i <;> norm_num
      · simp; norm_num)
    have hi := hc ![1,0,0] (by
      constructor
      · intro i; fin_cases i <;> norm_num
      · simp)
    have left := hc ![0,1,0] (by
      constructor
      · intro i; fin_cases i <;> norm_num
      · simp)
    have right := hc ![0,0,1] (by
      constructor
      · intro i; fin_cases i <;> norm_num
      · simp)
    simp [payoff, dot, rows] at lo hi left right
    have hx2 : s.1 2 = 0 := by linarith [hx.1 2, hy.1 1, hy.1 2]
    have hy1 : s.2 1 = 0 := by linarith [hy.1 1, hy.1 2]
    have hy2 : s.2 2 = 0 := by linarith [hy.1 2]
    refine ⟨s.1 0, ⟨?_, ?_⟩, ?_⟩
    · linarith [hx.2]
    · linarith [hx.2]
    · ext i <;> fin_cases i <;> simp [target] <;> linarith [hx.2, hy.2]
  · rintro ⟨p, hp, rfl⟩
    exact target_nash hp

/-- Signed external regrets. The column player maximizes the negative payoff. -/
def gain (s : Profile) : Profile :=
  (fun i => rows s.2 i - payoff s.1 s.2, fun j => payoff s.1 s.2 - cols s.1 j)

def mass (r : V) : ℝ := max (r 0) 0 + max (r 1) 0 + max (r 2) 0

def matchRegret (r : V) : V :=
  if mass r = 0 then fun _ => 1/3 else fun i => max (r i) 0 / mass r

/-- Apply (5) to the signed average regrets after n+1 rounds. -/
def update (n : ℕ) (r : Profile) : Profile :=
  (matchRegret (fun i => r.1 i / ((n : ℝ)+1)),
   matchRegret (fun i => r.2 i / ((n : ℝ)+1)))

def cumulative (s : Profile) : ℕ → Profile
  | 0 => gain s
  | n+1 => cumulative s n + gain (update n (cumulative s n))

def play (s : Profile) : ℕ → Profile
  | 0 => s
  | n+1 => update n (cumulative s n)

theorem cumulative_eq_sum (s : Profile) (n : ℕ) :
    cumulative s n = ∑ k ∈ range (n+1), gain (play s k) := by
  induction n with
  | zero => simp [cumulative, play]
  | succ n ih => rw [sum_range_succ, ← ih, cumulative, play]

def average (s : Profile) (n : ℕ) : Profile :=
  (1 / ((n : ℝ)+1)) • ∑ k ∈ range (n+1), play s k

def scores (p : ℝ) (n : ℕ) : Profile :=
  (![p, 1-p, -1-3*(n:ℝ)], ![1, -2-(n:ℝ)*(5*p-1), -2-(n:ℝ)*(4-5*p)])

theorem first_gain (p : ℝ) : gain (start p) = scores p 0 := by
  ext i <;> fin_cases i <;> simp [gain, payoff, dot, rows, cols, start, scores] <;> ring

theorem step_scores (p : ℝ) (n : ℕ) :
    scores p n + gain (target p) = scores p (n+1) := by
  ext i <;> fin_cases i <;>
    simp only [Prod.fst_add, Prod.snd_add, Pi.add_apply] <;>
    simp [scores, gain, target, payoff, dot, rows, cols] <;> ring

/-- If the positive parts are already a probability vector, averaging
the regrets and applying regret matching returns that vector. -/
theorem match_ray (r x : V) {d : ℝ} (hd : 0 < d)
    (hx : Simplex x) (h : ∀ i, max (r i) 0 = x i) :
    matchRegret (fun i => r i / d) = x := by
  have hs (i : Fin 3) : max (r i / d) 0 = x i / d := by
    simpa only [zero_div, h] using max_div_div_right hd.le (r i) 0
  have hm : mass (fun i => r i / d) = 1 / d := by
    simp only [mass, hs, ← add_div, hx.2]
  unfold matchRegret
  rw [hm, if_neg (ne_of_gt (one_div_pos.mpr hd))]
  funext i
  rw [hs]
  field_simp

theorem select {p : ℝ} (hp : RangeP p) (n : ℕ) :
    update n (scores p n) = target p := by
  have hn := target_nash hp
  obtain ⟨hl, hu⟩ := hp
  have h1 : 0 ≤ p := by linarith
  have h2 : 0 ≤ 1-p := by linarith
  have h3 : -1-3*(n:ℝ) ≤ 0 := by linarith [Nat.cast_nonneg (α := ℝ) n]
  have h4 : -2-(n:ℝ)*(5*p-1) ≤ 0 := by
    linarith [mul_nonneg (Nat.cast_nonneg (α := ℝ) n) (show 0 ≤ 5*p-1 by linarith)]
  have h5 : -2-(n:ℝ)*(4-5*p) ≤ 0 := by
    linarith [mul_nonneg (Nat.cast_nonneg (α := ℝ) n) (show 0 ≤ 4-5*p by linarith)]
  refine Prod.ext (match_ray (scores p n).1 (target p).1 (by positivity) hn.1 ?_)
    (match_ray (scores p n).2 (target p).2 (by positivity) hn.2.1 ?_)
  · intro i
    fin_cases i <;> simp [scores, target, max_eq_left h1, max_eq_left h2, max_eq_right h3]
  · intro i
    fin_cases i <;> simp [scores, target, max_eq_right h4, max_eq_right h5]

theorem invariant {p : ℝ} (hp : RangeP p) (n : ℕ) :
    cumulative (start p) n = scores p n := by
  induction n with
  | zero => exact first_gain p
  | succ n ih => rw [cumulative, ih, select hp, step_scores]

theorem stationary {p : ℝ} (hp : RangeP p) (n : ℕ) :
    play (start p) (n+1) = target p := by
  rw [play, invariant hp, select hp]

theorem play_sum {p : ℝ} (hp : RangeP p) (n : ℕ) :
    ∑ k ∈ range (n+1), play (start p) k = start p + (n : ℝ) • target p := by
  induction n with
  | zero => simp [play]
  | succ n ih =>
    rw [sum_range_succ, ih, stationary hp, Nat.cast_succ, add_smul, one_smul, add_assoc]

theorem average_formula {p : ℝ} (hp : RangeP p) (n : ℕ) :
    average (start p) n =
      target p + (1 / ((n : ℝ)+1)) • (start p - target p) := by
  rw [average, play_sum hp]
  have hd : (n : ℝ)+1 ≠ 0 := by positivity
  apply Prod.ext <;> funext i <;> simp <;> field_simp <;> ring

theorem average_limit {p : ℝ} (hp : RangeP p) :
    Tendsto (average (start p)) atTop (𝓝 (target p)) := by
  have h := (tendsto_const_nhds (x := target p)).add
    ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).smul_const (start p - target p))
  rw [zero_smul, add_zero] at h
  exact h.congr (fun n => (average_formula hp n).symm)

theorem play_limit {p : ℝ} (hp : RangeP p) :
    Tendsto (play (start p)) atTop (𝓝 (target p)) := by
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_ge_atTop 1] with n hn
  cases n with
  | zero => exact (Nat.not_succ_le_zero 0 hn).elim
  | succ n => exact (stationary hp n).symm

/-- Every equilibrium is attainable by changing only the opponent's
initial mixture, with full support for both players. -/
theorem all_equilibria (e : Profile) (he : Nash e) :
    ∃ s, Full s ∧ s.1 = ![1/3, 1/3, 1/3] ∧ (∀ n, play s (n+1) = e) ∧
      Tendsto (average s) atTop (𝓝 e) := by
  obtain ⟨p, hp, rfl⟩ := (nash_iff e).mp he
  exact ⟨start p, start_full hp, rfl, stationary hp, average_limit hp⟩

theorem no_common_limit (f : Profile → ℕ → Profile)
    (hf : ∀ p, RangeP p → Tendsto (f (start p)) atTop (𝓝 (target p))) :
    ¬ ∃ e, ∀ s, Full s → Tendsto (f s) atTop (𝓝 e) := by
  rintro ⟨e, h⟩
  have eq (p : ℝ) (hp : RangeP p) : target p = e :=
    tendsto_nhds_unique (hf p hp) (h (start p) (start_full hp))
  have he := (eq (1/3) (by norm_num [RangeP])).trans (eq (2/3) (by norm_num [RangeP])).symm
  have := congrArg (fun s : Profile => s.1 0) he
  norm_num [target] at this

theorem counterexample :
    (¬ ∃ e, ∀ s, Full s → Tendsto (average s) atTop (𝓝 e)) ∧
    (¬ ∃ e, ∀ s, Full s → Tendsto (play s) atTop (𝓝 e)) :=
  ⟨no_common_limit average (fun _ hp => average_limit hp),
   no_common_limit play (fun _ hp => play_limit hp)⟩

#print axioms column_identity
#print axioms nash_iff
#print axioms cumulative_eq_sum
#print axioms invariant
#print axioms average_formula
#print axioms all_equilibria
#print axioms counterexample
end RegretSelection
