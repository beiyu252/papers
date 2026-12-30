import SymmetryOrderLaw.Conservation

/-!
Trace moments of a twirl and the two relative-entropy terms. Zero modes
are tested by an indicator before taking a logarithm on the support.
-/

namespace SymmetryOrderLaw

open Matrix Finset Polynomial

noncomputable section

variable {d : Type} [Fintype d] [DecidableEq d]

/-- Spectral expectation of f(B) in A, with one term per distinct value. -/
def against (A : Mat d) {B : Mat d} (b : B.IsHermitian) (f : ℝ → ℝ) : ℝ :=
  ∑ z ∈ univ.image b.eigenvalues, f z * reading (block b z) A

/-- The trace pairing with powers is the only input needed from averaging. -/
def MomentMatch (A B : Mat d) : Prop :=
  ∀ n : ℕ, reading (B^n) A = reading (B^n) B

theorem against_power (A : Mat d) {B : Mat d} (b : B.IsHermitian) (n : ℕ) :
    against A b (fun z => z^n) = reading (B^n) A := by
  unfold against reading
  rw [block_expansion b, Finset.sum_mul, trace_sum, Complex.re_sum]
  apply Finset.sum_congr rfl
  intro z _
  rw [smul_mul_assoc, trace_smul, smul_eq_mul, ← Complex.ofReal_pow,
    Complex.re_ofReal_mul]

theorem averaging_identity {A B : Mat d} (b : B.IsHermitian) (m : MomentMatch A B)
    (f : ℝ → ℝ) : against A b f = ∑ i, f (b.eigenvalues i) * b.eigenvalues i := by
  have hp (n : ℕ) :
      against A b (fun z => z^n) = ∑ i, (b.eigenvalues i)^n * b.eigenvalues i := by
    rw [against_power, m n]
    unfold reading
    rw [← pow_succ, trace_moment b]
    simp only [pow_succ]
  have hpoly (p : Polynomial ℝ) :
      against A b (fun z => p.eval z) =
        ∑ i, p.eval (b.eigenvalues i) * b.eigenvalues i := by
    induction p using Polynomial.induction_on' with
    | add p q u v =>
      unfold against at *
      simp only [eval_add, add_mul, Finset.sum_add_distrib, u, v]
    | monomial n c =>
      have e := congrArg (fun w : ℝ => c * w) (hp n)
      unfold against at e ⊢
      simpa only [eval_monomial, Finset.mul_sum, mul_assoc] using e
  obtain ⟨p, h⟩ := interpolate_on (univ.image b.eigenvalues) f
  calc
    _ = against A b (fun z => p.eval z) :=
      Finset.sum_congr rfl (fun z hz => by rw [← h z hz])
    _ = _ := (hpoly p).trans (Finset.sum_congr rfl (fun i _ => by
      rw [h _ (mem_image_of_mem b.eigenvalues (mem_univ i))]))

/-- No probability is lost on the kernel of the averaged state. -/
theorem kernel_weight_zero {A B : Mat d} (b : B.IsHermitian) (m : MomentMatch A B) :
    against A b (fun z => if z = 0 then 1 else 0) = 0 := by
  rw [averaging_identity b m]
  apply Finset.sum_eq_zero
  intro i _
  by_cases h : b.eigenvalues i = 0 <;> simp [h]

/-- Finite weighted average of unitary conjugates, invariant under each
conjugation used. Nonnegativity of the weights is unnecessary for this identity. -/
theorem finite_twirl {g : Type} [Fintype g] {A B : Mat d} (U : g → Mat d) (w : g → ℝ)
    (hu : ∀ i, star (U i) * U i = 1)
    (hw : ∑ i, w i = 1)
    (hinv : ∀ i, Commute B (U i))
    (havg : ∑ i, (w i : ℂ) • (U i * A * star (U i)) = B) :
    MomentMatch A B := by
  intro n
  have oneTerm (i : g) :
      (B^n * (U i * A * star (U i))).trace = (B^n * A).trace := by
    rw [← mul_assoc, ← mul_assoc, ((hinv i).pow_left n).eq, trace_mul_cycle,
      ← mul_assoc, hu, one_mul]
  have hx : (B^n * B).trace = (B^n * A).trace := by
    calc
      _ = (B^n * ∑ i, (w i : ℂ) • (U i * A * star (U i))).trace := by rw [havg]
      _ = _ := by
        rw [Finset.mul_sum, trace_sum]
        simp only [mul_smul_comm, trace_smul, smul_eq_mul, oneTerm]
        rw [← Finset.sum_mul, ← Complex.ofReal_sum, hw, Complex.ofReal_one, one_mul]
  exact congrArg Complex.re hx.symm

def crossEntropy (A : Mat d) {B : Mat d} (b : B.IsHermitian) : ℝ :=
  against A b (fun z => -Real.log z / Real.log 2)

theorem cross_entropy_identity {A B : Mat d} (b : B.IsHermitian)
    (m : MomentMatch A B) : crossEntropy A b = entropyBits b.eigenvalues := by
  unfold crossEntropy entropyBits
  rw [averaging_identity b m]
  exact Finset.sum_congr rfl (fun i _ => by ring)

def symmetricInfo {B : Mat d} (b : B.IsHermitian) : ℝ := deficit b.eigenvalues

def orderedInfo {A B : Mat d} (a : A.IsHermitian) (b : B.IsHermitian) : ℝ :=
  crossEntropy A b - entropyBits a.eigenvalues

theorem twirl_sum {A B : Mat d} (a : A.IsHermitian) (b : B.IsHermitian)
    (m : MomentMatch A B) :
    symmetricInfo b + orderedInfo a b = deficit a.eigenvalues := by
  unfold symmetricInfo orderedInfo deficit
  rw [cross_entropy_identity b m]
  ring

theorem symmetry_order_law {ρ σ : ℝ → Mat d}
    (hh : ∀ t, (ρ t).IsHermitian) (hs : ∀ t, (σ t).IsHermitian)
    (hd : Differentiable ℝ ρ) (ht : Tested ρ hh)
    (avg : ∀ t, MomentMatch (ρ t) (σ t)) (u v : ℝ) :
    symmetricInfo (hs u) + orderedInfo (hh u) (hs u) =
      symmetricInfo (hs v) + orderedInfo (hh v) (hs v) := by
  rw [twirl_sum _ _ (avg u), twirl_sum _ _ (avg v), conservation hh hd ht u v]

end

end SymmetryOrderLaw
