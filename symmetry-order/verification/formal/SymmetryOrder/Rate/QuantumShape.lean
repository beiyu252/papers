import SymmetryOrder.Rate.QuantumProbe
import SymmetryOrder.Rate.Detector

noncomputable section

namespace SymmetryOrder.Rate.QShape

open Prediction Directions

/-!
# Directional quantum rates and a fixed order of measurement

The area is filtered before the component measurements. The intrinsic
input is measured separately. A second preparation is used for the
control. No joint spectrum of the six rates is used. The extension
tests the three matrix units using polarized second moments.
-/

variable {A : Type*} [Ring A] [StarRing A]

abbrev Tensor (A : Type*) [Ring A] [StarRing A] :=
  selfAdjoint A × selfAdjoint A × selfAdjoint A

def cross : Form := (0,0,1)

def quad (X : Tensor A) :=
  (X.1:A)*X.1 - (X.2.1:A)*X.2.1 - (X.2.2:A)*X.2.2

structure Patch (A : Type*) [Ring A] [StarRing A] where
  filter : A
  intrinsic : selfAdjoint A
  time : Tensor A
  space : Tensor A

variable (p : State A) (b : A)

def linear (k : selfAdjoint A) :=
  p.ev (star b*(k:A)*b)/weight p b

def diagonal (X : Tensor A) :=
  moment p b X.1 - moment p b X.2.1 - moment p b X.2.2

def mixedForm (F : Rule) (k : selfAdjoint A) (P Q : Tensor A) :=
  F (linear p b k) 0 0 +
    F 0 unit unit*product p b P.1 Q.1 +
    F 0 saddle saddle*product p b P.2.1 Q.2.1 +
    F 0 cross cross*product p b P.2.2 Q.2.2

def calibrated (F : Rule) (s : Patch A) :=
  mixedForm p s.filter F s.intrinsic (s.time+s.space) (s.time-s.space)

def ordered (G : ℝ) (s : Patch A) :=
  p.ev (star s.filter*((s.intrinsic:A)+quad s.time-quad s.space)*s.filter)/(2*G)

def factor (s : Patch A) :=
  linear p s.filter s.intrinsic +
    diagonal p s.filter s.time - diagonal p s.filter s.space

theorem squares (X : Tensor A) :
    diagonal p b X = p.ev (star b*quad X*b)/weight p b := by
  simp only [diagonal,moment,quad,star_mul,show star (X.1:A) = X.1 from X.1.property,
    show star (X.2.1:A) = X.2.1 from X.2.1.property,
    show star (X.2.2:A) = X.2.2 from X.2.2.property,mul_sub,sub_mul,map_sub,mul_assoc,sub_div]

variable {F : Rule} {G : ℝ}

theorem split (s : Patch A) (h : Tests G (weight p s.filter) F) :
    calibrated p F s = weight p s.filter/(2*G)*factor p s := by
  simp only [calibrated,mixedForm,h.unique,unit,saddle,cross,pair,Prod.fst_add,Prod.snd_add,
    Prod.fst_sub,Prod.snd_sub,Prod.fst_zero,Prod.snd_zero,mixed,factor,diagonal]
  ring

theorem expect (s : Patch A) (hw : 0 < weight p s.filter) (h : Tests G (weight p s.filter) F) :
    calibrated p F s = ordered p G s := by
  rw [split p s h,factor,squares,squares,linear,ordered]
  conv_rhs => simp only [mul_sub,mul_add,sub_mul,add_mul,map_sub,map_add]
  by_cases hg : G = 0
  · simp [hg]
  field_simp

variable {D E C : Type*} [AddCommGroup D] [AddCommGroup E] [AddCommGroup C]
    [Module ℝ D] [Module ℝ E] [Module ℝ C] {P : Experiment D} {Q : Experiment E}
    {U : Experiment C} {z l : ℝ}

def triple (U : Experiment C) (l : ℝ) (X : Tensor A) : Form :=
  (reading p b U X.1 l,reading p b U X.2.1 l,reading p b U X.2.2 l)

def data (s : Patch A) (U : Experiment C) (l : ℝ) :=
  (weight p s.filter,linear p s.filter s.intrinsic,
    triple p s.filter U l s.time,triple p s.filter U l s.space)

def decoder (G i l : ℝ) (r : ℝ × ℝ × Form × Form) :=
  r.1/(2*G)*(r.2.1 + reduce i r.2.2.1/l^2 - reduce i r.2.2.2/l^2)

variable (L : Link P Q U) (hp : 0 < reference Q z) (hl : l ≠ 0)
include L hp hl

theorem component (X : Tensor A) :
    reduce (reference Q z) (triple p b U l X)/l^2 = diagonal p b X := by
  simp only [triple,reduce,diagonal,reading,sub_div,(mean_square U _ L hp hl).2]

theorem reconstruction (s : Patch A) (hw : 0 < weight p s.filter)
    (h : Tests G (weight p s.filter) F) :
    decoder G (reference Q z) l (data p s U l) = calibrated p F s ∧
    calibrated p F s = ordered p G s := by
  refine ⟨?_,expect p s hw h⟩
  simp only [decoder,data,component p _ L hp hl,split p s h,factor]

end SymmetryOrder.Rate.QShape
