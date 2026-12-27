import SymmetryOrder.Directional.Arrival
import Mathlib.Analysis.Calculus.MeanValue

noncomputable section

open Filter Set Topology
open scoped Interval

namespace SymmetryOrder.Directional.Response

/-!
# Isolation as vanishing port inputs

The differential equations are inequalities on pairs of experiments.
The current through all external ports is a separate term. There is
no observability or time-independence hypothesis in these inequalities.
-/

variable {I : Type*} {J : Set ℝ} {w : ℕ → ℝ} {d port : ℕ → I → ℝ → ℝ}

def Isolated (port : ℕ → I → ℝ → ℝ) (J : Set ℝ) :=
  ∀ n i, ∀ t ∈ J, port n i t = 0

structure Dynamics (J : Set ℝ) (w : ℕ → ℝ) (d port : ℕ → I → ℝ → ℝ) : Prop where
  unit : ∀ t ∈ J, ∀ n i, |d n i t| ≤ 1
  smooth : ∀ t ∈ J, ∀ n i, DifferentiableAt ℝ (d n i) t
  test : ∀ t ∈ J, ∀ n i, ∀ M : ℝ, 0 ≤ M → (∀ j, |d (n+1) j t| ≤ M) →
    |deriv (d n i) t - port n i t| ≤ w n * M

theorem forward {f : ℝ → ℝ} {s t M : ℝ} (h : s ≤ t)
    (hd : ∀ z ∈ Icc s t, DifferentiableAt ℝ f z)
    (hb : ∀ z ∈ Icc s t, |deriv f z| ≤ M) :
    |f t - f s| ≤ M * |t-s| := by
  rw [abs_of_nonneg (sub_nonneg.2 h)]
  have H := norm_image_sub_le_of_norm_deriv_le_segment'
    (f := f) (f' := deriv f) (a := s) (b := t) (C := M)
    (fun x hx => (hd x hx).hasDerivAt.hasDerivWithinAt)
    (fun x hx => (Real.norm_eq_abs _).trans_le (hb x (Ico_subset_Icc_self hx))) t (right_mem_Icc.2 h)
  rwa [Real.norm_eq_abs] at H

theorem both {f : ℝ → ℝ} {s t M : ℝ}
    (hd : ∀ z ∈ [[s,t]], DifferentiableAt ℝ f z)
    (hb : ∀ z ∈ [[s,t]], |deriv f z| ≤ M) :
    |f t - f s| ≤ M * |t-s| := by
  rcases le_total s t with h | h
  · rw [uIcc_of_le h] at hd hb
    exact forward h hd hb
  · rw [uIcc_of_ge h] at hd hb
    rw [abs_sub_comm,abs_sub_comm t s]
    exact forward h hd hb

theorem compare {a b : ℝ} (h : Dynamics [[a,b]] w d port)
    (clean : Isolated port [[a,b]]) : Estimate [[a,b]] w d where
  unit := h.unit
  localize s hs t ht n i M hm hb := by
    have sub := uIcc_subset_uIcc hs ht
    rw [mul_right_comm]
    apply both (fun x hx => h.smooth x (sub hx) n i)
    intro x hx
    have hh := h.test x (sub hx) n i M hm (hb x hx)
    rwa [clean n i x (sub hx),sub_zero] at hh

theorem unique {s t : ℝ} (r : Rates w) (time : ¬ Summable (step w))
    (h : Dynamics [[s,t]] w d port) (clean : Isolated port [[s,t]])
    (hz : Silent d s) : Silent d t :=
  propagate r (compare h clean) (Set.Subset.refl _) hz time

end SymmetryOrder.Directional.Response
