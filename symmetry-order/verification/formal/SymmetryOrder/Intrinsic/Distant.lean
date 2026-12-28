import SymmetryOrder.Intrinsic.Twins

noncomputable section

open Real

namespace SymmetryOrder.Intrinsic.Star.Distant

open Spherical Tidal Body

/-!
# No uniform absolute precision without an independent length or strength bound

The observer receives numbers for the signed section and its two
derivatives, each in a fixed absolute tolerance. The report (0,0,0)
can arise at twice the surface radius of stars of unbounded mass.
-/

def model (R : ℝ) (p : 0 < R) : Body :=
  ⟨1/(2*R^2),R,by positivity,p,by field_simp; nlinarith [sq_pos_of_pos p]⟩

def quiet (δ : ℝ) (j : Jet) := |j.round| < δ ∧ |j.dT| < δ ∧ |j.dX| < δ

variable {R : ℝ} (p : 0 < R)
include p

theorem scale : (model R p).m = R/4 := by
  change 1/(2*R^2)*R^3/2 = _
  field_simp
  norm_num

theorem values (c : ℝ) :
    let j := (model R p).outsideJet (2*R) c
    j.round = 1/(16*R^2) ∧ j.dT = 0 ∧
    j.dX = -3*(model R p).outer (2*R)/(32*R^3) := by
  have h : (model R p).R ≤ 2*R := by change R ≤ _; linarith
  obtain ⟨a,b⟩ := propagation (vacuum _ ((model R p).exterior h c).1)
  have t := ((model R p).outside_curvature h c).1
  rw [tide,scale p] at t
  dsimp only
  rw [a,b,t]
  refine ⟨?_,?_,?_⟩
  · field_simp
    norm_num
  · simp [outsideJet]
  change -3*((model R p).outer (2*R)/(2*R))*(2*(R/4/(2*R)^3)) = _
  field_simp
  ring

theorem near {δ : ℝ} (q : 1 < R) (h : 1/R < δ) (c : ℝ) :
    quiet δ ((model R p).outsideJet (2*R) c) := by
  obtain ⟨a,b,d⟩ := values p c
  have e : (model R p).R ≤ 2*R := by change R ≤ _; linarith
  obtain ⟨_,l,u,_⟩ := (model R p).outside e
  have g : 0 < (model R p).outer (2*R) := by linarith
  have neg : -3*(model R p).outer (2*R)/(32*R^3) < 0 :=
    div_neg_of_neg_of_pos (mul_neg_of_neg_of_pos (by norm_num) g) (by positivity)
  rw [quiet,a,b,d,abs_zero,abs_of_pos (by positivity : 0 < 1/(16*R^2)),
    abs_of_neg neg]
  refine ⟨lt_of_le_of_lt ?_ h,lt_trans (by positivity) h,lt_of_le_of_lt ?_ h⟩
  · field_simp
    linarith
  field_simp
  nlinarith [sq_nonneg (R-1)]

omit p in
theorem unbounded {δ : ℝ} (k : 0 < δ) (L : ℝ) :
    ∃ B : Body, L < B.mass 1 ∧ quiet δ (B.outsideJet (2*B.R) 0) ∧
      (let j := B.outsideJet (2*B.R) 0
       weigh 1 j.round j.dT j.dX = B.mass 1) := by
  obtain ⟨r,h⟩ := exists_gt (max 1 (max (4*L) (1/δ)))
  obtain ⟨a,w⟩ := max_lt_iff.mp h
  obtain ⟨b,c⟩ := max_lt_iff.mp w
  have g : 0 < r := by linarith
  have t : 1/r < δ := (div_lt_iff₀ g).mpr (by rw [mul_comm];exact (div_lt_iff₀ k).mp c)
  refine ⟨model r g,?_,near g a t 0,Twins.measured _ ?_ 0 1⟩
  · rw [mass,scale g,div_one]
    linarith
  change r ≤ 2*r
  linarith

omit p in
theorem failure {δ : ℝ} (k : 0 < δ) (f : ℝ → ℝ → ℝ → ℝ) (K : ℝ) :
    ∃ B : Body, quiet δ (B.outsideJet (2*B.R) 0) ∧ K < |B.mass 1 - f 0 0 0| := by
  obtain ⟨B,l,s,_⟩ := unbounded k (K+f 0 0 0)
  exact ⟨B,s,lt_of_lt_of_le (by linarith) (le_abs_self _)⟩

end SymmetryOrder.Intrinsic.Star.Distant
