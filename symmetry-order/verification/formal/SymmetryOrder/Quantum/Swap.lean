import SymmetryOrder.Quantum.Phase

noncomputable section

open Matrix
open scoped ComplexConjugate

namespace SymmetryOrder.Kraus.Swap

/-!
# One two-copy observable for both parts of a finite-group signal

The same self-adjoint involution is used for the unrotated and twirled
preparations. The residual is a difference of expectations. No operation
preparing a generally nonpositive difference of states is needed.
-/

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def W : Mat (ι × ι) :=
  Matrix.of fun i j => if j = i.swap then 1 else 0

def tensor (A B : Mat ι) : Mat (ι × ι) :=
  Matrix.of fun i j => A i.1 j.1 * B i.2 j.2

lemma permute (X : Mat (ι × ι)) (i j : ι × ι) :
    (W (ι := ι) * X) i j = X i.swap j := by
  simp [W, Matrix.mul_apply, ite_mul]

theorem observable : (W (ι := ι))ᴴ = W ∧ (W (ι := ι)) * W = 1 := by
  constructor
  · ext ⟨i,j⟩ ⟨k,l⟩
    simp [W,eq_comm (a := i),eq_comm (a := j),and_comm]
  · ext i j
    rw [permute]
    simp [W,Matrix.one_apply,eq_comm]

theorem exchange (A B : Mat ι) :
    trace (W (ι := ι) * tensor A B) = trace (A * B) := by
  simp only [trace, diag_apply, permute, tensor, of_apply, Fintype.sum_prod_type, Prod.swap]
  simp only [Matrix.mul_apply]
  exact Finset.sum_comm

def read (A B : Mat ι) := trace (W (ι := ι) * tensor A B)

variable {G : Type*} [Group G] [Fintype G] (U : G → Mat ι)

def twirl (X : Mat ι) := (Fintype.card G : ℂ)⁻¹ • ∑ g, rotate (U g) X

omit [DecidableEq ι] in
lemma fixed (hm : ∀ g h, U (g*h) = U g * U h) (X : Mat ι) (g : G) :
    rotate (U g) (twirl U X) = twirl U X := by
  unfold twirl rotate
  rw [Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_sum, Matrix.sum_mul]
  congr 1
  apply Fintype.sum_equiv (Equiv.mulLeft g)
  intro h
  simp only [show Equiv.mulLeft g h = g*h from rfl,hm,conjTranspose_mul,Matrix.mul_assoc]

lemma preserves (V A B : Mat ι) (hu : Vᴴ * V = 1) :
    trace (rotate V A * rotate V B) = trace (A * B) := by
  unfold rotate
  rw [Matrix.mul_assoc,← Matrix.mul_assoc Vᴴ,← Matrix.mul_assoc Vᴴ,
    hu,Matrix.one_mul,← Matrix.mul_assoc,trace_mul_cycle,
    ← Matrix.mul_assoc,hu,Matrix.one_mul]

theorem readings (hm : ∀ g h, U (g*h) = U g * U h)
    (hu : ∀ g, (U g)ᴴ * U g = 1) (X : Mat ι) :
    let P := twirl U X
    read X X = trace (X * X) ∧
    (Fintype.card G : ℂ)⁻¹ * ∑ g, read X (rotate (U g) X) = read X P ∧
    read X P = trace (P * P) ∧
    read X X - read X P = trace ((X-P) * (X-P)) := by
  have h (g : G) : trace (rotate (U g) X * twirl U X) = trace (X * twirl U X) := by
    simpa only [fixed U hm] using preserves (U g) X (twirl U X) (hu g)
  have hp : trace (twirl U X * twirl U X) = trace (X * twirl U X) := by
    conv_lhs => arg 1; lhs; unfold twirl
    rw [Matrix.smul_mul,Matrix.sum_mul,trace_smul,trace_sum]
    simp only [h,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,smul_eq_mul]
    rw [← mul_assoc,inv_mul_cancel₀ (by exact_mod_cast Fintype.card_ne_zero),one_mul]
  simp only [read,exchange]
  refine ⟨trivial,?_,hp.symm,?_⟩
  · rw [twirl,Matrix.mul_smul,Matrix.mul_sum,trace_smul,trace_sum,smul_eq_mul]
  · rw [Matrix.sub_mul,Matrix.mul_sub,Matrix.mul_sub,trace_sub,trace_sub,trace_sub,
      trace_mul_comm (twirl U X) X,hp,sub_self,sub_zero]

end SymmetryOrder.Kraus.Swap

namespace SymmetryOrder

/-- A reconstruction on attained readings exists precisely when it
does not depend on which state with that reading one uses. -/
theorem factor_iff {X Y Z : Type*} (I : X → Y) (E : X → Z) :
    (∃ f : Set.range I → Z, ∀ x, f ⟨I x,x,rfl⟩ = E x) ↔
    ∀ x y, I x = I y → E x = E y := by
  constructor
  · rintro ⟨f,hf⟩ x y h
    exact (hf x).symm.trans ((congrArg f (Subtype.ext h)).trans (hf y))
  · intro h
    refine ⟨fun y => E (Classical.choose y.property),fun x => ?_⟩
    exact h _ _ (Classical.choose_spec
      (show I x ∈ Set.range I from ⟨x,rfl⟩))

end SymmetryOrder

end
