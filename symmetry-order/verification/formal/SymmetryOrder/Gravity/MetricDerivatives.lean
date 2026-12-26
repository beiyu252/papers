import SymmetryOrder.Gravity.Connection

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.Frame

/-!
# Differentiating connection coefficients of the actual metric

Use a radial chart x with dξ = L dx for a positive constant L. This
includes x = ξ in §12 and x = χ in §18. Differentiation is applied to
the metric functions themselves. No time derivative of N is set to zero.
-/

open Real Axis

structure MetricChart where
  L : ℝ
  pos : 0 < L
  N : ℝ → ℝ → ℝ
  r : ℝ → ℝ

namespace MetricChart

variable (g : MetricChart)

def p (t x : ℝ) := deriv (g.N t) x / g.L
def q (x : ℝ) := deriv g.r x / g.L
def acc (t x : ℝ) := g.p t x / g.N t x

def jet (t x θ : ℝ) : Jet where
  a := g.acc t x
  h := g.q x / g.r x
  c := cos θ / sin θ / g.r x
  atime := deriv (fun s => g.acc s x) t / g.N t x
  nxx := deriv (g.p t) x / g.L / g.N t x
  rxx := deriv g.q x / g.L / g.r x
  invArea := 1 / (g.r x)^2

structure Regular (t x θ : ℝ) : Prop where
  clock : 0 < g.N t x
  radius : 0 < g.r x
  angular : sin θ ≠ 0
  timeN : DifferentiableAt ℝ (fun s => g.N s x) t
  timeA : DifferentiableAt ℝ (fun s => g.acc s x) t
  radialN : DifferentiableAt ℝ (g.N t) x
  radialP : DifferentiableAt ℝ (g.p t) x
  radialR : DifferentiableAt ℝ g.r x
  radialQ : DifferentiableAt ℝ g.q x

/-- Orthonormal directional derivative on the azimuth-invariant coefficients. -/
def D (t x θ : ℝ) (f : ℝ → ℝ → ℝ → ℝ) : Axis → ℝ
  | time => deriv (fun u => f u x θ) t / g.N t x
  | ray => deriv (fun u => f t u θ) x / g.L
  | pol => deriv (fun u => f t x u) θ / g.r x
  | azi => 0

variable {g} {t x θ : ℝ} (h : g.Regular t x θ)

theorem D_neg (g : MetricChart) (f : ℝ → ℝ → ℝ → ℝ) (i : Axis) :
    g.D t x θ (fun u y α => -f u y α) i = -g.D t x θ f i := by
  cases i <;> simp [D,deriv.fun_neg,neg_div]

theorem D_const (g : MetricChart) (c : ℝ) (i : Axis) :
    g.D t x θ (fun _ _ _ => c) i = 0 := by cases i <;> simp [D]

include h

theorem D_a (i : Axis) :
    g.D t x θ (fun u y α => (g.jet u y α).a) i = ((g.jet t x θ).direction i).a := by
  cases i with
  | ray =>
    have ha := (h.radialP.hasDerivAt.div h.radialN.hasDerivAt h.clock.ne').deriv
    simp only [D,jet,Jet.direction,acc]
    erw [ha]
    have hL := g.pos
    have hn := h.clock
    unfold p
    field_simp
  | _ => simp [D,jet,Jet.direction]

theorem D_h (i : Axis) :
    g.D t x θ (fun u y α => (g.jet u y α).h) i = ((g.jet t x θ).direction i).h := by
  cases i with
  | ray =>
    have hd := (h.radialQ.hasDerivAt.div h.radialR.hasDerivAt h.radius.ne').deriv
    simp only [D,jet,Jet.direction]
    erw [hd]
    have hL := g.pos
    have hr := h.radius
    unfold q
    field_simp
  | _ => simp [D,jet,Jet.direction]

theorem D_c (i : Axis) :
    g.D t x θ (fun u y α => (g.jet u y α).c) i = ((g.jet t x θ).direction i).c := by
  have hr := h.radius
  have hs := h.angular
  cases i with
  | ray =>
    have hd := ((hasDerivAt_const x (cos θ/sin θ)).div h.radialR.hasDerivAt hr.ne').deriv
    simp only [D,jet,Jet.direction,q]
    erw [hd]
    field_simp
    ring
  | pol =>
    have hd := (((hasDerivAt_cos θ).div (hasDerivAt_sin θ) hs).div_const (g.r x)).deriv
    simp only [D,jet,Jet.direction]
    erw [hd]
    field_simp
  | _ => simp [D,jet,Jet.direction]

theorem D_gamma (i j k l : Axis) :
    g.D t x θ (fun u y α => (g.jet u y α).gamma j k l) i =
      ((g.jet t x θ).direction i).gamma j k l := by
  cases j <;> cases k <;> cases l <;>
    simp only [Jet.gamma,D_const,D_neg,D_a h,D_h h,D_c h]

end MetricChart

end Radial.Frame

end SymmetryOrder

end
