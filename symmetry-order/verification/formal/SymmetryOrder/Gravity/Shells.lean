import SymmetryOrder.Gravity.Steps

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-!
# Smooth profiles with well-separated transitions

x = r³ is the integration coordinate. The layers themselves are specified
in the area radius r, exactly as in §§17.1 and 20.3. A local finite sum
witnesses smoothness at each point; no termwise differentiation of a
merely pointwise convergent series is used.
-/

namespace Shell

structure Tower where
  R : ℕ → ℝ
  initial : 16 ≤ R 0
  gap : ∀ j, 16*R j ≤ R (j+1)
  layer : ℕ → ℝ → ℝ
  cd : ∀ j, ContDiff ℝ smooth (layer j)
  mono : ∀ j, Monotone (layer j)
  lo : ∀ j r, r ≤ R j → layer j r = 0
  hi : ∀ j r t, 8*R j ≤ r → 8*R j ≤ t → layer j r = layer j t
  range : ∀ j r, layer j r ∈ Icc (0:ℝ) 1

namespace Tower
variable (T : Tower)

def f (r : ℝ) := step 7 1 r + ∑' j, T.layer j r
def m (x : ℝ) := T.f (radius x)/16
def p (x : ℝ) := deriv T.f (radius x)/(48*radius x^2)

lemma grows (j : ℕ) : 16*((j:ℝ)+1)^2 ≤ T.R j := by
  induction j with
  | zero => simpa using T.initial
  | succ j h =>
    push_cast
    nlinarith [T.gap j,show 0 ≤ (j:ℝ) by positivity]

lemma first (j : ℕ) : 16 ≤ T.R j := by nlinarith [T.grows j,show 0 ≤ (j:ℝ) by positivity]
lemma pos (j : ℕ) : 0 < T.R j := by linarith [T.first j]
lemma strict : StrictMono T.R :=
  strictMono_nat_of_lt_succ (fun j => by linarith [T.pos j,T.gap j])
lemma later {i j : ℕ} (h : i < j) : 16*T.R i ≤ T.R j :=
  (T.gap i).trans (T.strict.monotone h)

theorem infty : Tendsto T.R atTop atTop := by
  refine tendsto_atTop_mono (fun n => ?_) (tendsto_natCast_atTop_atTop (R := ℝ))
  nlinarith [T.grows n,show 0 ≤ (n:ℝ) by positivity]

lemma finite_at {j : ℕ} {r : ℝ} (h : r ≤ T.R j) :
    T.f r = step 7 1 r + ∑ i ∈ Finset.range j, T.layer i r := by
  unfold f
  rw [tsum_eq_sum (s := Finset.range j)]
  exact fun i hi => T.lo i r (h.trans (T.strict.monotone (not_lt.mp (mt Finset.mem_range.mpr hi))))

lemma local_sum {j : ℕ} {r : ℝ} (h : r < T.R j) :
    T.f =ᶠ[𝓝 r] (fun t => step 7 1 t + ∑ i ∈ Finset.range j, T.layer i t) :=
  (gt_mem_nhds h).mono (fun _ ht => T.finite_at ht.le)

theorem regular : ContDiff ℝ smooth T.f := by
  apply contDiff_iff_contDiffAt.mpr
  intro r
  obtain ⟨j,hj⟩ := (T.infty.eventually (eventually_gt_atTop r)).exists
  exact ((step_cd 7 1).add
    (ContDiff.sum (s := Finset.range j) (fun i _ => T.cd i))).contDiffAt.congr_of_eventuallyEq
      (T.local_sum hj)

theorem increasing : Monotone T.f := by
  intro r s h
  obtain ⟨j,hj⟩ := (T.infty.eventually (eventually_ge_atTop s)).exists
  rw [T.finite_at (h.trans hj),T.finite_at hj]
  exact add_le_add (step_mono 7 one_pos h) (Finset.sum_le_sum fun i _ => T.mono i h)

theorem zero {r : ℝ} (h : r ≤ 7) : T.f r = 0 := by
  rw [T.finite_at (show r ≤ T.R 0 by linarith [T.initial]),step_from one_pos h]
  simp

theorem lower {r : ℝ} (h : 8 ≤ r) : 1 ≤ T.f r := by
  rw [f,step_to one_pos (show 7+1 ≤ r by linarith)]
  exact le_add_of_nonneg_right (tsum_nonneg fun i => (T.range i _).1)

lemma cutoff (r : ℝ) : r < T.R ⌊√r⌋₊ := by
  have h := Nat.lt_floor_add_one (√r)
  rcases le_total 0 r with hp|hp
  · nlinarith [T.grows ⌊√r⌋₊,Real.sq_sqrt hp,Real.sqrt_nonneg r]
  · exact hp.trans_lt (T.pos _)

theorem growth (r : ℝ) : T.f r ≤ 1+√r := by
  rw [T.finite_at (T.cutoff r).le]
  refine add_le_add (step_between _ _ _).2 ?_
  have h := Finset.sum_le_sum (s := Finset.range ⌊√r⌋₊)
    (fun i _ => (T.range i r).2)
  exact h.trans (by simpa using Nat.floor_le (Real.sqrt_nonneg r))

