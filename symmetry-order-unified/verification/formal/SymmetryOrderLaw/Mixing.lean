import SymmetryOrderLaw.Approximation
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.Tactic.Abel

/-!
Derive a linear equation from convex mixing of complete histories and
single-valued derivatives on equal states. No linearity, positivity on
counterfactual inputs, or uniqueness of full trajectories is assumed.
-/

namespace SymmetryOrderLaw

open Matrix
open scoped Matrix.Norms.Operator

noncomputable section

section Graph

variable {E : Type} [AddCommGroup E] [Module ℝ E] {C : Set E} {u v : E}

def OnRay (C : Set E) (u : E) : Prop :=
  ∃ x ∈ C, ∃ r : ℝ, 0 ≤ r ∧ u = r • x

theorem OnRay.add (conv : Convex ℝ C) (hu : OnRay C u) (hv : OnRay C v) :
    OnRay C (u+v) := by
  obtain ⟨x, hx, a, ha, rfl⟩ := hu
  obtain ⟨y, hy, b, hb, rfl⟩ := hv
  by_cases hz : a+b = 0
  · have ha0 : a = 0 := by linarith
    have hb0 : b = 0 := by linarith
    exact ⟨x,hx,0,le_rfl,by rw [ha0,hb0]; simp⟩
  have hp := add_nonneg ha hb
  refine ⟨_,conv hx hy (div_nonneg ha hp) (div_nonneg hb hp)
    (by rw [← add_div, div_self hz]),a+b,hp,?_⟩
  rw [smul_add,smul_smul,smul_smul,mul_div_cancel₀ _ hz,mul_div_cancel₀ _ hz]

theorem ray_scale (hu : OnRay C u) {r : ℝ} (hr : 0 ≤ r) : OnRay C (r • u) := by
  obtain ⟨x,hx,a,ha,rfl⟩ := hu
  exact ⟨x,hx,r*a,mul_nonneg hr ha,smul_smul _ _ _⟩

theorem signed_rays (conv : Convex ℝ C) (ne : C.Nonempty) (hu : u ∈ Submodule.span ℝ C) :
    ∃ x y, OnRay C x ∧ OnRay C y ∧ u = x-y := by
  obtain ⟨c,hc⟩ := ne
  have hz : OnRay C 0 := ⟨c,hc,0,le_rfl,(zero_smul ℝ c).symm⟩
  induction hu using Submodule.span_induction with
  | mem x hx => exact ⟨x,0,⟨x,hx,1,zero_le_one,(one_smul ℝ x).symm⟩,hz,(sub_zero x).symm⟩
  | zero => exact ⟨0,0,hz,hz,(sub_zero _).symm⟩
  | add x y _ _ ih ig =>
    obtain ⟨a,b,ha,hb,rfl⟩ := ih
    obtain ⟨c,d,hc,hd,rfl⟩ := ig
    exact ⟨a+c,b+d,OnRay.add conv ha hc,OnRay.add conv hb hd,by abel⟩
  | smul r x _ ih =>
    obtain ⟨a,b,ha,hb,rfl⟩ := ih
    rcases le_total 0 r with h|h
    · exact ⟨_,_,ray_scale ha h,ray_scale hb h,smul_sub _ _ _⟩
    · exact ⟨_,_,ray_scale hb (neg_nonneg.mpr h),ray_scale ha (neg_nonneg.mpr h),
        by rw [neg_smul,neg_smul,smul_sub]; abel⟩

