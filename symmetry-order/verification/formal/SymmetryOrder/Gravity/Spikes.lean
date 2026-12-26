import SymmetryOrder.Gravity.MomentBounds

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-! # Finite mass and finite moments without pointwise decay (§17.1) -/

namespace Shell.Spike

def R (j : ℕ) := (16:ℝ)^(j+2)
def d (j : ℕ) := ((1:ℝ)/2)^(j+1)
def width (j : ℕ) := d j/(R j)^2
def middle (j : ℕ) := R j + width j/2
def layer (j : ℕ) (r : ℝ) := d j * step (R j) (width j) r

theorem big (j : ℕ) : 16 ≤ R j := le_self_pow₀ (by norm_num) (by omega)
lemma rpos (j : ℕ) : 0 < R j := by linarith [big j]
lemma dpos (j : ℕ) : 0 < d j := by unfold d; positivity
lemma wpos (j : ℕ) : 0 < width j := div_pos (dpos j) (pow_pos (rpos j) _)
lemma d_le (j : ℕ) : d j ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
lemma w_le (j : ℕ) : width j ≤ 1 :=
  (div_le_iff₀ (pow_pos (rpos j) 2)).mpr (by nlinarith [big j,d_le j])

lemma finished {r : ℝ} {j : ℕ} (h : 8*R j ≤ r) : layer j r = d j := by
  rw [layer,step_to (wpos j) (by linarith [big j,w_le j]),mul_one]

def exampleTower : Tower where
  R := R
  initial := big _
  gap := fun j => le_of_eq (by unfold R; rw [pow_succ _ (j+2),mul_comm])
  layer := layer
  cd := fun _ => contDiff_const.mul (step_cd _ _)
  mono := fun j _ _ h => mul_le_mul_of_nonneg_left (step_mono _ (wpos j) h) (dpos j).le
  lo := fun j _ h => by rw [layer,step_from (wpos j) h,mul_zero]
  hi := fun _ _ _ hr ht => (finished hr).trans (finished ht).symm
  range := fun j r =>
    ⟨mul_nonneg (dpos j).le (step_between _ _ _).1,
    mul_le_one₀ (d_le j) (step_between _ _ _).1 (step_between _ _ _).2⟩

lemma prefix_sum (j : ℕ) : ∑ i ∈ Finset.range j, d i = 1-(1/2:ℝ)^j := by
  induction j with
  | zero => simp
  | succ j hj => rw [Finset.sum_range_succ,hj,d,pow_succ];ring

theorem sampled (j : ℕ) : exampleTower.f (R j) = 2 - (1/2:ℝ)^j := by
  rw [exampleTower.finite_at (j := j) (r := R j) le_rfl,step_to one_pos (by linarith [big j])]
  have h : ∑ i ∈ Finset.range j, exampleTower.layer i (R j) = ∑ i ∈ Finset.range j, d i := by
    refine Finset.sum_congr rfl (fun i hi => finished ?_)
    have he : 16*R i ≤ R j := exampleTower.later (Finset.mem_range.mp hi)
    linarith [rpos i]
  rw [h,prefix_sum]
  ring

theorem bounded (r : ℝ) : exampleTower.f r ≤ 2 := by
  obtain ⟨j,hj⟩ := (exampleTower.infty.eventually (eventually_ge_atTop r)).exists
  have h : r ≤ R j := hj
  exact (exampleTower.increasing h).trans (by rw [sampled];exact sub_le_self _ (by positivity))

theorem profile_limit : Tendsto exampleTower.f atTop (𝓝 2) := by
  have h : Tendsto (fun j => exampleTower.f (R j)) atTop (𝓝 2) := by
    simp_rw [sampled]
    simpa using (tendsto_const_nhds (x := (2:ℝ))).sub
      (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0:ℝ) ≤ 1/2) (by norm_num))
  apply tendsto_order.mpr
  refine ⟨fun b hb => ?_, fun b hb => Eventually.of_forall fun r => (bounded r).trans_lt hb⟩
  obtain ⟨j,hj⟩ := (h.eventually (lt_mem_nhds hb)).exists
  exact (eventually_ge_atTop (R j)).mono fun r hr => hj.trans_le (exampleTower.increasing hr)

