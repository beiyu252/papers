import Unified.Integral
import SymmetryOrderLaw.FullRank
import SymmetryOrder.Prediction.Spectrum

/-! Link to the two original matrix developments, with no replacement
definitions for the two operational quantities. -/
noncomputable section
namespace Unified
open Finset Matrix SymmetryOrderLaw
open SymmetryOrder
open scoped ComplexOrder
open SymmetryOrder.Prediction.MatrixStates (statistic spectrum_value term flatWeight)

variable {ι : Type} [Fintype ι]

theorem bits_deficit (p : ι → ℝ) : bits p = deficit p := by
  unfold bits deficit entropyBits
  simp only [add_div, Finset.sum_div, neg_div, Finset.sum_neg_distrib, sub_neg_eq_add]

/-- The common template: use a single scoring function both before
and after averaging. -/
def score (f : ℝ → ℝ) (p : ι → ℝ) := ∑ i, f (p i)
def sym (f : ℝ → ℝ) (_p q : ι → ℝ) := score f q
def ord (f : ℝ → ℝ) (p q : ι → ℝ) := score f p - score f q

theorem split_sum (f : ℝ → ℝ) (p q : ι → ℝ) :
    sym f p q + ord f p q = score f p := by
  unfold sym ord
  ring

theorem split_transport {p q p' q' : ι → ℝ}
    (hm : ∀ a : ℝ, (univ.filter (fun i => p i = a)).card =
      (univ.filter (fun i => p' i = a)).card) (f : ℝ → ℝ) :
    sym f p q + ord f p q = sym f p' q' + ord f p' q' := by
  rw [split_sum, split_sum]
  exact all_statistics (powers_of_multiplicity p p' hm) f

theorem half_atom (a x : ℝ) : atom a (1/2) x = term a x := by
  unfold atom term
  rw [show 1/(2:ℝ)*x + (1-1/2)*a = (x+a)/2 by ring]
  rw [div_div_eq_mul_div, div_mul_eq_div_div]
  ring

variable [DecidableEq ι] {A B : Mat ι}

theorem spectral_witness (h : State A) :
    Kraus.Spectrum A h.1.isHermitian.eigenvalues := by
  let b := h.1.isHermitian
  have hn : ∑ i, b.eigenvalues i = 1 := by
    simpa only [pow_one, h.2] using (trace_moment b 1).symm
  exact ⟨⟨h.1.eigenvalues_nonneg,hn⟩, b.eigenvectorUnitary,
    b.eigenvectorUnitary.property.1, b.eigenvectorUnitary.property.2, b.spectral_theorem⟩

variable [Nonempty ι]

/-- Exact agreement with the optimum over all self-adjoint measurements
in the original prediction library. -/
theorem first_paper (h : State A) :
    gain h.1.isHermitian.eigenvalues (1/2) =
      statistic (spectral_witness h).state := by
  rw [spectrum_value _ (spectral_witness h)]
  simp only [gain, half_atom, flatWeight, weight]

theorem second_paper (h : State A) (b : B.IsHermitian) (m : MomentMatch A B) :
    (∫ t in (0:ℝ)..1, density h.1.isHermitian.eigenvalues t) / Real.log 2 =
      symmetricInfo b + orderedInfo h.1.isHermitian b := by
  have hp := (spectral_witness h).1
  rw [integrate_gain hp.1 hp.2, bits_deficit, twirl_sum _ _ m]

/-- The two components integrate separately. No invertibility of either
matrix, no commutation of A and B, and no dynamics are used. -/
theorem components (h : State A) (k : State B) (m : MomentMatch A B) :
    let a := h.1.isHermitian
    let b := k.1.isHermitian
    ((∫ t in (0:ℝ)..1, density b.eigenvalues t) / Real.log 2 = symmetricInfo b) ∧
    ((∫ t in (0:ℝ)..1, density a.eigenvalues t - density b.eigenvalues t) /
        Real.log 2 = orderedInfo a b) := by
  have hp := (spectral_witness h).1
  have hq := (spectral_witness k).1
  have e : (∫ t in (0:ℝ)..1, density k.1.isHermitian.eigenvalues t) /
      Real.log 2 = symmetricInfo k.1.isHermitian :=
    (integrate_gain hq.1 hq.2).trans (bits_deficit _)
  refine ⟨e, ?_⟩
  rw [intervalIntegral.integral_sub (integrable_density hp.1) (integrable_density hq.1),
    sub_div, e, second_paper h _ m, add_sub_cancel_left]

/-- Operational conservation on complete histories, from the actual-domain
minimum-overlap hypothesis. In particular, the hypothesis is not unitarity. -/
theorem unified_law {Γ : Set (ℝ → Mat ι)} {K : Set (Mat ι)} {ρ σ : ℝ → Mat ι}
    (h : HistoryData Γ K) (mem : ρ ∈ Γ)
    (rich : ∃ A ∈ K, A.PosDef) (low : MinimumApprox K)
    (hs : ∀ t, (σ t).IsHermitian) (avg : ∀ t, MomentMatch (ρ t) (σ t)) :
    let valid := fun t => h.valid _ (h.inside ρ mem t)
    let a := fun t => (valid t).1.isHermitian
    SpectrallyConstant ρ a ∧
    ∀ u v : ℝ,
      (∀ f : ℝ → ℝ, score f (a u).eigenvalues = score f (a v).eigenvalues) ∧
      (∀ t : ℝ, gain (a u).eigenvalues t = gain (a v).eigenvalues t) ∧
      statistic (spectral_witness (valid u)).state =
        statistic (spectral_witness (valid v)).state ∧
      symmetricInfo (hs u) + orderedInfo (a u) (hs u) =
        symmetricInfo (hs v) + orderedInfo (a v) (hs v) := by
  obtain ⟨sp, ent⟩ := law_from_full_rank h mem rich low hs avg
  refine ⟨sp, fun u v => ?_⟩
  have all := all_statistics (powers_of_multiplicity _ _ (sp u v))
  refine ⟨all, fun t => all (atom (weight ι) t), ?_, ent u v⟩
  rw [← first_paper (h.valid _ (h.inside ρ mem u)),
    ← first_paper (h.valid _ (h.inside ρ mem v))]
  exact all (atom (weight ι) (1/2))

end Unified
