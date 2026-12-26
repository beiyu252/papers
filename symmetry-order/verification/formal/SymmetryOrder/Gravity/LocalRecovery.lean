import SymmetryOrder.Gravity.SphericalWork
import SymmetryOrder.Gravity.WorldReadings

noncomputable section

open Filter Real
open scoped Topology

namespace SymmetryOrder.Radial.LocalRecovery

/-!
# Reconstructing a sphere mass from *local* responses

Use the two angular responses before spatial integration. Besides the
probe length we need the areal radius, its proper rate, and two signs.
Those data are not recoverable from an invariant integrated sum alone.
-/

def sense (y : ℝ) := if 0 ≤ y then (1:ℝ) else -1
def undo (s w : ℝ) := √(w/(1-w))/s^2
def mean (k r : ℝ) := (k+2*r)/3
def spread (k r : ℝ) := √(((k-mean k r)^2+2*(r-mean k r)^2)/3)
def recover (s σ τ S O : ℝ) := σ * undo s S + √2 * (τ * undo s O)

lemma oriented (x : ℝ) : sense x * |x| = x := by
  unfold sense
  split
  · next h => rw [abs_of_nonneg h,one_mul]
  · next h => rw [abs_of_neg (lt_of_not_ge h)]; ring

theorem inverse {s : ℝ} (hs : 0 < s) {x : ℝ} (hx : 0 ≤ x) :
    undo s (phi (s^2*x)) = x := by
  have hh : ∀ y : ℝ, phi y / (1-phi y) = y^2 := by
    intro y
    have h : 0 < 1+y^2 := by positivity
    unfold phi
    rw [show 1-y^2/(1+y^2) = 1/(1+y^2) by field_simp; ring]
    field_simp
  rw [undo,hh,Real.sqrt_sq (by positivity)]
  field_simp

theorem deviation (k r : ℝ) : spread k r = √2/3 * |k-r| := by
  unfold spread mean
  apply (sq_eq_sq₀ (Real.sqrt_nonneg _) (by positivity)).mp
  rw [Real.sq_sqrt (by positivity),mul_pow,div_pow,Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2),
    sq_abs]
  ring

theorem tangential {s : ℝ} (hs : 0 < s) (J : Frame.Jet) :
    recover s (sense (mean J.kt J.kr)) (sense (J.kt-J.kr))
      (Spatial.symmetric s (JetPlanes J)) (Spatial.ordered s (JetPlanes J)) = J.kt := by
  rw [(angular_pair J s).1,(angular_pair J s).2,recover,inverse hs (abs_nonneg _),
    inverse hs (Real.sqrt_nonneg _)]
  change sense (mean J.kt J.kr) * |mean J.kt J.kr| +
    √2 * (sense (J.kt-J.kr) * spread J.kt J.kr) = _
  rw [oriented,deviation,mul_left_comm (sense _),oriented,
    ← mul_assoc,← mul_div_assoc,← sq,Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)]
  unfold mean
  ring

/-- The same nonnegative local measurements can have two different
positive tangential curvatures, even with both sectional curvatures
positive. This is a statement about point data. -/
theorem lost_sign (s : ℝ) :
    let J : Frame.Jet := ⟨0,2,0,0,0,-2,9⟩
    let K : Frame.Jet := ⟨0,√8,0,0,0,-4,9⟩
    J.kt = 5 ∧ J.kr = 2 ∧ K.kt = 1 ∧ K.kr = 4 ∧
    Spatial.symmetric s (JetPlanes J) = Spatial.symmetric s (JetPlanes K) ∧
    Spatial.ordered s (JetPlanes J) = Spatial.ordered s (JetPlanes K) := by
  dsimp only
  rw [(angular_pair _ s).1,(angular_pair _ s).1,(angular_pair _ s).2,(angular_pair _ s).2]
  norm_num [Frame.Jet.kt,Frame.Jet.kr,Real.sq_sqrt]

def measured (g : Frame.Separated) (G t θ s x : ℝ) :=
  let J := (g.jet t x θ).slice
  let k := recover s (sense (mean J.kt J.kr)) (sense (J.kt-J.kr))
    (Spatial.symmetric s (JetPlanes J)) (Spatial.ordered s (JetPlanes J))
  g.R t x^3/(2*G) * (k + (g.expansion g.Y t)^2)

theorem sphere {g : Frame.Separated} {t θ s x : ℝ}
    (h : g.Regular t x θ) (hs : 0 < s) (G : ℝ) :
    measured g G t θ s x = g.mass G t x := by
  rw [measured,tangential hs,Frame.Separated.sphere_mass h]
  rfl

/-- With a regular radial end, converging measured masses at the first
time suffice to test any proposed value at the second time. -/
theorem balance {g : Frame.Separated} {r u θ s G M : ℝ} {p j : ℝ → ℝ → ℝ}
    (hg : 0 < G) (hs : 0 < s) (he : ∀ᶠ x in atTop, g.onSlab G p j r u θ x)
    (hM : Tendsto (measured g G r θ s) atTop (𝓝 M)) (E : ℝ) :
    Tendsto (measured g G u θ s) atTop (𝓝 E) ↔
      Tendsto (g.integrated p j r u) atTop (𝓝 (E-M)) := by
  have a : measured g G r θ s =ᶠ[atTop] g.mass G r := by
    filter_upwards [he] with x hx using sphere (hx.1 r Set.left_mem_uIcc).1 hs G
  have b : measured g G u θ s =ᶠ[atTop] g.mass G u := by
    filter_upwards [he] with x hx using sphere (hx.1 u Set.right_mem_uIcc).1 hs G
  exact (tendsto_congr' b).trans (Frame.Separated.end_iff hg he (hM.congr' a) E)

end SymmetryOrder.Radial.LocalRecovery

end
