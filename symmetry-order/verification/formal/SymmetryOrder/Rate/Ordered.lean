import SymmetryOrder.Rate.Scope
import SymmetryOrder.Rate.Margin

noncomputable section

namespace SymmetryOrder.Rate.Tomography

open Prediction Margin

/-!
# A state-independent dynamic range for each observation

The order cone tests positivity after arbitrary algebraic filters.
It requires no Hilbert-space representation. A pair of square-root
certificates for each self-adjoint observation suffices.
-/

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]

def unit (A : Type*) [Ring A] [StarRing A] : selfAdjoint A := ⟨1,star_one A⟩

def cone (A : Type*) [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A] :
    ConvexCone ℝ (selfAdjoint A) where
  carrier := {x | ∀ p : State A, ∀ z : A, 0 ≤ p.ev (star z*(x:A)*z)}
  smul_mem' := by
    intro t ht x hx p z
    have h : star (star z*(x:A)*z) = star z*(x:A)*z := by
      rw [star_mul,star_mul,star_star,show star (x:A) = x from x.property,mul_assoc]
    rw [selfAdjoint.val_smul,mul_smul_comm,smul_mul_assoc,scale_sa p h]
    exact mul_nonneg ht.le (hx p z)
  add_mem' := by
    intro x hx y hy p z
    rw [AddSubgroup.coe_add,mul_add,add_mul,map_add]
    exact add_nonneg (hx p z) (hy p z)

def bounded (A : Type*) [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A] :=
  ∀ x : selfAdjoint A, ∃ r : ℝ, 0 ≤ r ∧ window (cone A) (unit A) x r

theorem square {x : selfAdjoint A} (a : A) (h : (x:A) = star a * a) : x ∈ cone A := by
  intro p z
  rw [h]
  simpa only [star_mul,mul_assoc] using p.positive (a*z)

theorem certified (cert : ∀ x : selfAdjoint A, ∃ (r : ℝ) (u v : A), 0 ≤ r ∧
    r • (1:A) + x = star u * u ∧ r • (1:A) - x = star v * v) : bounded A := by
  intro x
  obtain ⟨r,u,v,hr,h,k⟩ := cert x
  exact ⟨r,hr,square u h,square v k⟩

theorem constants {t : ℝ} (ht : 0 ≤ t) : t • unit A ∈ cone A := by
  intro p z
  change 0 ≤ p.ev (star z * (t • (1:A)) * z)
  rw [mul_smul_comm,mul_one,smul_mul_assoc,scale_square]
  exact mul_nonneg ht (p.positive z)

theorem order (p : State A) (h : bounded A) : UnitOrder (cone A) (unit A) where
  zero := by simpa using (constants (A := A) (le_refl (0:ℝ)))
  scalar t ht := by
    have e : 0 ≤ p.ev (star (1:A)*(t • (1:A))*1) := ht p 1
    rwa [star_one,one_mul,mul_one,scale_sa p (star_one A),p.unit,mul_one] at e
  bounded x y := by
    obtain ⟨u,hu,ux,_⟩ := h x
    obtain ⟨v,hv,vy,_⟩ := h y
    refine ⟨u+v,?_,?_⟩
    · rw [add_smul,add_comm (u • unit A),add_assoc]
      exact (cone A).add_mem (constants hv) ux
    · rw [add_smul,add_assoc]
      exact (cone A).add_mem (constants hu) vy

end SymmetryOrder.Rate.Tomography
