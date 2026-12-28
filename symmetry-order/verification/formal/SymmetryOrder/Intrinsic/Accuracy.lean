import SymmetryOrder.Intrinsic.Noise

noncomputable section

open Real Set Topology Filter

namespace SymmetryOrder.Intrinsic.Torus.Closure

/-!
# Stability at a weak signal

The estimate uses the raw gain ratio. At the flat endpoint a
positive bias changes the order of the exact error radius.
-/

variable {G s t k z ε a b : ℝ} (hg : 0 < G) (hs : 0 < s) (ht : 0 < t)

def errorScale (s t ε : ℝ) := (s/t)^4 * (ε/(1-ε))

theorem flat_interval (s : ℝ) (p : 0 ≤ ε) (u : ε ≤ 1-ratio s cap) :
    lower s 1 ε = 1-ε ∧ upper 1 ε = 1 := by
  exact ⟨max_eq_right (by linarith),min_eq_left (by linarith)⟩

theorem flat_input (s : ℝ) (h : ε < 1) : undo s (1-ε) = s^4 * (ε/(1-ε)) := by
  have p := sub_pos.mpr h
  unfold undo
  field_simp
  ring

theorem flat_radius (s t G : ℝ) (p : 0 ≤ ε) (u : ε ≤ 1-ratio s cap) (hk : 0 ≤ k) :
    radius G k s t 1 ε = (π^2*t/(2*G)) * (√(k^2+errorScale s t ε)-k) := by
  have h := ratio_positive s (a := cap) (by norm_num [cap])
  obtain ⟨l,r⟩ := flat_interval s p u
  rw [radius,low,high,l,r,estimate,estimate,flat_input s (by linarith),
    show undo s 1 = 0 by simp [undo],mass,mass,zero_div,add_zero,sqrt_sq hk,
    sub_self,mul_zero,sub_zero,errorScale,div_pow (s:ℝ) t,div_mul_eq_mul_div (s^4) (t^4)]
  ring

theorem zero_radius (s t G : ℝ) (p : 0 ≤ ε) (u : ε ≤ 1-ratio s cap) :
    radius G 0 s t 1 ε = (π^2*t/(2*G)) * (s/t)^2 * √(ε/(1-ε)) := by
  rw [flat_radius s t G p u le_rfl,zero_pow (by decide : 2 ≠ 0),zero_add,sub_zero,errorScale,
    show (s/t)^4 = ((s/t)^2)^2 by ring,sqrt_mul (by positivity),sqrt_sq (by positivity),mul_assoc]

theorem finite_bias (s t G : ℝ) (p : 0 < ε) (u : ε ≤ 1-ratio s cap) (hk : 0 < k) :
    radius G k s t 1 ε / ε =
      (π^2*t/(2*G)) * (s/t)^4 / ((1-ε)*(√(k^2+errorScale s t ε)+k)) := by
  have h := ratio_positive s (a := cap) (by norm_num [cap])
  have l : 0 < 1-ε := by linarith
  have a : 0 ≤ errorScale s t ε := by unfold errorScale; positivity
  have b : 0 < √(k^2+errorScale s t ε)+k := by positivity
  have e : √(k^2+errorScale s t ε)-k =
      (s/t)^4*(ε/(1-ε))/(√(k^2+errorScale s t ε)+k) := by
    rw [eq_div_iff b.ne',sub_mul]
    have q := sq_sqrt (by positivity : 0 ≤ k^2+errorScale s t ε)
    rw [← errorScale]
    linarith
  rw [flat_radius s t G p.le u hk.le,e]
  generalize π^2*t/(2*G) = c
  generalize (s/t)^4 = d
  field_simp

theorem sensitivity (s t G : ℝ) (hk : 0 < k) :
    Tendsto (fun x => radius G k s t 1 x / x) (𝓝[>] 0)
      (𝓝 ((π^2*t/(2*G))*(s/t)^4/(2*k))) := by
  by_cases h : s = 0
  · subst s
    simp [radius,low,high,estimate,undo,mass]
  have q : 0 < cap/s^4 := div_pos (by norm_num [cap]) (by positivity)
  have p : 0 < 1-ratio s cap := sub_pos.mpr (by
    rw [ratio,div_lt_iff₀ (by positivity)]
    linarith)
  let f := fun x => (π^2*t/(2*G)) * (s/t)^4 /
    ((1-x)*(√(k^2+errorScale s t x)+k))
  have c : ContinuousAt f 0 := by
    have g : √(k^2+errorScale s t 0)+k ≠ 0 := by positivity
    unfold f errorScale
    fun_prop (disch := first | exact mul_ne_zero (by norm_num) g | positivity | norm_num)
  have e : f 0 = (π^2*t/(2*G))*(s/t)^4/(2*k) := by
    simp [f,errorScale,sqrt_sq hk.le,two_mul]
  rw [← e]
  apply c.continuousWithinAt.tendsto.congr'
  filter_upwards [Ioc_mem_nhdsGT p] with x hx
  exact (finite_bias s t G hx.1 hx.2 hk).symm

end SymmetryOrder.Intrinsic.Torus.Closure
