import Unified.Support
import Unified.Quadratic

/-! An extended-valued relative entropy. The two readouts of §4.2 are
identified with the finite values of the matrix trace formula. -/
noncomputable section
namespace Unified
open Matrix Finset SymmetryOrderLaw MeasureTheory
open SymmetryOrder.Kraus (mixed)
open scoped ComplexOrder

variable {ι : Type} [Fintype ι] [DecidableEq ι] {A B : Mat ι}

def supportLog (a : A.IsHermitian) : Mat ι :=
  spectralOperator a Real.log

theorem supportLog_hermitian (a : A.IsHermitian) :
    (supportLog a).IsHermitian := by
  change star (supportLog a) = supportLog a
  unfold supportLog spectralOperator
  rw [star_sum]
  apply sum_congr rfl
  intro z _
  simp [star_smul, block_star]

/-- Ordinary relative entropy with base-two logarithms, infinite if the
support condition fails. The zero extension used by supportLog does not
assign a finite answer to a forbidden pair. -/
def relativeBits (ha : State A) (hb : State B) : WithTop ℝ := by
  classical
  exact if SupportedIn A B then
    ((reading A (supportLog ha.1.isHermitian - supportLog hb.1.isHermitian) /
      Real.log 2 : ℝ) : WithTop ℝ)
    else ⊤

theorem relative_infinite_iff (ha : State A) (hb : State B) :
    relativeBits ha hb = ⊤ ↔ ¬SupportedIn A B := by
  classical
  by_cases h : SupportedIn A B <;> simp [relativeBits,h]

theorem cross_trace (A : Mat ι) (b : B.IsHermitian) :
    crossEntropy A b = -reading A (supportLog b) / Real.log 2 := by
  rw [supportLog, spectral_reading, crossEntropy]
  unfold against
  rw [← Finset.sum_neg_distrib, Finset.sum_div]
  exact Finset.sum_congr rfl fun _ _ => by ring

theorem relative_finite (ha : State A) (hb : State B) (hs : SupportedIn A B) :
    relativeBits ha hb = (orderedInfo ha.1.isHermitian hb.1.isHermitian : WithTop ℝ) := by
  classical
  rw [relativeBits, if_pos hs]
  congr 1
  rw [orderedInfo, ← cross_entropy_identity ha.1.isHermitian (show MomentMatch A A from fun _ => rfl),
    cross_trace, cross_trace]
  unfold reading
  rw [Matrix.mul_sub, trace_sub, Complex.sub_re]
  ring

theorem relative_twirl (ha : State A) (hb : State B) (m : MomentMatch A B) :
    relativeBits ha hb = ((deficit ha.1.isHermitian.eigenvalues -
      deficit hb.1.isHermitian.eigenvalues : ℝ) : WithTop ℝ) := by
  rw [relative_finite ha hb (supported_of_moments ha hb.1.isHermitian m)]
  congr 1
  have hs := twirl_sum ha.1.isHermitian hb.1.isHermitian m
  exact eq_sub_of_add_eq' hs

variable [Nonempty ι]

theorem white_eigenvalues :
    (white_state ι).1.isHermitian.eigenvalues = fun _ => weight ι := by
  obtain ⟨_,V,hv,_,e⟩ := spectral_witness (white_state ι)
  have h := congrArg (rot Vᴴ) e
  change rot Vᴴ (mixed ι) = rot Vᴴ (rot V _) at h
  have ewhite : rot Vᴴ (mixed ι) = mixed ι := by
    unfold rot mixed
    rw [mul_smul_comm,Matrix.mul_one,smul_mul_assoc,conjTranspose_conjTranspose,hv]
  rw [rot_back hv,ewhite] at h
  funext i
  have h' := congrArg (fun X : Mat ι => X i i) h
  apply Complex.ofReal_injective
  simpa [SymmetryOrder.Kraus.diag, mixed, weight] using h'.symm

theorem white_support (A : Mat ι) : SupportedIn A (mixed ι) := by
  intro x hx
  have hd : (Fintype.card ι : ℂ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  rw [mixed, smul_mulVec, one_mulVec] at hx
  have he : x = 0 := (smul_eq_zero.mp hx).resolve_left (inv_ne_zero hd)
  rw [he,mulVec_zero]

theorem relative_uniform (ha : State A) :
    relativeBits ha (white_state ι) = (deficit ha.1.isHermitian.eigenvalues : WithTop ℝ) := by
  rw [relative_finite _ _ (white_support A)]
  have hlevel := level_sum (white_state ι).1.isHermitian ha
  have c : crossEntropy A (white_state ι).1.isHermitian =
      Real.log (Fintype.card ι) / Real.log 2 := by
    calc
      _ = (Real.log (Fintype.card ι) / Real.log 2) *
          ∑ z ∈ levels (white_state ι).1.isHermitian,
            reading (block (white_state ι).1.isHermitian z) A := by
        rw [crossEntropy, against, Finset.mul_sum]
        refine Finset.sum_congr rfl fun z hz => ?_
        obtain ⟨i,_,rfl⟩ := mem_image.mp hz
        have e := congrFun (white_eigenvalues (ι := ι)) i
        simp only [e, weight, Real.log_inv, neg_neg]
      _ = _ := by rw [hlevel,mul_one]
  rw [orderedInfo, c, deficit]


/-- Equation (11), including support and the finite branch for each term. -/
theorem information_relative {G : Type} [Group G] [MeasurableSpace G] [MeasurableMul G]
    {μ : Measure G} [IsProbabilityMeasure μ] [Measure.IsMulLeftInvariant μ] {U : G → Mat ι}
    (ha : State A) (hb : State B) (avg : WeakAverage A B U μ) :
    let I := information ha (invariantScores U) entropyPrior
    SupportedIn A B ∧
      relativeBits hb (white_state ι) = (I.1 : WithTop ℝ) ∧
      relativeBits ha hb = (I.2 : WithTop ℝ) := by
  dsimp only
  rw [entropy_case ha hb avg]
  have hs := supported_of_moments ha hb.1.isHermitian avg.matching
  exact ⟨hs, relative_uniform hb, relative_finite ha hb hs⟩

theorem compact_relative {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [MeasurableSpace G] [BorelSpace G] [T2Space G] {U : G → Mat ι}
    (hu : ∀ g, (U g)ᴴ * U g = 1)
    (hm : ∀ g g', U (g*g') = U g * U g') (hc : Continuous U) (ha : State A) :
    let I := information ha (invariantScores U) entropyPrior
    let hb := (compact_average hu hm hc ha).1
    SupportedIn A (compactTwirl U A) ∧
      relativeBits hb (white_state ι) = (I.1 : WithTop ℝ) ∧
      relativeBits ha hb = (I.2 : WithTop ℝ) :=
  information_relative ha (compact_average hu hm hc ha).1 (compact_average hu hm hc ha).2

end Unified
