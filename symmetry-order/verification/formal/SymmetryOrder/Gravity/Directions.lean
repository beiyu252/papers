import SymmetryOrder.Prediction.Calibration

noncomputable section

namespace SymmetryOrder.Radial.Directions

open Prediction Prediction.Analyzer

/-!
# What all directional measurements determine without spherical symmetry

At a material location the two powers are squared ruler lengths in
fixed units. The calibration uses no derivatives, lapse or energy.
The equivalence below also shows the price of using fresh rulers:
conservation of this entire calibrated family already encodes rigidity.
-/

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

structure Metric (V : Type*) [AddCommGroup V] [Module ℝ V] where
  form : V →ₗ[ℝ] V →ₗ[ℝ] ℝ
  symm : ∀ v w, form v w = form w v
  positive : ∀ v, v ≠ 0 → 0 < form v v

abbrev Panel (V : Type*) := V → V → Trial Score

def panel (h : Metric V) (L : ℝ) : Panel V :=
  fun v w => meter (h.form v v/L^2) (h.form w w/L^2)

def power (P : Panel V) (L : ℝ) (v : V) := L^2 * decode (info (P v v))/2

def recover (P : Panel V) (L : ℝ) (v w : V) :=
  (power P L (v+w) - power P L v - power P L w)/2

def agrees (P Q : Panel V) := ∀ v w, info (P v w) = info (Q v w)

variable {L : ℝ} {P Q : Panel V} (h : Metric V)

theorem positive_sq (v : V) : 0 ≤ h.form v v := by
  by_cases e : v = 0
  · simp [e]
  exact (h.positive v e).le

omit [AddCommGroup V] [Module ℝ V] in
theorem carry (hc : ∀ v w, (P v w).comparable (Q v w)) : agrees P Q :=
  fun v w => Trial.match_sum (hc v w) fixed fixed

theorem measure (hl : 0 < L) (hc : agrees P (panel h L)) (v : V) :
    power P L v = h.form v v := by
  have hx := div_nonneg (positive_sq h v) (sq_nonneg L)
  rw [power,hc,panel,(calibration hx hx).2.2]
  field_simp
  ring

theorem polarization (hl : 0 < L) (hc : agrees P (panel h L)) (v w : V) :
    recover P L v w = h.form v w := by
  rw [recover,measure h hl hc,measure h hl hc,measure h hl hc]
  simp only [map_add,LinearMap.add_apply,h.symm w v]
  ring

theorem rigid (k : Metric V) (hl : 0 < L) :
    agrees (panel h L) (panel k L) ↔ h.form = k.form := by
  constructor
  · intro hc
    apply LinearMap.ext
    intro v
    apply LinearMap.ext
    intro w
    exact (polarization h hl (P := panel h L) (fun _ _ => rfl) v w).symm.trans
      (polarization k hl hc v w)
  · intro he v w
    rw [panel,panel,he]

/-- The domain may be compact or noncompact. F is a *specified*
functional of the spatial metric in fixed material identifications.
The conclusion neither constructs F nor proves its physical uniqueness. -/
theorem spatial {X Z : Type*} (a b : X → Metric V) (hl : 0 < L)
    (hc : ∀ x, agrees (panel (a x) L) (panel (b x) L))
    (F : (X → V →ₗ[ℝ] V →ₗ[ℝ] ℝ) → Z) :
    F (fun x => (a x).form) = F (fun x => (b x).form) :=
  congrArg F (funext fun x => (rigid (a x) (b x) hl).mp (hc x))

/-- A local deformation sends each current direction to a material
ruler. The readouts reconstruct the pulled-back quadratic form. -/
theorem deformed (hl : 0 < L) (hc : ∀ v w, (P v w).comparable (panel h L v w))
    (B : V →ₗ[ℝ] V) (v w : V) :
    recover P L (B v) (B w) = h.form (B v) (B w) :=
  polarization h hl (carry hc) _ _

end SymmetryOrder.Radial.Directions
