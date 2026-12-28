import SymmetryOrder.Intrinsic.LogShell
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

noncomputable section

open Set Real Filter Topology

namespace SymmetryOrder.Intrinsic.Spherical.Body.Line

open Directional.Berger Index
open Prediction Rate

/-!
# Physical tests on the two normal stresses

A comoving frame needs no horizon exclusion. In a frame with
radial matter transport, a causal energy current and an untrapped
sphere suffice. Neither test mentions the value of a mass.
-/

def admissible (j : Jet) :=
  0 ≤ j.b ∧ 0 ≤ j.einstein T T ∧ (j.einstein X T = 0 ∨
    (|j.u| ≤ j.b ∧ |j.einstein X T| ≤ j.einstein T T))

theorem balance {j : Jet} (z : admissible j) :
    0 ≤ j.b*j.einstein T T - j.u*j.einstein X T := by
  obtain ⟨a,r,w|⟨h,b⟩⟩ := z
  · rw [w,mul_zero,sub_zero]
    exact mul_nonneg a r
  rw [sub_nonneg]
  exact (le_abs_self _).trans (by rw [abs_mul]; exact mul_le_mul h b (abs_nonneg _) a)

variable (P : Line) {A s G : ℝ}

theorem nonnegative (h : P.along s A) (z : admissible (P.J s)) (g : 0 < G) :
    0 ≤ P.shell G A s :=
  div_nonneg (mul_nonneg (mul_nonneg h.1.le (pow_nonneg h.2.1.1.le 3)) (balance z))
    (by positivity)

theorem absent (v : Tidal.emptyOrbit (P.J s)) (G A : ℝ) :
    P.shell G A s = 0 := by
  simp only [shell,v.1,v.2.2.1,mul_zero,sub_zero,zero_div]

theorem comoving (G A : ℝ) (z : (P.J s).einstein X T = 0) :
    P.shell G A s = 4*π*A*P.R s^2*(P.R s*(P.J s).b)*
      ((P.J s).einstein T T/(8*π*G)) := by
  simp only [shell,z,mul_zero,sub_zero]
  by_cases n : G = 0
  · simp [n]
  field_simp
  ring

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

def receive (B : Experiment V) (i G A s : ℝ) :=
  let j := P.J s
  A*P.R s^3*(j.b*signed B i j+2*j.u*(j.Xu+j.b*j.u-j.h*j.b))/(2*G)

theorem decoded (B : Experiment V) {i : ℝ} (hi : 0 < i) (w : ∀ H c, gain B H c = i)
    (G A s : ℝ) : P.receive B i G A s = P.shell G A s := by
  simp only [receive,shell,volume B hi w,(P.J s).actual_values.2.2.1,Jet.momentum]
  ring

end SymmetryOrder.Intrinsic.Spherical.Body.Line

end

noncomputable section

open Set Real Filter Topology MeasureTheory

namespace SymmetryOrder.Intrinsic.Spherical.Body.Line

/-!
# Whole radial integral with no assumed spatial summability

The centre is tested using R, TR and XR. Outside a finite material
region only the orbit block of the Einstein tensor is checked.
The exterior may have a nonzero, spatially varying Weyl tensor.
-/

variable (P : Line)

def centre :=
  P.R 0 = 0 ∧ Tendsto P.R (𝓝[>] 0) (𝓝 0) ∧
  Tendsto (fun x => P.R x*(P.J x).u) (𝓝[>] 0) (𝓝 0) ∧
  Tendsto (fun x => P.R x*(P.J x).b) (𝓝[>] 0) (𝓝 1)

def surrounding (L : ℝ) := 0 < L ∧ ∀ s > L, Tidal.emptyOrbit (P.J s)

def interior (A : ℝ → ℝ) := P.centre ∧
  (∀ s > 0, P.along s (A s)) ∧ ∀ s > 0, admissible (P.J s)

def cost (A : ℝ → ℝ) (G s : ℝ) := P.shell G (A s) s

theorem origin (c : P.centre) (G : ℝ) :
    P.value G 0 = 0 ∧ ContinuousWithinAt (P.value G) (Ici 0) 0 := by
  obtain ⟨z,r,u,b⟩ := c
  have e : P.value G 0 = 0 := by simp [value,Jet.read,Jet.mass,z]
  refine ⟨e,?_⟩
  have i : Ici (0:ℝ) = insert 0 (Ioi 0) := by
    ext x
    simp only [mem_Ici,mem_insert_iff,mem_Ioi]
    constructor
    · intro h
      exact (eq_or_lt_of_le h).imp_left Eq.symm
    rintro (rfl|h)
    · exact le_rfl
    exact h.le
  rw [i,continuousWithinAt_insert_self]
  change Tendsto _ _ (𝓝 (P.value G 0))
  rw [e]
  have t := (r.mul (((u.pow 2).const_add 1).sub (b.pow 2))).div_const (2*G)
  simpa only [zero_mul,zero_div] using t

variable {A : ℝ → ℝ} {L : ℝ} (h : P.interior A) (v : P.surrounding L)
include h v

theorem outside (G : ℝ) {x y : ℝ} (a : L < x) (b : L < y) :
    P.value G x = P.value G y := by
  have z (s : ℝ) (hs : s ∈ Ioi L) : HasDerivAt (P.value G) 0 s := by
    have d := P.radial (h.2.1 s (v.1.trans hs)) G
    rw [P.absent (v.2 s hs)] at d
    exact d
  exact isOpen_Ioi.is_const_of_deriv_eq_zero (f := P.value G) (convex_Ioi L).isPreconnected
    (fun s hs => (z s hs).differentiableAt.differentiableWithinAt)
    (fun s hs => (z s hs).deriv) a b

theorem at_infinity (G : ℝ) {x : ℝ} (a : L < x) :
    Tendsto (P.value G) atTop (𝓝 (P.value G x)) :=
  tendsto_const_nhds.congr' ((eventually_gt_atTop L).mono fun _ t => P.outside h v G a t)

variable {G : ℝ} (g : 0 < G)
include g

theorem integrable : IntegrableOn (P.cost A G) (Ioi 0) :=
  integrableOn_Ioi_deriv_of_nonneg (g' := P.cost A G) (P.origin h.1 G).2
    (fun s hs => P.radial (h.2.1 s hs) G)
    (fun s hs => P.nonnegative (h.2.1 s hs) (h.2.2 s hs) g)
    (P.at_infinity h v G (show L < L+1 by linarith))

theorem total {x : ℝ} (a : L < x) :
    (∫ s in Ioi (0:ℝ), P.cost A G s) = P.value G x := by
  have d := integral_Ioi_of_hasDerivAt_of_tendsto (f' := P.cost A G) (P.origin h.1 G).2
    (fun s hs => P.radial (h.2.1 s hs) G)
    (P.integrable h v g) (P.at_infinity h v G a)
  rwa [(P.origin h.1 G).1,sub_zero] at d

end SymmetryOrder.Intrinsic.Spherical.Body.Line
