import SymmetryOrder.Gravity.MetricDerivatives

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.Frame.MetricChart

/-!
# Reconstructing the Riemann tensor from the metric functions

Take all derivatives before specialization. The bracket is computed
from the diagonal change of frame. The connection is characterized
uniquely by zero torsion and metric compatibility.
-/

open Real Axis

variable (g : MetricChart)

def component (t x θ : ℝ) : Axis → ℝ
  | time => -(g.N t x)^2
  | ray => g.L^2
  | pol => g.r x^2
  | azi => (g.r x * sin θ)^2

def scale (t x θ : ℝ) : Axis → ℝ
  | time => (g.N t x)⁻¹
  | ray => g.L⁻¹
  | pol => (g.r x)⁻¹
  | azi => (g.r x * sin θ)⁻¹

def rate (t x θ : ℝ) (i j : Axis) :=
  g.D t x θ (fun u y α => g.scale u y α j) i / g.scale t x θ j

def bracket (t x θ : ℝ) (i j k : Axis) :=
  (if j = k then g.rate t x θ i j else 0) - (if i = k then g.rate t x θ j i else 0)

def nt (t x : ℝ) := -deriv (fun u => g.N u x) t / (g.N t x)^2

variable {g} {t x θ : ℝ} (h : g.Regular t x θ)
include h

theorem orthonormal (i : Axis) :
    g.component t x θ i * (g.scale t x θ i)^2 = Frame.sign i := by
  have hn := h.clock
  have hr := h.radius
  have ha := h.angular
  have hL := g.pos
  cases i <;> simp only [component,scale,Frame.sign] <;> field_simp

theorem rate_eq (i j : Axis) :
    g.rate t x θ i j = (g.jet t x θ).dlog (g.nt t x) i j := by
  have hn := h.clock
  have hr := h.radius
  have hs := h.angular
  have hL := g.pos
  have hn₁ := (h.timeN.hasDerivAt.fun_inv hn.ne').deriv
  have hn₂ := (h.radialN.hasDerivAt.fun_inv hn.ne').deriv
  have hr₁ := (h.radialR.hasDerivAt.fun_inv hr.ne').deriv
  have hr₂ := ((h.radialR.hasDerivAt.mul_const (sin θ)).fun_inv
    (mul_ne_zero hr.ne' hs)).deriv
  have hθ := (((hasDerivAt_sin θ).const_mul (g.r x)).fun_inv
    (mul_ne_zero hr.ne' hs)).deriv
  cases i <;> cases j <;>
    simp only [rate,D,scale,Jet.dlog,jet,acc,p,q,nt,hn₁,hn₂,hr₁,hr₂,hθ,
      deriv_const,zero_div] <;> field_simp

theorem bracket_eq (i j k : Axis) :
    g.bracket t x θ i j k = (g.jet t x θ).bracket 0 i j k := by
  rw [bracket,rate_eq h,rate_eq h,← Jet.bracket_independent _ (g.nt t x)]
  rfl

theorem connection (L : Axis → Axis → Axis → ℝ) :
    ((∀ i j k, L i j k - L j i k = g.bracket t x θ i j k) ∧
      (∀ i j k, Frame.sign k * L i j k + Frame.sign j * L i k j = 0)) ↔
    L = (g.jet t x θ).gamma := by
  simp_rw [bracket_eq h]
  exact ⟨fun h' => (g.jet t x θ).connection_unique 0 L h'.1 h'.2,
    fun e => e.symm ▸ ⟨(g.jet t x θ).torsion_free 0,(g.jet t x θ).metric_compatible⟩⟩

def curvature (g : MetricChart) (t x θ : ℝ) (i j k l : Axis) :=
  let Γ := (g.jet t x θ).gamma
  g.D t x θ (fun u y α => (g.jet u y α).gamma j k l) i -
    g.D t x θ (fun u y α => (g.jet u y α).gamma i k l) j +
      sum4 (fun b => Γ j k b * Γ i b l - Γ i k b * Γ j b l -
        g.bracket t x θ i j b * Γ b k l)

theorem curvature_eq (i j k l : Axis) :
    g.curvature t x θ i j k l = (g.jet t x θ).R i j k l := by
  simp only [curvature,D_gamma h,bracket_eq h,Jet.R]

def ricci (g : MetricChart) (t x θ : ℝ) (j k : Axis) :=
  sum4 (fun i => g.curvature t x θ i j k i)

def einstein (g : MetricChart) (t x θ : ℝ) (i j : Axis) :=
  g.ricci t x θ i j - if i = j then
    Frame.sign i * sum4 (fun k => Frame.sign k * g.ricci t x θ k k) / 2 else 0

theorem einstein_eq (i j : Axis) :
    g.einstein t x θ i j = (g.jet t x θ).ein i j := by
  simp only [einstein,ricci,curvature_eq h,Jet.ein,Jet.scalar,Jet.ric]

end Radial.Frame.MetricChart

end SymmetryOrder

end