theorem mass_limit : Tendsto exampleTower.cluster.m atTop (𝓝 (1/8)) := by
  simpa [Tower.cluster,Tower.m,Function.comp_def,show (2:ℝ)/16 = 1/8 by norm_num] using
    (profile_limit.comp radius_infty).div_const 16

lemma layer_rate (j : ℕ) (r : ℝ) : deriv (layer j) r =
    R j ^ 2 * deriv smoothTransition ((r-R j)/width j) := by
  have hr := rpos j
  have hd := dpos j
  unfold layer
  rw [((step_d (R j) (width j) r).const_mul (d j)).deriv]
  unfold width
  field_simp

lemma bounded_rate :
    ∃ K : ℝ, ∀ x > 0, |exampleTower.cluster.p x| ≤ K := by
  obtain ⟨K,hK,h⟩ := step_bound
  refine ⟨K,?_⟩
  intro x hx
  rw [abs_of_nonneg (exampleTower.cluster.density x hx)]
  change deriv exampleTower.f (radius x)/(48*radius x^2) ≤ K
  have hr := radius_pos hx
  rw [div_le_iff₀ (by positivity)]
  rcases exampleTower.slope_cases (radius x) with he|⟨j,hj,he⟩
  · rw [he]
    by_cases h0 : radius x < 7
    · rw [step_d0 one_pos (.inl h0)]
      positivity
    rw [(step_d _ _ _).deriv,div_one]
    exact (h _).2.trans (le_mul_of_one_le_right hK.le (by nlinarith [le_of_not_gt h0]))
  · have hl : R j ≤ radius x := hj.1
    rw [he,show exampleTower.layer j = layer j from rfl,layer_rate,mul_comm K]
    exact mul_le_mul (by nlinarith [rpos j]) (h _).2 (h _).1 (by positivity)

theorem finite :
    exampleTower.cluster.energy = ENNReal.ofReal (1/8) ∧
    logIntegral exampleTower.cluster.DS ≠ ∞ ∧ logIntegral exampleTower.cluster.DO ≠ ∞ := by
  obtain ⟨_,h⟩ := bounded_rate
  exact ⟨exampleTower.cluster.energy_of_limit mass_limit,
    exampleTower.finite_logs (FiniteMoment.bounded exampleTower.cluster.cp
      (exampleTower.cluster.p_integrable mass_limit) h)⟩

theorem midpoint_rate (j : ℕ) : deriv exampleTower.f (middle j) = 2*R j^2 := by
  have hw := wpos j
  have hj : middle j ∈ Icc (R j) (8*R j) :=
    ⟨by unfold middle; linarith,by unfold middle;linarith [big j,w_le j]⟩
  rw [exampleTower.on_layer (j := j) hj,show exampleTower.layer j = layer j from rfl,
    layer_rate,show (middle j-R j)/width j = 1/2 by unfold middle; field_simp;ring,
    half.deriv,mul_comm]

theorem between (j : ℕ) : deriv exampleTower.f (9*R j) = 0 := by
  have hh : 9*R j < exampleTower.R (j+1) :=
    lt_of_lt_of_le (by change 9*R j < 16*R j; linarith [rpos j]) (exampleTower.gap j)
  rw [exampleTower.deriv_sum hh,step_d0 one_pos (.inr (by linarith [big j])),
    Finset.sum_eq_zero,zero_add]
  intro i hi
  have hi' : R i ≤ R j := exampleTower.strict.monotone (Nat.le_of_lt_succ (Finset.mem_range.mp hi))
  exact exampleTower.off (.inr (by change 8*R i < 9*R j; linarith [rpos j]))

end Shell.Spike

end SymmetryOrder.Radial

end
