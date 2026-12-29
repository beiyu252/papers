import TubeExperiment

/-!
# Calibrating a curvature balance by virtual force

The two pointer components are forces conjugate to nonnegative
normal and shear loads. The tests concern the norm, the tangent of
the pointer angle at fixed normal load and the infinitesimal angular
response to a displacement along the measured direction. They make
no reference to energy, a work integral or the target bias law.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Force
open Real

structure Needle where
  X : ℝ → ℝ → ℝ
  Y : ℝ → ℝ → ℝ

namespace Needle
variable (D : Needle)

def ratio (x : ℝ) := D.X x 1 / D.Y x 1
def bias := D.ratio 1 - 1
def pull (x r : ℝ) := x + r * D.X x 1
def deflect (x r : ℝ) := 1 + r * D.Y x 1

/-- Only the derivative at the unit shear setting is tested in a
displacement experiment. A force potential is not assumed. -/
structure Test : Prop where
  unit : ∀ x s, 0 ≤ x → 0 ≤ s → (D.X x s)^2+(D.Y x s)^2 = 1
  north : ∀ x s, 0 ≤ x → 0 ≤ s → 0 ≤ D.X x s
  east : ∀ x s, 0 ≤ x → 0 ≤ s → 0 ≤ D.Y x s
  tilt : ∀ x, 0 ≤ x → 0 < D.Y x 1
  responds : ∀ x, 0 < x → 0 < D.X x 1
  torque : ∀ x s, 0 ≤ x → 0 ≤ s → D.ratio x * D.Y x s = s * D.X x s
  edge : ContinuousWithinAt D.ratio (Ici 0) 0
  normal : ∀ x, 0 < x → HasDerivAt (fun r => D.X (D.pull x r) (D.deflect x r)) 0 0
  shear : ∀ x, 0 < x → HasDerivAt (fun r => D.Y (D.pull x r) (D.deflect x r)) 0 0

variable {D} (p : D.Test)
include p

