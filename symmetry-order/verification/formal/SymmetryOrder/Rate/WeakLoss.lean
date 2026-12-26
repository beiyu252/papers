import SymmetryOrder.Rate.ProbeState

noncomputable section

namespace SymmetryOrder.Rate.Test

open Prediction

/-!
# Pointwise tradeoff for weak preparations

At any nonzero amplitude the observed loss is the infimum of a
mean-square approximation error and a positive term of order t².
The pullback need not be surjective or one-to-one.
-/

variable {A B : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    (p : State A) {H : selfAdjoint A} (h : meanZero p H) (j : B →⋆ₐ[ℝ] A)

def lift (j : B →⋆ₐ[ℝ] A) (b : selfAdjoint B) : selfAdjoint A :=
  ⟨j b,show star (j (b:B)) = j b by rw [← map_star,show star (b:B) = b from b.property]⟩

def probe (h : meanZero p H) (j : B →⋆ₐ[ℝ] A) (t : ℝ) :=
  observe (restrictState (state p h t) j) (restrictState (state p h (-t)) j)

def loss (h : meanZero p H) (j : B →⋆ₐ[ℝ] A) (t : ℝ) :=
  noise p H - denominator p H t * (probe p h j t).I/(2*t^2)

def error (p : State A) (H : selfAdjoint A) (j : B →⋆ₐ[ℝ] A) (t : ℝ) (b : selfAdjoint B) :=
  noise p (lift j b-H)+t^2*extra p H (lift j b)

theorem sa_mul (r : ℝ) (X : selfAdjoint A) :
    ((r • X : selfAdjoint A) : A) = r • (X:A) := rfl

theorem scaled (t : ℝ) (X : selfAdjoint A) :
    denominator p H t*((weak p h t).trial.gain ((2*t) • X)) =
      4*t^2*(noise p H-(noise p (X-H)+t^2*extra p H X)) := by
  have hx : star (X:A) = X := X.property
  have hh : star (H:A) = H := H.property
  have a : star ((H:A)*X+(X:A)*H) = (H:A)*X+(X:A)*H := by
    rw [star_add,star_mul,star_mul,hx,hh,add_comm]
  have b : star ((X:A)*X) = (X:A)*X := by rw [star_mul,hx]
  have c : star ((H:A)*((X:A)*X)*H) = (H:A)*((X:A)*X)*H := by
    simp only [star_mul,hx,hh,mul_assoc]
  rw [score p h]
  simp only [noise,extra,sa_mul,smul_mul_assoc,mul_smul_comm,
    smul_smul,← smul_add,scale_sa p a,scale_sa p b,scale_sa p c]
  simp only [AddSubgroup.coe_sub,sub_mul,mul_sub,map_sub,map_add]
  ring

theorem observed (t : ℝ) (b : selfAdjoint B) :
    denominator p H t * (probe p h j t).trial.gain ((2*t) • b) =
    4*t^2*(noise p H-error p H j t b) := by
  have e : (probe p h j t).trial.gain ((2*t) • b) =
      (weak p h t).trial.gain ((2*t) • lift j b) := by
    refine ((realization (state p h t) (state p h (-t)) j).equal_gain ((2*t) • b)).symm.trans ?_
    apply congrArg (weak p h t).trial.gain
    apply Subtype.ext
    change j (((2*t) • b : selfAdjoint B) : B) = (((2*t) • lift j b : selfAdjoint A) : A)
    rw [sa_mul,sa_mul,map_smul]
    rfl
  rw [e,scaled]
  rfl

variable {t : ℝ} (ht : t ≠ 0)
include ht

theorem upper (b : selfAdjoint B) : loss p h j t ≤ error p H j t b := by
  have hp := pos p H t
  have e := (probe p h j t).trial.universal ((2*t) • b)
  have a := mul_le_mul_of_nonneg_left e hp.le
  rw [observed p h j t b] at a
  rw [loss,sub_le_comm,le_div_iff₀ (by positivity : 0 < 2*t^2),Experiment.I]
  linarith

theorem lower {c : ℝ} (he : ∀ b, c ≤ error p H j t b) : c ≤ loss p h j t := by
  have hp := pos p H t
  rw [loss,le_sub_comm,div_le_iff₀ (by positivity : 0 < 2*t^2),
    Experiment.I,← mul_div_assoc,div_le_iff₀ (by norm_num : (0:ℝ)<2),mul_comm (denominator _ _ _),
    ← le_div_iff₀ hp]
  apply Prediction.Trial.sym_le
  intro b _
  let a := (2*t)⁻¹ • b
  have e : (2*t) • a = b := smul_inv_smul₀ (by positivity) _
  rw [le_div_iff₀ hp,mul_comm,← e,observed]
  linarith [mul_le_mul_of_nonneg_left (he a) (sq_nonneg t)]

end SymmetryOrder.Rate.Test
