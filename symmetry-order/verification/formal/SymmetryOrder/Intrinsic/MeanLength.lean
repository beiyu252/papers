import SymmetryOrder.Intrinsic.FluidPair

noncomputable section

open Real Set

namespace SymmetryOrder.Intrinsic.FluidPair

/-!
# Every mean length can be constant while the mean energy varies

The two preparations use the same comoving flat torus. The branch
label remains part of the isolated state. No exchange between
branches is involved.
-/

def branch (G k V s t : ℝ) :=
  spatialLaw G k V 1 (scale s t) (scale s t) (scale s t)
    (speed s t) (speed s t) (speed s t) 0

def mix (G k V t : ℝ) := (branch G k V 1 t + branch G k V (-1) t)/2

theorem ruler (r t : ℝ) :
    (r*scale 1 t + r*scale (-1) t)/2 = r := by unfold scale; ring

theorem velocities (t : ℝ) : (speed 1 t + speed (-1) t)/2 = 0 := by unfold speed; ring

variable {s t k G V : ℝ}

theorem branch_eq (hs : s = 1 ∨ s = -1) (ht : t ∈ window) (hk : 0 ≤ k) (G V : ℝ) :
    branch G k V s t = 3*V*scale s t*speed s t^2/(8*π*G) := by
  have p := (interval hs ht).1
  have z : diagonal (0 / scale s t^2) (0 / scale s t^2) (0 / scale s t^2) = 0 := by
    funext j
    fin_cases j <;> simp [diagonal]
  have e := friedmann hk p (show (0:ℝ)<1 by norm_num) G V 0 (speed s t)
  rw [z,div_one,zero_add,abs_of_nonneg (sq_nonneg _)] at e
  exact e

theorem mix_eq (ht : t ∈ window) (hk : 0 ≤ k) (G V : ℝ) :
    mix G k V t = 3*V*(1+t/4)^2/(8*π*G) := by
  rw [mix,branch_eq (Or.inl rfl) ht hk,branch_eq (Or.inr rfl) ht hk]
  unfold scale speed
  ring

theorem counter (hg : 0 < G) (hv : 0 < V) (hk : 0 ≤ k) :
    (∀ r t : ℝ, (r*scale 1 t + r*scale (-1) t)/2 = r) ∧
    (∀ t ∈ window, ∀ s : ℝ, s = 1 ∨ s = -1 →
      0 < density s t ∧ |pressure s t| ≤ density s t) ∧
    mix G k V 0 < mix G k V (1/2) ∧ mix G k V (1/2) = 81/64 * mix G k V 0 := by
  have a : (0:ℝ) ∈ window := by norm_num [window]
  have b : (1/2:ℝ) ∈ window := by norm_num [window]
  refine ⟨ruler,fun _ ht _ hs => dominant hs ht,?_⟩
  rw [mix_eq a hk,mix_eq b hk]
  constructor
  · apply (div_lt_div_iff_of_pos_right (by positivity)).mpr
    linarith
  ring

end SymmetryOrder.Intrinsic.FluidPair
