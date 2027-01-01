import Unified.WindowEquivalence

/-! A bounded-size test for existence of a generator. This is a
condition on all small systems of relations, not a single time table. -/
noncomputable section
namespace Unified.Relations

open Set Module SymmetryOrderLaw Window Contact
open scoped Matrix.Norms.Operator

variable {V W : Type} [AddCommGroup V] [Module ℝ V] [AddCommGroup W] [Module ℝ W]
  {T : Type} {X : T → V} {Y : T → W} {r : ℕ}

def Consistent (r : ℕ) (X : T → V) (Y : T → W) : Prop :=
  ∀ (K : Type) [Fintype K], Fintype.card K ≤ r →
    ∀ (s : K → T) (a : K → ℝ) (t : T),
      ∑ i, a i • X (s i) = X t → ∑ i, a i • Y (s i) = Y t

theorem necessary (L : V →ₗ[ℝ] W) (e : ∀ t, L (X t) = Y t) :
    Consistent r X Y := by
  intro K _ _ s a t h
  have q := congrArg L h
  simpa only [map_sum,map_smul,e] using q

theorem extend_independent {K : Type} {v : K → V} (i : LinearIndependent ℝ v) (y : K → W) :
    ∃ L : V →ₗ[ℝ] W, ∀ k, L (v k) = y k := by
  let S := Submodule.span ℝ (range v)
  obtain ⟨p,hp⟩ := S.subtype.exists_leftInverse_of_injective S.ker_subtype
  let b := Basis.span i
  refine ⟨(b.constr ℝ y).comp p,fun k => ?_⟩
  have eq : p (v k) = b k := by
    have e := LinearMap.congr_fun hp (b k)
    change p (b k).val = b k at e
    rw [show (b k).val = v k from Basis.span_apply i k] at e
    exact e
  rw [LinearMap.comp_apply,eq,Basis.constr_basis]

theorem sufficient [FiniteDimensional ℝ V]
    (h : Consistent (finrank ℝ V) X Y) : ∃ L : V →ₗ[ℝ] W, ∀ t, L (X t) = Y t := by
  classical
  obtain ⟨b,sub,eq,ind⟩ := exists_linearIndependent ℝ (range X)
  haveI := ind.finite
  letI := Fintype.ofFinite b
  choose s hs using fun i : b => sub i.2
  obtain ⟨L,hL⟩ := extend_independent ind (fun i => Y (s i))
  refine ⟨L,fun t => ?_⟩
  have mem : X t ∈ Submodule.span ℝ (range (fun i : b => i.val)) := by
    rw [Subtype.range_val,eq]
    exact Submodule.subset_span (Set.mem_range_self t)
  obtain ⟨a,c⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp mem
  have cy := h b ind.fintype_card_le_finrank s a t (by simp_rw [hs]; exact c)
  rw [← c,map_sum]
  simp only [map_smul,hL]
  exact cy

end Unified.Relations
