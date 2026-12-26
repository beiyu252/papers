import SymmetryOrder.Rate.Independent
import SymmetryOrder.Rate.WeakField
import SymmetryOrder.Prediction.States

noncomputable section

namespace SymmetryOrder.Rate

open Prediction

/-!
# An independent copy, and an explicit choice for ordering the radius

B is a filter, with B* B the calibrated positive radius observable.
Setting B to a scalar recovers an ordinary fixed classical radius.
Neither of the two self-adjoint rates is required to commute with
the other or with the filter. The ordering is part of the experiment.
-/

variable {A : Type*} [Ring A] [StarRing A] (p : State A) (B : A)

def weight := p.ev (star B*B)
def moment (u : selfAdjoint A) := p.ev (star ((u:A)*B)*((u:A)*B)) / weight p B

theorem second_positive (u : selfAdjoint A) : 0 ≤ moment p B u :=
  div_nonneg (p.positive _) (p.positive _)

def product (u v : selfAdjoint A) :=
  p.ev (star B*((u:A)*v+(v:A)*u)*B)/(2*weight p B)

theorem mixed (u v : selfAdjoint A) :
    product p B (u+v) (u-v) = moment p B u-moment p B v := by
  simp only [product,AddSubgroup.coe_add,AddSubgroup.coe_sub,moment,star_mul,
    show star (u:A) = u from u.property,show star (v:A) = v from v.property,
    mul_add,add_mul,mul_sub,sub_mul,map_add,map_sub,mul_assoc]
  by_cases h : weight p B = 0
  · simp [h]
  field_simp
  ring

def quantumCut (F : ℝ → ℝ → ℝ) (u v : selfAdjoint A) :=
  F 0 0+(F 1 1-F 0 0)*product p B (u+v) (u-v)

def ordered (G : ℝ) (u v : selfAdjoint A) :=
  p.ev (star B*(1+(u:A)*u-(v:A)*v)*B)/(2*G)

theorem order_eq {G : ℝ} {F : ℝ → ℝ → ℝ} (hw : 0 < weight p B)
    (h : Standard G (weight p B) F) (u v : selfAdjoint A) :
    quantumCut p B F u v = ordered p B G u v := by
  rw [quantumCut,mixed,h.unique,h.unique]
  simp only [ordered,moment,star_mul,show star (u:A) = u from u.property,
    show star (v:A) = v from v.property,mul_sub,mul_add,add_mul,sub_mul,mul_one,
    map_add,map_sub,mul_assoc]
  rw [← weight]
  by_cases hg : G = 0
  · simp [hg]
  field_simp
  ring

variable {D E C : Type*} [AddCommGroup D] [AddCommGroup E] [AddCommGroup C]
    [Module ℝ D] [Module ℝ E] [Module ℝ C] {P : Experiment D} {Q : Experiment E}
    {U : Experiment C} {G z l : ℝ}

def reading (U : Experiment C) (u : selfAdjoint A) (l : ℝ) :=
  evenMean U (second_positive p B u) l

theorem calibrated_copy (L : Link P Q U) (hp : 0 < reference Q z) (hl : l ≠ 0)
    (hw : 0 < weight p B) {F : ℝ → ℝ → ℝ} (h : Standard G (weight p B) F)
    (u v : selfAdjoint A) :
    let r := weight p B
    let i := reference Q z
    let s := reading p B U u l
    let c := reading p B U v l
    0 < s ∧ 0 < c ∧
    r/(2*G)*(1+(squared i s-squared i c)/l^2) = quantumCut p B F u v ∧
    quantumCut p B F u v = ordered p B G u v := by
  obtain ⟨h₁,e₁⟩ := mean_square U (second_positive p B u) L hp hl
  obtain ⟨h₂,e₂⟩ := mean_square U (second_positive p B v) L hp hl
  refine ⟨h₁,h₂,?_,order_eq p B hw h u v⟩
  dsimp only [reading]
  rw [sub_div,e₁,e₂,quantumCut,mixed,h.unique,h.unique]
  ring

end SymmetryOrder.Rate
