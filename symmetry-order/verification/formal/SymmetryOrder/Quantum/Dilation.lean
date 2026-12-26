import SymmetryOrder.Quantum.Transition
import SymmetryOrder.Quantum.HilbertSchmidt

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus.Extension

/-!
# The isometric extension in §5.1

The first coordinate of a row labels the output. Tracing out the second
coordinate recovers the channel. We prove collinearity from a sum of
squares for the environment vectors, independently of (32).
-/

variable {ι α : Type*} [Fintype ι] [DecidableEq ι] [Fintype α]

def V (L : α → Mat ι) : Matrix (ι × α) ι ℂ := Matrix.of fun b i => L b.2 b.1 i

theorem isometry {L : α → Mat ι} (tp : TP L) : (V L)ᴴ * V L = 1 := by
  ext i j
  have e := congrArg (fun M : Mat ι => M i j) tp
  simp only [Matrix.sum_apply,Matrix.mul_apply,Matrix.conjTranspose_apply] at e
  simp only [V,Matrix.mul_apply,Matrix.conjTranspose_apply,Matrix.of_apply,Fintype.sum_prod_type]
  rw [Finset.sum_comm]
  exact e

omit [DecidableEq ι] in
theorem trace_environment (L : α → Mat ι) (X : Mat ι) (i j : ι) :
    ∑ a, (V L * X * (V L)ᴴ) (i,a) (j,a) = channel L X i j := by
  simp only [channel,Matrix.sum_apply,Matrix.mul_apply,Matrix.conjTranspose_apply,V,Matrix.of_apply]

omit [Fintype ι] in
theorem basis_image {L : α → Mat ι} (h : transition L = 1) (a : α) (i j : ι) :
    V L (i,a) j = if i = j then L a j j else 0 := by
  by_cases he : i = j
  · subst j; simp [V]
  change L a i j = _
  exact (congrArg (fun X : Mat ι => X i j) (branch_diagonal h a)).trans (by simp [he])

lemma residual_identity (x y : α → ℂ) (hx : ∑ a, Complex.normSq (x a) = 1)
    (hy : ∑ a, Complex.normSq (y a) = 1) (z : ℂ)
    (hz : z = ∑ a, x a * conj (y a)) :
    ∑ a, Complex.normSq (x a - z*y a) = 1 - Complex.normSq z := by
  have cross : ∑ a, (x a * conj (z*y a)).re = Complex.normSq z := by
    rw [← Complex.re_sum]
    have e : ∑ a, x a * conj (z*y a) = z * conj z := by
      calc
        _ = ∑ a, x a * conj (y a) * conj z := by
          apply Finset.sum_congr rfl; intro a _; rw [map_mul];ring
        _ = _ := by rw [← Finset.sum_mul,← hz]
    rw [e,Complex.mul_conj,Complex.ofReal_re]
  simp_rw [Complex.normSq_sub,Complex.normSq_mul,Finset.sum_sub_distrib,
    Finset.sum_add_distrib,← Finset.mul_sum,hx,hy,cross]
  ring

theorem action {L : α → Mat ι} (h : transition L = 1) (i j : ι) (X : Mat ι) :
    channel L X i j = (∑ a, L a i i * conj (L a j j)) * X i j := by
  rw [channel,Matrix.sum_apply,Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro a _
  conv_lhs => rw [branch_diagonal h a,Matrix.diagonal_conjTranspose]
  simp only [Matrix.mul_diagonal,Matrix.diagonal_mul,Pi.star_apply,Complex.star_def]
  ring

theorem collinear {L : α → Mat ι} (h : transition L = 1)
    (pure : HS (channel L (flat ι)) = HS (flat ι)) (k : ι) :
    ∃ u : ι → ℂ, (∀ i, Complex.normSq (u i) = 1) ∧
      ∀ i a, L a i i = u i * L a k k := by
  let Z := channel L (flat ι)
  have norm (i) : ∑ a, Complex.normSq (L a i i) = 1 := by
    change transition L i i = 1
    rw [h,one_apply_eq]
  have corr (i j) : Z i j = ∑ a, L a i i * conj (L a j j) := by
    unfold Z; rw [action h];simp [flat]
  have residual (i j) : ∑ a, Complex.normSq (L a i i - Z i j * L a j j) =
      1 - Complex.normSq (Z i j) :=
    residual_identity _ _ (norm i) (norm j) _ (corr i j)
  have le (i j) : Complex.normSq (Z i j) ≤ 1 :=
    sub_nonneg.mp ((residual i j) ▸
      (Finset.sum_nonneg (fun _ _ => Complex.normSq_nonneg _)))
  have he : size Z = size (flat ι) := congrArg Complex.re pure
  rw [entries,entries] at he
  simp only [flat,Matrix.of_apply,map_one] at he
  have eq (i j) : Complex.normSq (Z i j) = 1 := by
    have e := (Finset.sum_eq_sum_iff_of_le
      (fun i _ => Finset.sum_le_sum (fun j _ => le i j))).mp he i (Finset.mem_univ _)
    exact (Finset.sum_eq_sum_iff_of_le (fun j _ => le i j)).mp e j (Finset.mem_univ _)
  refine ⟨fun i => Z i k,fun i => eq i k,?_⟩
  intro i a
  have hz := residual i k
  rw [eq i k,sub_self] at hz
  exact sub_eq_zero.mp (Complex.normSq_eq_zero.mp
    ((Finset.sum_eq_zero_iff_of_nonneg (fun _ _ => Complex.normSq_nonneg _)).mp hz a
      (Finset.mem_univ _)))

omit [Fintype ι] in
lemma unit_column {L : α → Mat ι} (h : transition L = 1) (i : ι) :
    ∑ a, L a i i * conj (L a i i) = 1 := by
  simp only [Complex.mul_conj,← Complex.ofReal_sum]
  change ((transition L i i : ℝ) : ℂ) = 1
  rw [h,one_apply_eq,Complex.ofReal_one]

theorem basis_projector {L : α → Mat ι} (h : transition L = 1) (k : ι) :
    channel L (Matrix.single k k 1) = Matrix.single k k 1 := by
  ext i j
  rw [action h]
  by_cases e : k = i ∧ k = j
  · obtain ⟨rfl,rfl⟩ := e
    rw [unit_column h,one_mul]
  rw [Matrix.single_apply_of_ne _ _ _ _ _ e,mul_zero]

theorem phase_matrix [Nonempty ι] {L : α → Mat ι} (h : transition L = 1)
    (pure : HS (channel L (flat ι)) = HS (flat ι)) :
    ∃ u : ι → ℂ, (∀ i, Complex.normSq (u i) = 1) ∧
    ∀ X, channel L X = Matrix.diagonal u * X * (Matrix.diagonal u)ᴴ := by
  let k := Classical.arbitrary ι
  obtain ⟨u,hn,hc⟩ := collinear h pure k
  refine ⟨u,hn,fun X => ?_⟩
  ext i j
  rw [action h,Matrix.diagonal_conjTranspose,Matrix.mul_diagonal,Matrix.diagonal_mul,
    Pi.star_apply,Complex.star_def]
  have e : (∑ a, L a i i * conj (L a j j)) = u i * conj (u j) := by
    calc
      _ = (u i * conj (u j)) * ∑ a, L a k k * conj (L a k k) := by
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl; intro a _
        rw [hc i a,hc j a,map_mul];ring
      _ = _ := by rw [unit_column h,mul_one]
  rw [e];ring

end Kraus.Extension

end SymmetryOrder

end
