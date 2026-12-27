import SymmetryOrder.Directional.QuantumFrame

noncomputable section

namespace SymmetryOrder.Directional.Filtered

open Prediction Rate
open Axes (Six)

/-!
# What classical offsets can detect
-/

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    (ω : State A)

def idOp (A : Type*) [Ring A] [StarRing A] : selfAdjoint A := ⟨1,star_one A⟩

def shift (Y : Six (selfAdjoint A)) (c : Six ℝ) (i : Fin 6) :=
  Y i - c i • idOp A

theorem centered (a b : ℝ) (x y : selfAdjoint A)
    (h : ω.ev (x:A) = 0) (k : ω.ev (y:A) = 0) : ω.ev ((a • x + b • y : selfAdjoint A):A) = 0 := by
  change ω.ev (a • (x:A) + b • (y:A)) = _
  rw [map_add,scale_sa ω x.property,scale_sa ω y.property,h,k]
  ring

theorem displacement (u : selfAdjoint A) (c : ℝ) (h : ω.ev (u:A) = 0) :
    moment ω 1 (u - c • idOp A) = moment ω 1 u + c^2 := by
  have hx := show star (u:A) = u from u.property
  have eq : u - c • idOp A = (1:ℝ) • u + (-c) • idOp A := by rw [one_smul,neg_smul,sub_eq_add_neg]
  have e : moment ω 1 (u+idOp A) = moment ω 1 u + 1 := by
    simp only [moment,weight,idOp,star_one,one_mul,mul_one,star_add,AddSubgroup.coe_add,
      hx,add_mul,mul_add,map_add,h,ω.unit]
    ring
  have k : moment ω 1 (idOp A) = 1 := by simp [moment,weight,idOp,ω.unit]
  rw [eq,avg,k,e]
  ring

theorem offsets (Y : Six (selfAdjoint A)) (h : ∀ i, ω.ev (Y i) = 0) (c : Six ℝ) :
    second ω 1 (shift Y c) = second ω 1 Y + Axes.square c := by
  have e (i : Fin 6) := displacement ω (Y i) (c i) (h i)
  unfold second shift
  simp_rw [e]
  rw [Finset.sum_add_distrib,add_div,Axes.square]

end SymmetryOrder.Directional.Filtered
