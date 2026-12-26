import SymmetryOrder.Quantum.TraceRepresentation

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Density

/-!
# Countable support, including finite rank without a dimension assumption

Only nonzero eigenvalues need to be enumerated. Padding with zeros
preserves all the spectral sums used in §3. The Hilbert basis itself
can be uncountable.
-/

open Resolution Levels

lemma enumerate {ι : Type*} {w : ι → ℝ} (hw : ∀ i, 0 ≤ w i) (ha : HasSum w 1) :
    ∃ ρ : State, ∀ (f : ℝ → ℝ), f 0 = 0 → ∀ r : ℝ,
      HasSum (fun i => f (w i)) r ↔ HasSum (fun n => f (ρ.p n)) r := by
  let s := Function.support w
  haveI : Countable s := ha.summable.countable_support.to_subtype
  obtain ⟨g,hg⟩ := Countable.exists_injective_nat s
  let p := Function.extend g (fun i => w i.val) (fun _ => (0:ℝ))
  have pg (i : s) : p (g i) = w i.val := hg.extend_apply _ _ _
  have po (n : ℕ) (hn : n ∉ range g) : p n = 0 := Function.extend_apply' _ _ _ hn
  have pn (n : ℕ) : 0 ≤ p n := by
    by_cases hn : n ∈ range g
    · obtain ⟨i,rfl⟩ := hn
      rw [pg]
      exact hw _
    exact le_of_eq (po n hn).symm
  have h (f : ℝ → ℝ) (hf : f 0 = 0) (r : ℝ) :
      HasSum (fun i => f (w i)) r ↔ HasSum (fun n => f (p n)) r := by
    have hs : Function.support (fun i => f (w i)) ⊆ s := by
      intro i hi hw0
      exact hi ((congrArg f hw0).trans hf)
    rw [← hasSum_subtype_iff_of_support_subset hs,← hg.hasSum_iff (f := fun n => f (p n))
      (fun n hn => (congrArg f (po n hn)).trans hf)]
    simp only [Function.comp_def,pg]
  exact ⟨⟨p,pn,(h id rfl 1).mp ha⟩,h⟩

structure Coordinates (H : Type*) [NormedAddCommGroup H] [InnerProductSpace ℂ H] where
  s : Set H
  e : HilbertBasis s ℂ H
  w : s → ℝ
  nn : ∀ i, 0 ≤ w i
  trace : HasSum w 1
  ρ : State
  sums : ∀ (f : ℝ → ℝ), f 0 = 0 → ∀ r : ℝ,
    HasSum (fun i => f (w i)) r ↔ HasSum (fun n => f (ρ.p n)) r

namespace Coordinates
variable {H J : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (d : Coordinates H)

def T := op d.e d.w
def Y (c : ℝ) := op d.e (fun i => response c (d.w i))

theorem exists_of_normalized {A : H →L[ℂ] H} (b : HilbertBasis J ℂ H)
    (hA : A.IsPositive) (tr : HasSum (fun j => inner ℂ (b j) (A (b j))) 1) :
    ∃ d : Coordinates H, A = d.T := by
  obtain ⟨s,e,w,hn,hw,h⟩ := representation b tr hA
  obtain ⟨ρ,hρ⟩ := enumerate hn hw
  exact ⟨⟨s,e,w,hn,hw,ρ,hρ⟩,h⟩

def rotate (U : H ≃ₗᵢ[ℂ] H) : Coordinates H :=
  { d with e := .ofRepr (U.symm.trans d.e.repr) }

omit [CompleteSpace H] in
lemma rotated (U : H ≃ₗᵢ[ℂ] H) : ⇑(d.rotate U).e = U ∘ d.e := rfl

end Coordinates

end Density

end SymmetryOrder

end
