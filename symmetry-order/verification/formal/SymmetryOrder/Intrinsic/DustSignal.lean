import SymmetryOrder.Intrinsic.GainMass
import SymmetryOrder.Intrinsic.DustEvery

noncomputable section

open Set Real Filter Topology

namespace SymmetryOrder.Intrinsic.Spherical.Dust

open Prediction Rate Directional

/-!
# Changing symmetry and order in a fixed mass survey

Only the reference, the angular scale and one symmetry report
enter the receiver. The exterior proper volume element can vary.
Here the symmetry report increases and order decreases strictly.
-/

def load (t x : ℝ) := (9/5)*(U t x)^4

theorem unbounded (t : ℝ) (h : 0 < t) : Tendsto (R t) atTop atTop := by
  refine tendsto_atTop.2 ?_
  intro b
  obtain ⟨c,hc⟩ := exists_gt (max 1 (15*b/8))
  obtain ⟨a,z⟩ := max_lt_iff.mp hc
  filter_upwards [eventually_gt_atTop (max 1 (c^3))] with x hx
  obtain ⟨u,v⟩ := max_lt_iff.mp hx
  have e : c < root t x := by
    by_contra! l
    have w := pow_le_pow_left₀ (positive h x).1.le l 3
    rw [cube h x] at w
    nlinarith
  change b ≤ shape x * (root t x)^2
  rw [shape,if_neg u.not_ge]
  nlinarith [sq_nonneg (root t x-1)]

variable {V : Type*} [AddCommGroup V] [Module ℝ V] (P : Experiment V)
    {i t s x : ℝ} (a : 0 < i) (w : ∀ H c, gain P H c = i)

def symmetry (t x : ℝ) := Radio.send P (jet t x 0)
def order (t x : ℝ) := ord P (jet t x 0).speeds (counter (jet t x 0).spatial 0)

include w in
theorem signals (h : 0 < t) (p : 1 < x) :
    symmetry P t x = i/(1+load t x) ∧ order P t x = i - i/(1+load t x) := by
  obtain ⟨l,v⟩ := Tidal.spread_eq (vacuum h (one_pos.trans p) p)
  have e := (Intrinsic.predictions P (jet t x 0).spatial (jet t x 0).speeds 0).1
  have z : P.I = i := (Intrinsic.sum P 0 0).symm.trans (w 0 0)
  rw [l,v,z,(flat t x 0).2.1,add_zero,zero_pow (by decide : 2 ≠ 0),zero_add,← pow_mul] at e
  have b : symmetry P t x + order P t x = i := w _ _
  have y : symmetry P t x = i/(1+load t x) := e
  rw [y] at b
  exact ⟨y,by linarith⟩

include a w in
theorem trade (Q : Experiment V) (v : ∀ H c, gain Q H c = i)
    (h : 0 < s) (b : s < t) (p : 1 < x) :
    symmetry P s x < symmetry Q t x ∧ order Q t x < order P s x := by
  have r := h.trans b
  have l : U t x < U s x := by
    rw [U,U]
    exact div_lt_div_of_pos_left (by norm_num) (by positivity) (by linarith)
  have e : load t x < load s x :=
    mul_lt_mul_of_pos_left (pow_lt_pow_left₀ l (positive r x).2.le (by decide)) (by norm_num)
  have n : 0 < 1 + load t x := by unfold load; positivity
  have q := div_lt_div_of_pos_left a n (by linarith : 1+load t x < 1+load s x)
  rw [(signals P w h p).1,(signals Q v r p).1,
    (signals Q v r p).2,(signals P w h p).2]
  exact ⟨q,by linarith⟩

include a w in
theorem recovered {G : ℝ} (g : 0 < G) (h : 0 < t) (p : 1 < x) :
    Radio.meter G (R t x) i (symmetry P t x) = 2*(8/15)^3/(9*G) :=
  (Radio.source_mass P a w g (system.slice t) (active h).1 (outer h) p).trans (net h g).1

end SymmetryOrder.Intrinsic.Spherical.Dust
