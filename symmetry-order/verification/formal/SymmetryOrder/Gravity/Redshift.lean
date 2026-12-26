import SymmetryOrder.Gravity.ProperRound
import Mathlib.Analysis.Calculus.MeanValue

noncomputable section

open Real Set

namespace SymmetryOrder.Radial.Kinetic

open Frame Frame.Axis ProperRound

/-!
# Redshift from the time component of a freely falling trajectory

p⁰=E>0 and dt/ds=E along the trajectory. Use the frame connection,
not a temporal Killing field. The spatial trajectory need not remain
in a radial plane. Only the mass shell and time component are needed.
-/

def gammaTerm (Γ : Axis → Axis → Axis → ℝ) (p : Axis → ℝ) :=
  sum4 fun i => sum4 fun j => Γ i j time * p i * p j

def momentumSq (p : Axis → ℝ) := p ray^2 + p pol^2 + p azi^2

def energy (m k a : ℝ) := √(m^2+(k/a)^2)

variable {a E : ℝ → ℝ} {t u m k : ℝ}

theorem connection_term (a : ℝ → ℝ) (t χ θ : ℝ) (p : Axis → ℝ) :
    gammaTerm ((metric a).jet t χ θ).gamma p =
    deriv a t/a t * momentumSq p := by
  simp [gammaTerm,sum4,momentumSq,Evolving.gamma,metric,Separated.jet,Separated.expansion]
  ring

structure FreeAt (a E : ℝ → ℝ) (m t : ℝ) where
  χ : ℝ
  θ : ℝ
  p : Axis → ℝ
  reg : (metric a).Regular t χ θ
  axis : p time = E t
  shell : E t ^ 2 = m^2 + momentumSq p
  future : 0 < E t
  diff : DifferentiableAt ℝ E t
  geodesic : E t * deriv E t + gammaTerm ((metric a).jet t χ θ).gamma p = 0

theorem first_integral (h : FreeAt a E m t) :
    HasDerivAt (fun z => (a z)^2*((E z)^2-m^2)) 0 t := by
  have ha : 0 < a t := h.reg.angular
  have hd : DifferentiableAt ℝ a t := h.reg.dY
  have hg := h.geodesic
  have hp : momentumSq h.p = E t^2-m^2 := by linarith [h.shell]
  rw [connection_term,hp] at hg
  field_simp at hg
  apply ((hd.hasDerivAt.pow 2).mul ((h.diff.hasDerivAt.pow 2).sub_const (m^2))).congr_deriv
  simp only [Pi.pow_apply]
  norm_num
  linear_combination 2*a t*hg

theorem redshift {J : Set ℝ} (ho : IsOpen J) (hc : IsPreconnected J)
    (h : ∀ z ∈ J, FreeAt a E m z) (ht : t ∈ J) (hu : u ∈ J) :
    let q := a u * √(momentumSq (h u hu).p)
    E t = energy m q (a t) := by
  have he : a t ^ 2 * (E t ^ 2 - m ^ 2) = a u ^ 2 * (E u ^ 2 - m ^ 2) :=
    ho.is_const_of_deriv_eq_zero hc
      (f := fun z => a z ^ 2 * (E z ^ 2 - m ^ 2))
      (fun z hz => (first_integral (h z hz)).differentiableAt.differentiableWithinAt)
      (fun z hz => (first_integral (h z hz)).deriv) ht hu
  have ha : 0 < a t := (h t ht).reg.angular
  have hp : 0 ≤ momentumSq (h u hu).p := by unfold momentumSq; positivity
  rw [(h u hu).shell,add_sub_cancel_left] at he
  dsimp only [energy]
  rw [div_pow,mul_pow,sq_sqrt hp,← he,mul_div_cancel_left₀ _ (by positivity : a t ^ 2 ≠ 0),
    add_sub_cancel,Real.sqrt_sq (h t ht).future.le]

theorem endpoints (hm : 0 ≤ m) (hk : 0 ≤ k) (ha : 0 < t) :
    energy m 0 t = m ∧ energy 0 k t = k/t := by
  simp [energy,Real.sqrt_sq hm,Real.sqrt_sq (div_nonneg hk ha.le)]

theorem band {r s : ℝ} (hr : 0 < r) (hs : r ≤ s) (m k : ℝ) :
    r/s * energy m k r ≤ energy m k s ∧ energy m k s ≤ energy m k r := by
  have hs' := hr.trans_le hs
  have hm : 0 ≤ m^2+(k/r)^2 := by positivity
  have hk : 0 ≤ m^2+(k/s)^2 := by positivity
  unfold energy
  constructor
  · apply (sq_le_sq₀ (by positivity) (by positivity)).mp
    rw [mul_pow,sq_sqrt hm,sq_sqrt hk]
    field_simp
    nlinarith [mul_le_mul_of_nonneg_right (pow_le_pow_left₀ hr.le hs 2) (sq_nonneg m)]
  · apply Real.sqrt_le_sqrt
    apply add_le_add_left
    rw [div_pow,div_pow]
    exact div_le_div_of_nonneg_left (sq_nonneg _) (by positivity) (pow_le_pow_left₀ hr.le hs 2)

end SymmetryOrder.Radial.Kinetic
