import Unified.Law

/-! The original rational scale scores, including purity at scale zero. -/
noncomputable section
namespace Unified
open Finset SymmetryOrderLaw Sampling
open SymmetryOrder

theorem scale_resolvent (x : ℝ) {c : ℝ} (hc : 0 < c) :
    1/(x^2 + c⁻¹) = c - c^2 * Probe.f c x := by
  unfold Probe.f
  have h : 0 < 1+c*x^2 := by positivity
  rw [show x^2+c⁻¹ = (1+c*x^2)/c by field_simp; ring]
  field_simp
  ring

variable {ι : Type} [Fintype ι] [Nonempty ι]

/-- Purity and d-1 positive scales identify all spectral multiplicities,
without an assumption of full rank or simple spectrum. -/
theorem scale_test {p q : ι → ℝ} (hp : ∀ i, 0 ≤ p i) (hq : ∀ i, 0 ≤ q i)
    (C : Finset ℝ) (size : C.card+1 = Fintype.card ι) (pos : ∀ c ∈ C, 0 < c) :
    (∀ c ∈ insert (0:ℝ) C, Probe.score c p = Probe.score c q) ↔
    ∀ a : ℝ, (univ.filter (fun i => p i = a)).card =
      (univ.filter (fun i => q i = a)).card := by
  constructor
  · intro h
    let x := fun i => (p i)^2
    let y := fun i => (q i)^2
    have hs : ∑ i, x i = ∑ i, y i := by
      simpa [Probe.score, Probe.f, x, y] using h 0 (mem_insert_self _ _)
    let Z := C.image (fun c => c⁻¹)
    have sz : Z.card + 1 = Fintype.card ι := by
      rw [show Z.card = C.card from card_image_of_injective C
        (show Function.Injective (fun c : ℝ => c⁻¹) from inv_injective), size]
    have shiftEq : poly x univ = poly y univ := by
      apply enough_shifts (fun i => sq_nonneg (p i)) (fun i => sq_nonneg (q i)) hs Z sz
      · intro z hz
        obtain ⟨c,hc,rfl⟩ := mem_image.mp hz
        exact inv_pos.mpr (pos c hc)
      · intro z hz
        obtain ⟨c,hc,rfl⟩ := mem_image.mp hz
        have he := h c (mem_insert_of_mem hc)
        unfold Probe.score at he
        simp only [fun u => scale_resolvent u (pos c hc), sum_sub_distrib, ← mul_sum, he]
    intro a
    by_cases ha : 0 ≤ a
    · have e := roots_card shiftEq (a^2)
      have eq (r : ι → ℝ) (hr : ∀ i, 0 ≤ r i) :
          (univ.filter (fun i => r i ^ 2 = a^2)) = univ.filter (fun i => r i = a) := by
        ext i
        simp only [mem_filter, mem_univ, true_and]
        exact sq_eq_sq₀ (hr i) ha
      rw [← eq p hp, ← eq q hq]
      exact e
    · have ep (i : ι) : p i ≠ a := fun he => ha (he ▸ hp i)
      have eq (i : ι) : q i ≠ a := fun he => ha (he ▸ hq i)
      simp [ep,eq]
  · intro h c _
    exact all_statistics (powers_of_multiplicity p q h) (Probe.f c)

theorem scales_iff_priors {p q : ι → ℝ} (hp : ∀ i, 0 ≤ p i) (hq : ∀ i, 0 ≤ q i)
    (np : ∑ i, p i = 1) (nq : ∑ i, q i = 1)
    (T C : Finset ℝ) (nt : T.card+1 = Fintype.card ι) (nc : C.card+1 = Fintype.card ι)
    (inside : ∀ t ∈ T, t ∈ Set.Ioo (0:ℝ) 1) (pos : ∀ c ∈ C, 0 < c) :
    (∀ c ∈ insert (0:ℝ) C, Probe.score c p = Probe.score c q) ↔
      ∀ t ∈ T, gain p t = gain q t :=
  (scale_test hp hq C nc pos).trans (finite_test hp hq np nq T nt inside).symm

end Unified
