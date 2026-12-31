import Unified.PaperSamples
import Unified.PositiveReturn

/-!
Exact characterization of constant monomial exponents, and the
uniqueness of a labelled positive tuple in a lifted path component.
-/
noncomputable section
namespace Unified.Paper

open Monodromy BranchModel LogPeriods IntegralSpace Filter Topology

variable {I : Type} [Fintype I] {P : I → Curve} {a c : ℂ} {b : I → ℂ}
    {L : I → ℂ → ℂ}

theorem T37 (o : Origin P a b) (h : Element P a b L) :
    let S := periodsOf P a b
    let W := space S
    (∀ n, n ∈ S ↔ JoinedIn (totalSpace P) (a,b) (a,translate n b)) ∧
    (∀ k, ConstantProduct k L a ↔ vector k ∈ perp W) ∧
    perp W = space (exponentsOf L a) ∧
    ∃ B : Set (I → ℝ), B.Finite ∧ B ⊆ vector '' (exponentsOf L a) ∧
      LinearIndependent ℝ (Subtype.val : B → I → ℝ) ∧ Submodule.span ℝ B = perp W := by
  refine ⟨returns_iff o.good o.reg o.root,fun k => (constant_iff o h k).trans lattice.symm,
    spaces_exact o h,?_⟩
  obtain ⟨B,hb,i,l,e⟩ := finite_basis (exponentsOf L a)
  exact ⟨B,hb,i,l,e.trans (spaces_exact o h).symm⟩

theorem T38 (o : Origin P a b) (h : Element P a b L) (he : ∀ᶠ t in 𝓝 a, entropy L t = c)
    {z w : ℂ} {l m : I → ℂ}
    (p : JoinedIn (totalSpace P) (a,b) (z,l)) (q : JoinedIn (totalSpace P) (a,b) (w,m))
    {x y : I → ℝ} (hx : ∀ i, 0 < x i) (hy : ∀ i, 0 < y i)
    (rx : ∀ i, vals l i = (x i : ℂ)) (ry : ∀ i, vals m i = (y i : ℂ)) :
    ∀ i, x i = y i := positive_connected o h he p q hx hy rx ry

end Unified.Paper
