import SymmetryOrder.Gravity.Orbit

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.Frame.Jet

/-!
# The diagonal frame, its connection and second fundamental form

The scale of each coordinate vector is determined by the metric.
Differentiation along a chosen frame vector gives its bracket data.
Koszul's identity proves uniqueness without choosing connection data.
-/

open Real Axis

def scaleFactor (n r θ : ℝ) : Axis → ℝ
  | time => n⁻¹
  | ray => 1
  | pol => r⁻¹
  | azi => (r*sin θ)⁻¹

def normalRate (J : Jet) (nt : ℝ) : Axis → ℝ
  | time => -nt
  | ray => J.a
  | _ => 0

/-- A curve tangent to eᵢ at u has fractional lapse derivative −nt
in the temporal direction, a in the radial one, and zero in the
angular directions. The parameter nt here is unrestricted. -/
theorem frame_derivatives (J : Jet) (nt : ℝ) (i j : Axis)
    {n r θ : ℝ → ℝ} {u : ℝ}
    (hn : HasDerivAt n (n u*J.normalRate nt i) u)
    (hr : HasDerivAt r (if i = ray then r u*J.h else 0) u)
    (ht : HasDerivAt θ (if i = pol then (r u)⁻¹ else 0) u)
    (hc : J.c = cos (θ u)/sin (θ u)/r u)
    (pn : 0 < n u) (pr : 0 < r u) (ps : sin (θ u) ≠ 0) :
    HasDerivAt (fun z => scaleFactor (n z) (r z) (θ z) j)
      (J.dlog nt i j * scaleFactor (n u) (r u) (θ u) j) u := by
  cases j with
  | time =>
    apply (hn.inv pn.ne').congr_deriv
    cases i <;> simp [normalRate,dlog,scaleFactor] <;> field_simp
  | ray =>
    apply (hasDerivAt_const u (1:ℝ)).congr_deriv
    cases i <;> simp [dlog,scaleFactor]
  | pol =>
    apply (hr.inv pr.ne').congr_deriv
    cases i <;> simp [dlog,scaleFactor]
    field_simp
  | azi =>
    apply ((hr.mul ht.sin).inv (mul_ne_zero pr.ne' ps)).congr_deriv
    cases i <;> simp [dlog,scaleFactor,hc] <;> field_simp

variable (J : Jet) (nt : ℝ)

theorem koszul (L : Axis → Axis → Axis → ℝ)
    (torsion : ∀ i j k, L i j k - L j i k = J.bracket nt i j k)
    (metric : ∀ i j k, sign k * L i j k + sign j * L i k j = 0)
    (i j k : Axis) :
    2*sign k * L i j k =
      sign k*J.bracket nt i j k - sign i*J.bracket nt j k i + sign j*J.bracket nt k i j := by
  rw [← torsion,← torsion,← torsion]
  linarith only [metric i j k,metric j k i,metric k i j]

theorem connection_unique (L : Axis → Axis → Axis → ℝ)
    (torsion : ∀ i j k, L i j k - L j i k = J.bracket nt i j k)
    (metric : ∀ i j k, sign k * L i j k + sign j * L i k j = 0) :
    L = J.gamma := by
  funext i j k
  have hs : 2*sign k ≠ 0 := by cases k <;> norm_num [sign]
  apply mul_left_cancel₀ hs
  rw [J.koszul nt L torsion metric,J.koszul nt _ (J.torsion_free nt) J.metric_compatible]

theorem extrinsic_zero (i j : Axis) (hi : i ≠ time) :
    J.gamma i time j = 0 := by
  cases i <;> cases j <;> simp_all [gamma]

theorem bracket_independent (i j k : Axis) : J.bracket nt i j k = J.bracket 0 i j k := by
  rw [← J.torsion_free,← J.torsion_free]

end Radial.Frame.Jet

end SymmetryOrder

end
