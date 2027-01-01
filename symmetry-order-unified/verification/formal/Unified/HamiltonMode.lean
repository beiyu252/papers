import Unified.LinearSlab
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Pow

/-! A time-dependent canonical mode. Positivity of its potential is not
needed. The Wronskian and global Cauchy transport are derived. -/
noncomputable section
namespace Unified.Slab
open Set

abbrev Plane := ℝ × ℝ

def bracket (x y : Plane) := x.1*y.2 - x.2*y.1

def field (r k : ℝ → ℝ) (t : ℝ) : Plane →L[ℝ] Plane :=
  r t • (ContinuousLinearMap.snd ℝ ℝ ℝ).prod (0 : Plane →L[ℝ] ℝ) -
  k t • (0 : Plane →L[ℝ] ℝ).prod (ContinuousLinearMap.fst ℝ ℝ ℝ)

theorem field_at (r k : ℝ → ℝ) (t : ℝ) (x : Plane) :
    field r k t x = (r t*x.2,-k t*x.1) := by
  simp [field,Prod.smul_mk,Prod.mk_sub_mk]

def hamiltonian (r k : ℝ → ℝ) (t q p : ℝ) := (r t*p^2 + k t*q^2)/2

theorem hamilton_eq (r k : ℝ → ℝ) (t : ℝ) (x : Plane) :
    HasDerivAt (hamiltonian r k t x.1) (field r k t x).1 x.2 ∧
    HasDerivAt (fun q => hamiltonian r k t q x.2) (-(field r k t x).2) x.1 := by
  rw [field_at]
  constructor
  · convert ((((hasDerivAt_id' x.2).pow 2).const_mul (r t)).add_const
      (k t*x.1^2)).div_const 2 using 1
    ring
  · convert ((((hasDerivAt_id' x.1).pow 2).const_mul (k t)).const_add
      (r t*x.2^2)).div_const 2 using 1
    ring

variable {r k : ℝ → ℝ} {a b : ℝ}

def Mode (r k : ℝ → ℝ) (a b : ℝ) (u : ℝ → Plane) :=
  Solves (fun t => field r k t) a b u

theorem cauchy (rcont : ContinuousOn r (Icc a b)) (kcont : ContinuousOn k (Icc a b))
    (ab : a ≤ b) (x : Plane) : ∃ u, u a = x ∧ Mode r k a b u := by
  have cf : ContinuousOn (field r k) (Icc a b) :=
    (rcont.smul continuousOn_const).sub (kcont.smul continuousOn_const)
  exact linear_slab cf ab x

theorem components {u : ℝ → Plane} (hu : Mode r k a b u) {t : ℝ} (ht : t ∈ Icc a b) :
    HasDerivWithinAt (fun τ => (u τ).1) (r t*(u t).2) (Icc a b) t ∧
    HasDerivWithinAt (fun τ => (u τ).2) (-k t*(u t).1) (Icc a b) t := by
  have h := hu t ht
  dsimp only at h
  rw [field_at] at h
  exact ⟨(ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt.comp_hasDerivWithinAt t h,
    (ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt.comp_hasDerivWithinAt t h⟩

theorem wronskian {u v : ℝ → Plane} (hu : Mode r k a b u) (hv : Mode r k a b v)
    {s t : ℝ} (hs : s ∈ Icc a b) (ht : t ∈ Icc a b) :
    bracket (u t) (v t) = bracket (u s) (v s) := by
  have flat (x : ℝ) (hx : x ∈ Icc a b) :
      HasDerivWithinAt (fun τ => bracket (u τ) (v τ)) (0:ℝ) (Icc a b) x := by
    obtain ⟨p,q⟩ := components hu hx
    obtain ⟨g,h⟩ := components hv hx
    convert (p.mul h).sub (q.mul g) using 1
    ring
  have e := (convex_Icc a b).norm_image_sub_le_of_norm_hasDerivWithin_le
    (f' := fun _ => 0) flat (C := 0) (by simp) hs ht
  simpa [sub_eq_zero] using e

end Unified.Slab
