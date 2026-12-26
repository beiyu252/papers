import SymmetryOrder.Rate.Ordered
import SymmetryOrder.Rate.Dual

noncomputable section

namespace SymmetryOrder.Rate.Tomography

open Prediction Margin

/-!
# From separation on the real observable space to states on the algebra

Both extensions see only the self-adjoint part. Equality on a
slice means equality for every self-adjoint reading on that slice.
-/

variable {A B : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]

theorem extend (f : selfAdjoint A →ₗ[ℝ] ℝ) (h : f (unit A) = 1)
    (hp : ∀ x ∈ cone A, 0 ≤ f x) :
    ∃ p : State A, ∀ x : selfAdjoint A, p.ev x = f x := by
  letI : Invertible (2:ℝ) := invertibleOfNonzero (by norm_num)
  let g : A →ₗ[ℝ] ℝ := f.comp (selfAdjointPart ℝ)
  have eq (x : selfAdjoint A) : g x = f x := by
    change f (selfAdjointPart ℝ (x:A)) = _
    exact congrArg f (IsSelfAdjoint.selfAdjointPart_apply ℝ x.property)
  refine ⟨⟨g.toAddMonoidHom,(eq (unit A)).trans h,?_⟩,eq⟩
  intro x
  let y : selfAdjoint A := ⟨star x*x,IsSelfAdjoint.star_mul_self x⟩
  exact (hp y (square x rfl)).trans_eq (eq y).symm

def image (j : B →⋆ₐ[ℝ] A) : selfAdjoint B →ₗ[ℝ] selfAdjoint A where
  toFun := Test.lift j
  map_add' x y := Subtype.ext (map_add j (x:B) y)
  map_smul' t x := Subtype.ext (map_smul j t (x:B))

def agree (j : B →⋆ₐ[ℝ] A) (p q : State A) :=
  ∀ b : selfAdjoint B, p.ev (j b) = q.ev (j b)

def determines (j : B →⋆ₐ[ℝ] A) :=
  ∀ p q : State A, agree j p q → ∀ x : selfAdjoint A, p.ev x = q.ev x

def reach (j : B →⋆ₐ[ℝ] A) (x : selfAdjoint A) (r : ℝ) :=
  ∀ b : selfAdjoint B, ∀ s, window (cone A) (unit A) (x - Test.lift j b) s → r ≤ s

theorem hidden (p₀ : State A) (h : bounded A) {j : B →⋆ₐ[ℝ] A}
    {x : selfAdjoint A} {r : ℝ} (hr : 0 ≤ r) (hc : reach j x r) :
    ∃ p q : State A, agree j p q ∧ p.ev x - q.ev x = 2*r := by
  have hu : unit A ∈ LinearMap.range (image j) := ⟨unit B,Subtype.ext (map_one j)⟩
  have lower : ∀ b ∈ LinearMap.range (image j), ∀ s,
      window (cone A) (unit A) (x-b) s → r ≤ s := by
    rintro _ ⟨b,rfl⟩
    exact hc b
  obtain ⟨f,g,hf,hg,pos,same,gap⟩ := dual (order p₀ h) hu hr lower
  obtain ⟨p,hp⟩ := extend f hf (fun y hy => (pos y hy).1)
  obtain ⟨q,hq⟩ := extend g hg (fun y hy => (pos y hy).2)
  refine ⟨p,q,?_,by rwa [hp,hq]⟩
  intro b
  exact (hp (image j b)).trans ((same _ ⟨b,rfl⟩).trans (hq (image j b)).symm)

end SymmetryOrder.Rate.Tomography
