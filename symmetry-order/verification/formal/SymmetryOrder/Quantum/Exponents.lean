import SymmetryOrder.Quantum.Sharpness

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus.Qubit

/-! # Exact leading coefficients of the errors and optimality of the exponents -/

open Probe

def denominator (c t : ℝ) :=
  2*(1+c/4)*(1+c*(1/2+offset t)^2)*(1+c*(1/2-offset t)^2)

lemma denominator_pos {c : ℝ} (hc : 0 ≤ c) (t : ℝ) : 0 < denominator c t := by
  unfold denominator
  positivity

lemma speed_zero : speed 0^2 = 1/8 := by
  norm_num [speed,beta,div_pow]

lemma denom_zero (c : ℝ) : denominator c 0 = 2*(1+c/4)^3 := by
  unfold denominator offset
  ring

lemma speed_cont : Continuous speed := by
  have hp (t : ℝ) : 2*(1+Real.sqrt (1-t^2)) ≠ 0 := by positivity
  unfold speed beta
  fun_prop (disch := exact hp)

lemma offset_cont : Continuous offset := continuous_id.mul speed_cont

lemma denom_cont (c : ℝ) : Continuous (denominator c) := by
  unfold denominator
  have := offset_cont
  fun_prop

lemma epsilon_formula {c t : ℝ} (hc : 0 ≤ c) (hl : c ≤ 4/3) (ht : t ∈ Ioo (0:ℝ) 1) :
    epsilon c t = offset t^2*(4-3*c+4*c*offset t^2)/denominator c t := by
  rw [(perturb_errors hc ht).2.2]
  have hp := denominator_pos hc t
  have h := qubit_uniform hc (offset t)
  rw [show f c (1/2+offset t)+f c (1/2-offset t)-2*f c (1/2) = _ from
    (eq_div_iff hp.ne').mpr ((mul_comm _ _).trans h)]
  have h1 : 0 ≤ 4-3*c := by linarith
  exact abs_of_nonneg (by positivity)

theorem quadratic {c : ℝ} (hc : 0 ≤ c) (hl : c < 4/3) :
    Tendsto (fun t => epsilon c t / t^2) (𝓝[>] (0:ℝ))
      (𝓝 ((4-3*c)/(16*(1+c/4)^3))) := by
  let F := fun t => speed t^2*(4-3*c+4*c*offset t^2)/denominator c t
  have hh : Continuous F := by
    unfold F
    have hs := speed_cont
    have ho := offset_cont
    have hd := denom_cont c
    fun_prop (disch := exact fun x => (denominator_pos hc x).ne')
  have he : F 0 = (4-3*c)/(16*(1+c/4)^3) := by
    unfold F
    rw [speed_zero,denom_zero]
    unfold offset
    field_simp
    ring
  rw [← he]
  refine (hh.continuousAt.continuousWithinAt (s := Ioi (0:ℝ))).tendsto.congr' ?_
  filter_upwards [Ioo_mem_nhdsGT (zero_lt_one' ℝ)] with t ht
  dsimp [F]
  rw [epsilon_formula hc hl.le ht]
  have ht' := ht.1
  have hd := denominator_pos hc t
  conv_rhs => lhs; lhs; lhs; rw [offset]
  field_simp

theorem quartic :
    Tendsto (fun t => epsilon (4/3) t / t^4) (𝓝[>] (0:ℝ)) (𝓝 (9/512)) := by
  let F := fun t => speed t^4*(16/3)/denominator (4/3) t
  have hc : (0:ℝ) ≤ 4/3 := by norm_num
  have hh : Continuous F := by
    unfold F
    have hs := speed_cont
    have hd := denom_cont (4/3)
    fun_prop (disch := exact fun x => (denominator_pos hc x).ne')
  have he : F 0 = 9/512 := by
    unfold F
    rw [show speed 0 ^ 4 = (speed 0^2)^2 by ring,speed_zero,denom_zero]
    norm_num
  rw [← he]
  refine (hh.continuousAt.continuousWithinAt (s := Ioi (0:ℝ))).tendsto.congr' ?_
  filter_upwards [Ioo_mem_nhdsGT (zero_lt_one' ℝ)] with t ht
  dsimp [F]
  rw [epsilon_formula hc le_rfl ht]
  have ht' := ht.1
  have hd := denominator_pos hc t
  unfold offset
  field_simp
  ring

/-- Regardless of the prefactor, every larger exponent eventually fails
against *all* unitaries at once. -/
theorem cannot_improve {c p L : ℝ} {k : ℕ} (hL : 0 < L)
    (h : Tendsto (fun t => epsilon c t / t^k) (𝓝[>] (0:ℝ)) (𝓝 L))
    (hp : 1 < (k:ℝ) * p) (C : ℝ) :
    ∀ᶠ t in 𝓝[>] (0:ℝ), ∀ U : M, Uᴴ*U = 1 →
      C*(epsilon c t)^p < diamond (perturb t) (rotate U) := by
  have ht : Tendsto (fun t : ℝ => t ^ ((k:ℝ)*p-1)) (𝓝[>] (0:ℝ)) (𝓝 0) := by
    have h' := (tendsto_nhdsWithin_of_tendsto_nhds (a := 0) (s := Ioi (0:ℝ)) tendsto_id).rpow_const
      (p := (k:ℝ)*p-1) (Or.inr (by linarith))
    simpa [Real.zero_rpow (by linarith : (k:ℝ)*p-1 ≠ 0)] using h'
  have hh := ((h.rpow_const (p := p) (Or.inl hL.ne')).const_mul C).mul ht
  rw [mul_zero] at hh
  filter_upwards [Ioo_mem_nhdsGT (zero_lt_one' ℝ), hh.eventually (gt_mem_nhds
    (by norm_num : (0:ℝ) < 1/2))] with t ht' hb
  intro U hU
  refine lt_of_lt_of_le ?_ ((perturb_diamond ht' hU).1.trans (perturb_diamond ht' hU).2)
  have he : 0 ≤ epsilon c t := abs_nonneg _
  have h0 := ht'.1
  change C * (epsilon c t / t^k)^p * t^((k:ℝ)*p-1) < 1/2 at hb
  rw [Real.div_rpow he (by positivity),Real.rpow_sub h0,
    Real.rpow_natCast_mul h0.le,Real.rpow_one] at hb
  have hz : 0 < (t^k)^p := Real.rpow_pos_of_pos (by positivity) _
  field_simp at hb
  linarith only [hb]

theorem optimal_square_root {c p : ℝ} (hc : 0 ≤ c) (hl : c < 4/3) (hp : 1/2 < p) (C : ℝ) :
    ∀ᶠ t in 𝓝[>] (0:ℝ), ∀ U : M, Uᴴ*U = 1 →
      C*(epsilon c t)^p < diamond (perturb t) (rotate U) :=
  cannot_improve (k := 2) (div_pos (by linarith) (by positivity)) (quadratic hc hl)
    (by norm_num; linarith) C

theorem optimal_fourth_root {p : ℝ} (hp : 1/4 < p) (C : ℝ) :
    ∀ᶠ t in 𝓝[>] (0:ℝ), ∀ U : M, Uᴴ*U = 1 →
      C*(epsilon (4/3) t)^p < diamond (perturb t) (rotate U) :=
  cannot_improve (k := 4) (by norm_num) quartic (by norm_num; linarith) C

end Kraus.Qubit

end SymmetryOrder

end