lemma deriv_sum {j : ℕ} {r : ℝ} (h : r < T.R j) :
    deriv T.f r = deriv (step 7 1) r + ∑ i ∈ Finset.range j, deriv (T.layer i) r := by
  have h1 := ((step_cd 7 1).differentiable smooth_one r).hasDerivAt
  have h2 := HasDerivAt.fun_sum (u := Finset.range j)
    (fun i _ => ((T.cd i).differentiable smooth_one r).hasDerivAt)
  exact ((h1.add h2).congr_of_eventuallyEq (T.local_sum h)).deriv

lemma off {i : ℕ} {r : ℝ} (h : r < T.R i ∨ 8*T.R i < r) :
    deriv (T.layer i) r = 0 := by
  rcases h with h|h
  · apply ((hasDerivAt_const r (0:ℝ)).congr_of_eventuallyEq _).deriv
    filter_upwards [gt_mem_nhds h] with t ht using T.lo i t ht.le
  · apply ((hasDerivAt_const r (T.layer i r)).congr_of_eventuallyEq _).deriv
    filter_upwards [lt_mem_nhds h] with t ht using T.hi i t r ht.le h.le

theorem on_layer {j : ℕ} {r : ℝ} (h : r ∈ Icc (T.R j) (8*T.R j)) :
    deriv T.f r = deriv (T.layer j) r := by
  have h1 : r < T.R (j+1) := by linarith [h.2,T.gap j,T.pos j]
  rw [T.deriv_sum h1,step_d0 one_pos (.inr (by linarith [h.1,T.first j])),
    Finset.sum_range_succ,Finset.sum_eq_zero,zero_add,zero_add]
  intro i hi
  exact T.off (.inr (by linarith [T.later (Finset.mem_range.mp hi),T.pos i,h.1]))

lemma no_layer {r : ℝ} (h : ∀ j, r ∉ Icc (T.R j) (8*T.R j)) :
    deriv T.f r = deriv (step 7 1) r := by
  rw [T.deriv_sum (T.cutoff r),Finset.sum_eq_zero,add_zero]
  intro i _
  apply T.off
  by_cases hi : r < T.R i
  · exact .inl hi
  · exact .inr (lt_of_not_ge (fun h2 => h i ⟨le_of_not_gt hi,h2⟩))

lemma slope_cases (r : ℝ) :
    deriv T.f r = deriv (step 7 1) r ∨
    ∃ i, r ∈ Icc (T.R i) (8*T.R i) ∧ deriv T.f r = deriv (T.layer i) r := by
  by_cases h : ∃ j, r ∈ Icc (T.R j) (8*T.R j)
  · obtain ⟨i,hi⟩ := h
    exact .inr ⟨i,hi,T.on_layer hi⟩
  exact .inl (T.no_layer (not_exists.mp h))

theorem zero_slope {r : ℝ} (h : r < 7) : deriv T.f r = 0 := by
  apply ((hasDerivAt_const r (0:ℝ)).congr_of_eventuallyEq _).deriv
  filter_upwards [gt_mem_nhds h] with t ht using T.zero ht.le

lemma dm {x : ℝ} (h : 0 < x) : HasDerivAt T.m (T.p x) x := by
  apply ((((T.regular.differentiable smooth_one _).hasDerivAt.comp x
    (radius_derivative h))).div_const 16).congr_deriv
  have := radius_pos h
  unfold p
  field_simp
  rw [radius_cube h.le]
  ring

def cluster : Cluster 1 where
  grav := one_pos
  m := T.m
  p := T.p
  center := by rw [m,T.zero,zero_div];norm_num [radius]
  cm := ((T.regular.continuous.comp radius_cont).div_const _).continuousOn
  cp := ((T.regular.continuous_deriv smooth_one).comp radius_cont).continuousOn.div
    (continuousOn_const.mul (radius_cont.continuousOn.pow 2)) (fun _ hx =>
      mul_ne_zero (by norm_num) (pow_ne_zero 2 (radius_pos hx).ne'))
  deriv := fun _ hx => T.dm hx
  density := fun _ _ => div_nonneg T.increasing.deriv_nonneg (by positivity)
  weak := by
    intro x hx
    have hr := radius_pos hx
    rw [m,one_mul]
    rcases le_total (radius x) 7 with h|h
    · rw [T.zero h]
      norm_num
    · rw [div_lt_iff₀ hr]
      have h1 := T.growth (radius x)
      nlinarith [Real.sq_sqrt hr.le,sq_nonneg (√(radius x)-1)]

theorem regular_center : ContinuousOn T.cluster.u (Ici 0) := by
  intro x hx
  rcases (show 0 ≤ x from hx).eq_or_lt with h|h
  · subst x
    apply ContinuousAt.continuousWithinAt
    have h : T.cluster.u =ᶠ[𝓝 0] (fun _ => (0:ℝ)) := by
      filter_upwards [radius_cont.continuousAt.eventually
        (gt_mem_nhds (show radius 0 < 7 by norm_num [radius]))] with x hx
      change 1 * T.m x / radius x = 0
      rw [m,T.zero hx.le]
      ring
    exact continuousAt_const.congr h.symm
  · exact (continuousWithinAt_const.mul
      (T.cluster.cm x hx)).div radius_cont.continuousWithinAt (radius_pos h).ne'

end Tower
end Shell

end SymmetryOrder.Radial

end
