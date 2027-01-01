import Unified.QuantumComparison
import Unified.MatrixSplit
import Unified.IntrinsicTrace

/-! A slice is mapped to the algebra of covariant observables. These maps
need not be invertible. Both preparations descend from the same histories.
In the matrix case a single cyclic state supplies the canonical reference. -/
noncomputable section
namespace Unified.Cosmos
open Set MeasureTheory SymmetryOrderLaw
open scoped ENNReal ComplexOrder

variable {A B C : Type*} [Ring A] [StarRing A] [Algebra ℝ A]
  [Ring B] [StarRing B] [Algebra ℝ B] [Ring C] [StarRing C] [Algebra ℝ C]
  (ω η : Input B) (j : A →⋆ₐ[ℝ] B)

theorem input_ext {s t : Input B} (eq : s.read = t.read) : s = t := by
  cases s
  cases t
  congr

def pull (ω : Input B) (j : A →⋆ₐ[ℝ] B) : Input A where
  read := ω.read.comp j.toAlgHom.toLinearMap
  unit := by change ω.read (j 1) = 1; rw [map_one,ω.unit]
  realStar x := by change ω.read (j (star x)) = ω.read (j x); rw [map_star,ω.realStar]
  positive x := by
    change 0 ≤ ω.read (j (star x * x))
    rw [map_mul,map_star]
    exact ω.positive _

theorem pull_cyclic (cyc : Tracial η) : Tracial (pull η j) := by
  intro X Y
  change η.read (j (X*Y)) = η.read (j (Y*X))
  rw [map_mul j,map_mul j,cyc]

theorem pull_cost (x : A) :
    (quantum (pull ω j) (pull η j)).miss x = (quantum ω η).miss (j x) ∧
    (quantum (pull ω j) (pull η j)).alarm x = (quantum ω η).alarm (j x) := by
  change ω.read (j (star (1-x) * (1-x))) = ω.read (star (1-j x) * (1-j x)) ∧
    η.read (j (star (star x) * star x)) = η.read (star (star (j x)) * star (j x))
  simp only [map_mul,map_star,map_sub,map_one,and_self]

theorem pull_profile :
    profile (quantum (pull ω j) (pull η j)) univ =
      profile (quantum ω η) (Set.range j) := by
  funext t
  have h : risk (quantum (pull ω j) (pull η j)) t =
      risk (quantum ω η) t ∘ j := by
    funext x
    rw [Function.comp_apply,risk,risk,(pull_cost ω η j x).1,(pull_cost ω η j x).2]
  rw [profile,profile,bayes,bayes,h,Set.image_comp,Set.image_univ]

theorem chart_scalars : Scalars (Set.range j) :=
  fun r => ⟨r • 1,by rw [map_smul,map_one]⟩

variable [StarModule ℝ B]

theorem slice_independence {S T : Set B} (cs : Scalars S) (ct : Scalars T)
    (rs : Emulates (quantum ω η) univ (quantum ω η) S)
    (rt : Emulates (quantum ω η) univ (quantum ω η) T) :
    EqOn (profile (quantum ω η) S) (profile (quantum ω η) T) (Ioo 0 1) ∧
      ∀ ν, total (quantum ω η) S ν = total (quantum ω η) T ν := by
  have e : EqOn (profile (quantum ω η) S) (profile (quantum ω η) T) (Ioo 0 1) :=
    fun t ht => le_antisymm
      ((profile_mono (normalized ω η cs) (subset_univ _) ht).trans
        (processing (normalized ω η all_scalars) rt ht))
      ((profile_mono (normalized ω η ct) (subset_univ _) ht).trans
        (processing (normalized ω η all_scalars) rs ht))
  exact ⟨e,total_congr e⟩

theorem covariant_conservation (k : C →⋆ₐ[ℝ] B)
    (rj : Emulates (quantum ω η) univ (quantum ω η) (Set.range j))
    (rk : Emulates (quantum ω η) univ (quantum ω η) (Set.range k)) :
    EqOn (profile (quantum (pull ω j) (pull η j)) univ)
      (profile (quantum (pull ω k) (pull η k)) univ) (Ioo 0 1) ∧
    ∀ ν, total (quantum (pull ω j) (pull η j)) univ ν =
      total (quantum (pull ω k) (pull η k)) univ ν := by
  have h := (slice_independence ω η (chart_scalars j) (chart_scalars k) rj rk).1
  rw [← pull_profile,← pull_profile] at h
  exact ⟨h,total_congr h⟩

variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]
  {M N : Mat I}

omit [StarModule ℝ B] in
theorem matrix_pull (cyc : Tracial η) (h : State M) (a : Mat I →⋆ₐ[ℝ] B)
    (read : ∀ X, ω.read (a X) = reading M X) :
    quantum (pull ω a) (pull η a) = whiteErrors h := by
  have p : pull ω a = matrixInput h := by
    apply input_ext
    exact LinearMap.ext read
  have q : pull η a = matrixInput (white_state I) := by
    apply input_ext
    exact LinearMap.ext (unique_trace _ (pull_cyclic η a cyc))
  rw [p,q]
  rfl

theorem finite_charts (cyc : Tracial η) (h : State M) (k : State N)
    (a b : Mat I →⋆ₐ[ℝ] B)
    (ma : ∀ X, ω.read (a X) = reading M X) (nb : ∀ X, ω.read (b X) = reading N X)
    (ra : Emulates (quantum ω η) univ (quantum ω η) (Set.range a))
    (rb : Emulates (quantum ω η) univ (quantum ω η) (Set.range b)) :
    EqOn (gain h.1.isHermitian.eigenvalues) (gain k.1.isHermitian.eigenvalues) (Ioo 0 1) ∧
      ∀ ν : Measure ℝ, readPrior ν (gain h.1.isHermitian.eigenvalues) =
        readPrior ν (gain k.1.isHermitian.eigenvalues) := by
  have e := (covariant_conservation ω η a b ra rb).1
  rw [matrix_pull ω η cyc h a ma,matrix_pull ω η cyc k b nb] at e
  have eq : EqOn (gain h.1.isHermitian.eigenvalues) (gain k.1.isHermitian.eigenvalues)
      (Ioo 0 1) := by
    intro t ht
    rw [← matrix_profile h ht,← matrix_profile k ht,e ht]
  refine ⟨eq,fun ν => setIntegral_congr_fun measurableSet_Ioo fun t ht => ?_⟩
  rw [eq ht]

end Unified.Cosmos
