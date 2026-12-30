import Unified.Twirl
import Unified.Sampling

/-! End-to-end statements. The parameter t is a prior. The parameters
u and v denote physical times. No regularity of a history is used in
the finite two-snapshot criterion. -/
noncomputable section
namespace Unified
open Matrix Finset MeasureTheory SymmetryOrderLaw
open scoped ComplexOrder

theorem integral_open {f g : ℝ → ℝ} (h : ∀ t ∈ Set.Ioo (0:ℝ) 1, f t = g t) :
    (∫ t in (0:ℝ)..1, f t) = ∫ t in (0:ℝ)..1, g t := by
  simp only [intervalIntegral.integral_of_le zero_le_one, integral_Ioc_eq_integral_Ioo]
  exact setIntegral_congr_fun measurableSet_Ioo (fun t ht => h t ht)

variable {ι : Type} [Fintype ι] [Nonempty ι]

/-- Direct prior-integration identity. The point t=1 when a mode is zero
and the point t=0 do not affect a Lebesgue integral. -/
theorem prior_integral {p : ι → ℝ} (hp : ∀ i, 0 ≤ p i) (hn : ∑ i, p i = 1) :
    (∫ t in (0:ℝ)..1, gain p t / t) / Real.log 2 = deficit p := by
  rw [← bits_deficit, ← integrate_gain hp hn,
    integral_open (f := density p) (g := fun t => gain p t / t) (fun _ h => density_eq p h)]

def dilute (p : ι → ℝ) (r : ℝ) := fun i => r*p i + (1-r)*weight ι

/-- An alternative experimental design uses the original equal-prior
score on independently diluted preparations. -/
theorem dilution {p : ι → ℝ} (hp : ∀ i, 0 ≤ p i) {r : ℝ} (hr : r ∈ Set.Ioc (0:ℝ) 1) :
    gain (dilute p r) (1/2) = r/(2-r) * gain p (r/2) := by
  unfold gain
  rw [Finset.mul_sum]
  apply sum_congr rfl
  intro i _
  have hm := mix_pos (weight_pos ι) (hp i)
    (show r/2 ∈ Set.Ioo (0:ℝ) 1 from ⟨by linarith [hr.1],by linarith [hr.2]⟩)
  have h2 : 0 < 2-r := by linarith [hr.2]
  unfold atom dilute
  rw [show (1:ℝ)/2 * (r*p i+(1-r)*weight ι) + (1-1/2)*weight ι =
    r/2*p i+(1-r/2)*weight ι by ring]
  field_simp
  ring

variable [DecidableEq ι] {A B : Mat ι}

/-- Both operational components of a finite average are integrated, not
only the scalar sum. The maxima are proved in restricted_optimum. -/
theorem integrated_components {g : Type} [Fintype g] {U : g → Mat ι} {w : g → ℝ}
    (h : Average A B U w) (ha : State A) (hb : State B) :
    let a := ha.1.isHermitian
    let b := hb.1.isHermitian
    ((∫ t in (0:ℝ)..1, gain b.eigenvalues t / t) / Real.log 2 = symmetricInfo b) ∧
    ((∫ t in (0:ℝ)..1, (gain a.eigenvalues t - gain b.eigenvalues t) / t) /
      Real.log 2 = orderedInfo a b) := by
  have hq := (spectral_witness hb).1
  refine ⟨prior_integral hq.1 hq.2, ?_⟩
  have e := (components ha hb h.matching).2
  have hd : (∫ t in (0:ℝ)..1, density ha.1.isHermitian.eigenvalues t -
      density hb.1.isHermitian.eigenvalues t) =
      ∫ t in (0:ℝ)..1, (gain ha.1.isHermitian.eigenvalues t -
        gain hb.1.isHermitian.eigenvalues t) / t := by
    apply integral_open
    intro t ht
    rw [density_eq _ ht, density_eq _ ht, sub_div]
  rw [hd] at e
  exact e

theorem snapshot_iff {ρ : ℝ → Mat ι} (h : ∀ t, State (ρ t))
    (T : Finset ℝ) (size : T.card + 1 = Fintype.card ι)
    (inside : ∀ t ∈ T, t ∈ Set.Ioo (0:ℝ) 1) :
    let a := fun u => (h u).1.isHermitian
    (∀ u v, ∀ t ∈ T, gain (a u).eigenvalues t = gain (a v).eigenvalues t) ↔
      SpectrallyConstant ρ a := by
  have hp (u : ℝ) := (spectral_witness (h u)).1
  exact forall_congr' fun u => forall_congr' fun v =>
    finite_test (hp u).1 (hp v).1 (hp u).2 (hp v).2 T size inside

theorem drift_iff_samples {ρ : ℝ → Mat ι} (h : ∀ t, State (ρ t))
    (hd : Differentiable ℝ ρ) (T : Finset ℝ) (size : T.card + 1 = Fintype.card ι)
    (inside : ∀ t ∈ T, t ∈ Set.Ioo (0:ℝ) 1) :
    let a := fun u => (h u).1.isHermitian
    DriftFree ρ a ↔
      ∀ u v, ∀ t ∈ T, gain (a u).eigenvalues t = gain (a v).eigenvalues t :=
  (drift_iff_spectrum _ hd).trans (snapshot_iff h T size inside).symm

end Unified
