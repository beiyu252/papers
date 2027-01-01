import Unified.SliceRepresentative

/-! Every common-level schedule with a nonrigid witness in
the trace-one Hermitian family occurs in the smaller slice. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

open Matrix SymmetryOrderLaw Contact
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]

variable {J : Type} [Fintype J]


open SymmetryOrder.Kraus (mixed)
variable {L : End ℝ (Mat I)} {A : ℝ → Mat I} {t : J → ℝ}

variable [Nonempty I]

def inSlice (a : I) (p : Slice a) : Model I := includeModel p.val

omit [Fintype J] in
theorem in_slice (a : I) (d : Follows L A) (v : AffineState A) (n : ¬ Rigid A)
    {c : ℝ} (h : ∀ j, Reading (A (t j)) c) : t ∈ restricted (inSlice a) J := by
  obtain ⟨M,dm,hm⟩ := represent d v
  let u := (v 0).1.eigenvectorUnitary
  let N := (rotate u).conj M
  have hn : (N 1).IsHermitian := by
    unfold N
    rw [rotate_generator]
    exact Matrix.isHermitian_conjTranspose_mul_mul (u : Mat I) hm
  obtain ⟨w,wd,wr⟩ := set_row a hn
  let B := rotate w ∘ rotate u ∘ A
  let K := (rotate w).conj N
  have dv : Follows K B := dynamics_equiv _ (dynamics_equiv _ dm)
  have hv : AffineState B := rotate_affine w (rotate_affine u v)
  have hk : (K 1).IsHermitian := by
    change ((rotate w).conj N 1).IsHermitian
    rw [rotate_generator]
    exact Matrix.isHermitian_conjTranspose_mul_mul (w : Mat I) hn
  have rk : ∀ j, (K 1 a j).im = 0 := by
    unfold K
    rw [rotate_generator]
    exact wr
  have diag : ∃ x, B 0 = Matrix.diagonal x := by
    refine ⟨fun i => ((v 0).1.eigenvalues i : ℂ),?_⟩
    change rotate w (rotate (v 0).1.eigenvectorUnitary (A 0)) = _
    rw [rotate_diag (v 0).1,wd]
  let p : Slice a := ⟨_,fit_slice a hv diag hk rk c⟩
  have eq : curve (inSlice a p) = B := reduced_solution dv hv c
  refine ⟨p,?_,?_⟩
  · rw [eq]
    exact fun k => n ((rotate_valid u).reflect ((rotate_valid w).reflect k))
  · rw [eq]
    intro j
    exact (rotate_valid w).read (Equiv.refl I) ((rotate_valid u).read (Equiv.refl I) (h j))

end Unified.Incidence