theorem along {x : ℝ} (h : 0 < x) :
    HasDerivAt (fun r => D.ratio (D.pull x r)) (D.X x 1) 0 := by
  let f r := D.X (D.pull x r) (D.deflect x r)
  let g r := D.Y (D.pull x r) (D.deflect x r)
  have a : f 0 = D.X x 1 := by simp [f,pull,deflect]
  have b : g 0 = D.Y x 1 := by simp [g,pull,deflect]
  have u : 0 < g 0 := b.symm ▸ p.tilt _ h.le
  have r : HasDerivAt f 0 0 := p.normal _ h
  have s : HasDerivAt g 0 0 := p.shear _ h
  have d : HasDerivAt (D.deflect x) (D.Y x 1) 0 := by
    simpa only [one_mul] using (((hasDerivAt_id' (0:ℝ)).mul_const (D.Y x 1)).const_add 1)
  have c : Continuous (D.pull x) := by unfold pull;fun_prop
  have m := (d.mul r).div s u.ne'
  have v : (D.Y x 1*f 0 + D.deflect x 0*0) * g 0 / (g 0)^2 = D.X x 1 := by
    rw [a,b]
    have := p.tilt _ h.le
    field_simp
    ring
  simp only [mul_zero,add_zero,sub_zero] at m v
  rw [v] at m
  apply m.congr_of_eventuallyEq
  filter_upwards [c.continuousAt.eventually (lt_mem_nhds
    (show 0 < D.pull x 0 by simpa [pull] using h)),
    d.continuousAt.eventually (lt_mem_nhds (show 0 < D.deflect x 0 by simp [deflect])),
    s.continuousAt.eventually (lt_mem_nhds u)] with t w l y
  exact (eq_div_iff y.ne').mpr (p.torque _ _ w.le l.le)

theorem slope {x : ℝ} (h : 0 < x) : HasDerivAt D.ratio 1 x := by
  have t := p.responds x h
  let c z := (z-x)/D.X x 1
  have d : HasDerivAt c (1/D.X x 1) x := ((hasDerivAt_id' x).sub_const x).div_const _
  have b := along p h
  rw [show (0:ℝ) = c x by simp [c]] at b
  have u := b.comp x d
  have a : ((fun r => D.ratio (D.pull x r)) ∘ c) = D.ratio := by
    funext z
    rw [Function.comp_apply,pull]
    simp only [c,div_mul_cancel₀ _ t.ne',add_sub_cancel]
  rw [a,mul_one_div,div_self t.ne'] at u
  exact u

theorem offset {x : ℝ} (h : 0 < x) : D.ratio x - x = D.bias := by
  let f z := D.ratio z-z
  have r : ∀ y ∈ Ioi (0:ℝ), HasDerivAt f 0 y := by
    intro y a
    simpa only [sub_self] using (slope p a).sub (hasDerivAt_id' y)
  exact isOpen_Ioi.is_const_of_deriv_eq_zero isPreconnected_Ioi
    (fun y a => (r y a).differentiableAt.differentiableWithinAt)
    (fun y a => (r y a).deriv) (mem_Ioi.mpr h) (mem_Ioi.mpr zero_lt_one)

theorem origin : D.ratio 0 = D.bias := by
  have a : Tendsto (fun x => D.ratio x-x) (𝓝[>] 0) (𝓝 (D.ratio 0)) := by
    have b : Tendsto D.ratio (𝓝[>] 0) (𝓝 (D.ratio 0)) :=
      p.edge.mono Ioi_subset_Ici_self
    have e : Tendsto (fun x => x) (𝓝[>] (0:ℝ)) (𝓝 0) :=
      tendsto_id.mono_left nhdsWithin_le_nhds
    simpa only [sub_zero] using b.sub e
  exact tendsto_nhds_unique a (tendsto_const_nhds.congr' (by
    filter_upwards [self_mem_nhdsWithin] with x hx
    exact (offset p hx).symm))

theorem nonnegative : 0 ≤ D.bias := by
  rw [← origin p,ratio]
  exact div_nonneg (p.north _ _ le_rfl zero_le_one) (p.tilt _ le_rfl).le

theorem law {x : ℝ} (h : 0 ≤ x) : D.ratio x = D.bias+x := by
  rcases h.eq_or_lt with y|y
  · simpa only [← y,add_zero] using origin p
  exact sub_eq_iff_eq_add.mp (offset p y)

end Needle

def radius (k x s : ℝ) := √((k+x)^2 + s^2)

theorem positive {k x s : ℝ} (hk : 0 ≤ k) (hx : 0 ≤ x) (_hs : 0 ≤ s) (a : 0 < x+s) :
    0 < radius k x s := by
  unfold radius
  exact sqrt_pos.mpr (by
    rcases hx.eq_or_lt with b|b
    · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_pos (by linarith))
    · exact add_pos_of_pos_of_nonneg (sq_pos_of_pos (by linarith)) (sq_nonneg _))

theorem alignment {a b c d : ℝ} (u : 0 ≤ a) (v : 0 ≤ b) (w : 0 ≤ c) (r : 0 ≤ d)
    (h : c^2+d^2 = 1) (p : a*d = b*c) :
    √(a^2+b^2)*c = a ∧ √(a^2+b^2)*d = b := by
  have e : (a*c+b*d)*c = a := by
    linarith only [congrArg (fun z => a*z) h,congrArg (fun z => d*z) p]
  have f : (a*c+b*d)*d = b := by
    linarith only [congrArg (fun z => b*z) h,congrArg (fun z => c*z) p]
  have y : a^2+b^2 = (a*c+b*d)^2 := by
    linarith only [congrArg (fun z => a*z) e,congrArg (fun z => b*z) f]
  rw [y,sqrt_sq (by positivity)]
  exact ⟨e,f⟩

namespace Needle
variable {D : Needle} (p : D.Test)
include p

theorem vector {x s : ℝ} (h : 0 ≤ x) (a : 0 ≤ s) :
    radius D.bias x s * D.X x s = D.bias+x ∧
      radius D.bias x s * D.Y x s = s :=
  alignment (add_nonneg (nonnegative p) h) a (p.north x s h a) (p.east x s h a)
    (p.unit x s h a) (by rw [← law p h,p.torque x s h a])

theorem identifies {E : Needle} (r : E.Test)
    (m : D.X 1 1 = E.X 1 1) (n : D.Y 1 1 = E.Y 1 1)
    {x s : ℝ} (h : 0 ≤ x) (a : 0 ≤ s) (u : 0 < x+s) :
    D.bias = E.bias ∧ D.X x s = E.X x s ∧ D.Y x s = E.Y x s := by
  have g : D.bias = E.bias := by rw [bias,bias,ratio,ratio,m,n]
  have z := vector p h a
  rw [g] at z
  have d := (positive (nonnegative r) h a u).ne'
  have t := vector r h a
  exact ⟨g,mul_left_cancel₀ d (z.1.trans t.1.symm),
    mul_left_cancel₀ d (z.2.trans t.2.symm)⟩

end Needle

/-- A standard realizing every admissible calibration. At the
zero vector the rest direction has no effect on any stroke. -/
def standard (k : ℝ) : Needle where
  X x s := if radius k x s = 0 then 1 else (k+x)/radius k x s
  Y x s := s/radius k x s

namespace Standard
variable {k x : ℝ}

theorem unit_shear (k x : ℝ) : 0 < radius k x 1 :=
  sqrt_pos.mpr (add_pos_of_nonneg_of_pos (sq_nonneg _) (by norm_num))

theorem ratio (k x : ℝ) : (standard k).ratio x = k+x := by
  have h := unit_shear k x
  rw [Needle.ratio]
  simp only [standard,if_neg h.ne']
  field_simp

theorem fixed (k x t : ℝ) (h : 0 < 1+t/radius k x 1) :
    let D := standard k
    D.X (D.pull x t) (D.deflect x t) = D.X x 1 ∧
      D.Y (D.pull x t) (D.deflect x t) = D.Y x 1 := by
  let D := standard k
  let a := 1+t/radius k x 1
  have w := unit_shear k x
  have e : k+D.pull x t = a*(k+x) := by
    simp only [D,Needle.pull,standard,if_neg w.ne',a]
    ring
  have z : D.deflect x t = a := by
    simp only [D,Needle.deflect,standard,a]
    ring
  have r : radius k (D.pull x t) (D.deflect x t) = a*radius k x 1 := by
    unfold radius
    rw [e,z,mul_pow,one_pow,show a^2*(k+x)^2+a^2 = a^2*((k+x)^2+1) by ring,
      sqrt_mul (sq_nonneg _),sqrt_sq h.le]
  have m : 0 < a*radius k x 1 := mul_pos h w
  change D.X _ _ = _ ∧ D.Y _ _ = _
  change (if radius k (D.pull x t) (D.deflect x t) = 0 then 1 else
    (k+D.pull x t)/radius k (D.pull x t) (D.deflect x t)) =
    (if radius k x 1 = 0 then 1 else (k+x)/radius k x 1) ∧
      D.deflect x t/radius k (D.pull x t) (D.deflect x t) = 1/radius k x 1
  rw [r,e,z,if_neg m.ne',if_neg w.ne']
  have t0 : a ≠ 0 := h.ne'
  constructor <;> field_simp

theorem static (k x : ℝ) :
    ∀ᶠ t : ℝ in 𝓝 0, 0 < 1+t/radius k x 1 :=
  (show Continuous (fun t : ℝ => 1+t/radius k x 1) by fun_prop).continuousAt.eventually
    (lt_mem_nhds (by simp))

theorem test (p : 0 ≤ k) : (standard k).Test where
  unit x s _ _ := by
    simp only [standard]
    by_cases h : radius k x s = 0
    · simp [h]
    rw [if_neg h,div_pow,div_pow,← add_div,← show radius k x s ^ 2 =
      (k+x)^2 + s^2 from sq_sqrt (by positivity)]
    exact div_self (pow_ne_zero 2 h)
  north x s h _ := by
    simp only [standard]
    split
    · exact zero_le_one
    · exact div_nonneg (add_nonneg p h) (sqrt_nonneg _)
  east _ _ _ h := div_nonneg h (sqrt_nonneg _)
  tilt x _ := one_div_pos.mpr (unit_shear _ _)
  responds x h := by
    simp only [standard,if_neg (unit_shear k x).ne']
    exact div_pos (add_pos_of_nonneg_of_pos p h) (unit_shear _ _)
  torque x s _ _ := by
    rw [ratio]
    simp only [standard]
    split
    next h =>
      have a := sq_sqrt (show 0 ≤ (k+x)^2+s^2 by positivity)
      change (radius k x s)^2 = _ at a
      rw [h] at a
      have b : s = 0 := by nlinarith [sq_nonneg (k+x)]
      rw [b,zero_div,mul_zero,zero_mul]
    next => ring
  edge := (show ContinuousWithinAt (fun y => k+y) (Ici 0) 0 from
    (show Continuous (fun y => k+y) by fun_prop).continuousWithinAt).congr
    (fun y _ => ratio k y) (ratio k _)
  normal x _ := (hasDerivAt_const (0:ℝ) ((standard k).X x 1)).congr_of_eventuallyEq
    ((static k x).mono fun t h => (fixed k x t h).1)
  shear x _ := (hasDerivAt_const (0:ℝ) ((standard k).Y x 1)).congr_of_eventuallyEq
    ((static k x).mono fun t h => (fixed k x t h).2)

theorem calibration (k : ℝ) : (standard k).bias = k := by
  rw [Needle.bias,ratio,add_sub_cancel_right]

end Standard

end Force
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Force.Needle.along
#print axioms SymmetryOrder.Controller.Force.Needle.slope
#print axioms SymmetryOrder.Controller.Force.Needle.offset
#print axioms SymmetryOrder.Controller.Force.Needle.origin
#print axioms SymmetryOrder.Controller.Force.Needle.nonnegative
#print axioms SymmetryOrder.Controller.Force.Needle.law
#print axioms SymmetryOrder.Controller.Force.positive
#print axioms SymmetryOrder.Controller.Force.alignment
#print axioms SymmetryOrder.Controller.Force.Needle.vector
#print axioms SymmetryOrder.Controller.Force.Needle.identifies
#print axioms SymmetryOrder.Controller.Force.Standard.unit_shear
#print axioms SymmetryOrder.Controller.Force.Standard.ratio
#print axioms SymmetryOrder.Controller.Force.Standard.fixed
#print axioms SymmetryOrder.Controller.Force.Standard.static
#print axioms SymmetryOrder.Controller.Force.Standard.test
#print axioms SymmetryOrder.Controller.Force.Standard.calibration