/-- A single-valued convex graph on a trace-one slice is induced by
a linear map. Only its restriction to the observed span is determined. -/
theorem linear_graph {G : Set (E × E)} (conv : Convex ℝ G) (ne : G.Nonempty)
    (tr : E →ₗ[ℝ] ℝ) (norm : ∀ z ∈ G, tr z.1 = 1)
    (single : ∀ z ∈ G, ∀ w ∈ G, z.1 = w.1 → z.2 = w.2) :
    ∃ L : E →ₗ[ℝ] E, ∀ z ∈ G, L z.1 = z.2 := by
  let S := Submodule.span ℝ G
  let p := (LinearMap.fst ℝ E E).comp S.subtype
  let q := (LinearMap.snd ℝ E E).comp S.subtype
  have hz (z : E × E) (h : z ∈ S) (hp : z.1 = 0) : z = 0 := by
    obtain ⟨_,_,⟨x,hx,a,_,rfl⟩,⟨y,hy,b,_,rfl⟩,rfl⟩ := signed_rays conv ne h
    change a • x.1 - b • y.1 = 0 at hp
    have e := sub_eq_zero.mp hp
    have ab := congrArg tr e
    simp only [map_smul, norm x hx, norm y hy, smul_eq_mul, mul_one] at ab
    subst b
    by_cases ha : a = 0
    · simp [ha]
    have ef : x.1 = y.1 := by
      have h1 := congrArg (a⁻¹ • ·) e
      simpa only [smul_smul,inv_mul_cancel₀ ha,one_smul] using h1
    rw [Prod.ext ef (single x hx y hy ef),sub_self]
  have hp : LinearMap.ker p = ⊥ := LinearMap.ker_eq_bot'.mpr fun z h =>
    Subtype.ext (hz z.1 z.2 h)
  obtain ⟨g,hg⟩ := p.exists_leftInverse_of_injective hp
  refine ⟨q.comp g,fun z h => ?_⟩
  let x : S := ⟨z,Submodule.subset_span h⟩
  have e : g (p x) = x := LinearMap.congr_fun hg x
  exact congrArg q e

end Graph

variable {d : Type} [Fintype d] [DecidableEq d]

/-- Γ is a family of full histories with slice set K. The last field is U.
There is no transition function in this definition. -/
structure HistoryData (Γ : Set (ℝ → Mat d)) (K : Set (Mat d)) : Prop where
  regular : ∀ γ ∈ Γ, Differentiable ℝ γ
  valid : ∀ X ∈ K, State X
  inside : ∀ γ ∈ Γ, ∀ t, γ t ∈ K
  through : ∀ X ∈ K, ∃ γ ∈ Γ, γ 0 = X
  mixing : Convex ℝ Γ
  unique : ∀ γ ∈ Γ, ∀ η ∈ Γ, ∀ t s, γ t = η s → deriv γ t = deriv η s

variable {Γ : Set (ℝ → Mat d)} {K : Set (Mat d)}

omit [DecidableEq d] in
theorem HistoryData.convex (h : HistoryData Γ K) : Convex ℝ K := by
  intro x hx y hy a b ha hb hab
  obtain ⟨γ,hγ,rfl⟩ := h.through x hx
  obtain ⟨η,hη,rfl⟩ := h.through y hy
  exact h.inside _ (h.mixing hγ hη ha hb hab) 0

theorem HistoryData.generator (h : HistoryData Γ K) (ne : Γ.Nonempty) :
    ∃ L : Mat d →ₗ[ℝ] Mat d, ∀ γ ∈ Γ, Follows L γ := by
  let f : (ℝ → Mat d) → Mat d × Mat d := fun γ => (γ 0, deriv γ 0)
  have cv : Convex ℝ (f '' Γ) := by
    rintro _ ⟨γ,hγ,rfl⟩ _ ⟨η,hη,rfl⟩ a b ha hb hab
    refine ⟨a • γ + b • η,h.mixing hγ hη ha hb hab,Prod.ext rfl ?_⟩
    have dγ := ((h.regular γ hγ 0).hasDerivAt.const_smul a)
    have dη := ((h.regular η hη 0).hasDerivAt.const_smul b)
    exact (dγ.add dη).deriv
  have tr (z) (hz : z ∈ f '' Γ) : (realTrace d).toLinearMap z.1 = 1 := by
    obtain ⟨γ,hγ,rfl⟩ := hz
    exact (h.valid _ (h.inside γ hγ 0)).2
  have uq : ∀ z ∈ f '' Γ, ∀ w ∈ f '' Γ, z.1 = w.1 → z.2 = w.2 := by
    rintro _ ⟨γ,hγ,rfl⟩ _ ⟨η,hη,rfl⟩ e
    exact h.unique γ hγ η hη 0 0 e
  obtain ⟨L,hL⟩ := linear_graph cv (ne.image f) _ tr uq
  refine ⟨L,fun γ hγ t => ?_⟩
  obtain ⟨η,hη,eq⟩ := h.through _ (h.inside γ hγ t)
  have e : L (η 0) = deriv η 0 := hL _ ⟨η,hη,rfl⟩
  rw [← eq, e, h.unique η hη γ hγ 0 t eq]
  exact (h.regular γ hγ t).hasDerivAt

end

end SymmetryOrderLaw
