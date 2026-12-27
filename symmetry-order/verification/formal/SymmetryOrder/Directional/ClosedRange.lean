import SymmetryOrder.Rate.CStarScope
import Mathlib.Topology.Algebra.StarSubalgebra

noncomputable section

open Set

namespace SymmetryOrder.Directional.Response

open Prediction Rate Rate.Tomography

/-!
# What follows from norm density of a slice

A real additive positive state is not assumed continuous on the
non-self-adjoint part. Its symmetrization is norm continuous.
-/

variable {A B : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    [Ring B] [StarRing B] [Algebra ℝ B]

def twice (p : State A) (x : A) := p.ev (x+star x)

include po so

theorem contract_sa (p : State A) (x : A) (hx : IsSelfAdjoint x) :
    |p.ev x| ≤ ‖x‖ := by
  have h : x ≤ ‖x‖ • (1:A) := by
    simpa only [Algebra.algebraMap_eq_smul_one] using hx.le_algebraMap_norm_self
  have k : -(‖x‖ • (1:A)) ≤ x := by
    simpa only [Algebra.algebraMap_eq_smul_one] using hx.neg_algebraMap_norm_le_self
  obtain ⟨u,hu⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp (neg_le_iff_add_nonneg.mp k)
  obtain ⟨v,hv⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp (sub_nonneg.mpr h)
  have e := p.positive u
  have f := p.positive v
  rw [← hu,map_add,scale_sa p (star_one A),p.unit] at e
  rw [← hv,map_sub,scale_sa p (star_one A),p.unit] at f
  exact abs_le.mpr ⟨by linarith,by linarith⟩

theorem continuous (p : State A) : Continuous (twice p) := by
  have h : LipschitzWith 2 (twice p) := by
    apply LipschitzWith.of_dist_le_mul
    intro x y
    rw [Real.dist_eq,dist_eq_norm,twice,twice,← map_sub]
    rw [show x+star x-(y+star y) = (x-y)+star (x-y) by rw [star_sub]; abel]
    apply (contract_sa p _ (by rw [IsSelfAdjoint,star_add,star_star,add_comm])).trans
    apply (norm_add_le _ _).trans
    rw [norm_star]
    norm_num
    linarith
  exact h.continuous

theorem determines_of_dense (j : B →⋆ₐ[ℝ] A)
    (h : j.range.topologicalClosure = ⊤) : determines j := by
  intro p q ha x
  have sub : (j.range : Set A) ⊆ {y | twice p y = twice q y} := by
    rintro y ⟨b,rfl⟩
    let z : selfAdjoint B := ⟨b+star b,by
      change star (b+star b) = _
      rw [star_add,star_star,add_comm]⟩
    have hz := ha z
    change p.ev (j (b+star b)) = q.ev (j (b+star b)) at hz
    rw [map_add j,map_star j] at hz
    exact hz
  have hc := closure_minimal sub (isClosed_eq (continuous p) (continuous q))
  rw [← StarSubalgebra.topologicalClosure_coe,h] at hc
  have eq : twice p (x:A) = twice q (x:A) := hc StarSubalgebra.mem_top
  rw [twice,twice,show star (x:A) = x from x.property,map_add,map_add] at eq
  linarith

end SymmetryOrder.Directional.Response
