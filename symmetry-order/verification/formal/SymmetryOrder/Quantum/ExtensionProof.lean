import SymmetryOrder.Quantum.Dilation
import SymmetryOrder.Quantum.Choi

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus.Extension

/-!
# Three readouts in any orthonormal basis, via the environment (§5.1)

This route uses a simple-spectrum transition, pure-environment
collinearity and phase absorption. Neither the multiplicative-domain
identity (32) nor the later stability estimate is needed.
-/
open Probe
variable {ι α : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι] [Fintype α]

theorem from_phases {K : α → Mat ι} {W : Mat ι} (hw : Wᴴ*W = 1)
    (h : transition (changeBasis K 1 W) = 1)
    (pure : HS (channel K (flat ι)) = HS (flat ι)) :
    conjugation (channel K) := by
  have hw' := Matrix.mul_eq_one_comm.mp hw
  have e (X : Mat ι) : channel (changeBasis K 1 W) X = Wᴴ * channel K X * W := by
    simp [changeBasis_apply]
  have hs : HS (channel (changeBasis K 1 W) (flat ι)) = HS (flat ι) := by
    rw [e,← pure]
    simpa only [conjTranspose_conjTranspose] using
      conjugation_hs Wᴴ (by simpa only [conjTranspose_conjTranspose] using hw') (channel K (flat ι))
  obtain ⟨u,hn,hc⟩ := phase_matrix h hs
  let U := W * Matrix.diagonal u
  have hu : Uᴴ * U = 1 := by
    rw [show U = W * _ from rfl,conjTranspose_mul,Matrix.mul_assoc,← Matrix.mul_assoc Wᴴ,
      hw,Matrix.one_mul,Matrix.diagonal_conjTranspose,Matrix.diagonal_mul_diagonal]
    ext i j
    by_cases h : i = j
    · subst j
      simp only [Matrix.diagonal_apply_eq,one_apply_eq,Pi.star_apply,Complex.star_def]
      rw [mul_comm,Complex.mul_conj,hn,Complex.ofReal_one]
    simp [h]
  refine ⟨U,hu,Matrix.mul_eq_one_comm.mp hu,fun X => ?_⟩
  unfold U
  rw [conjTranspose_mul]
  have h' := congrArg (fun T : Mat ι => W*T*Wᴴ) (hc X)
  dsimp only at h'
  rw [e,← Matrix.mul_assoc,← Matrix.mul_assoc,hw',Matrix.one_mul,
    Matrix.mul_assoc,hw',Matrix.mul_one] at h'
  simpa only [Matrix.mul_assoc] using h'

theorem forward {K : α → Mat ι} (tp : TP K)
    {p : ι → ℝ} (hp : Prob p) (hi : Function.Injective p)
    {c : ℝ} (hc : 0 ≤ c) (ht : c ≤ 4/3) (tests : three p c (channel K)) :
    conjugation (channel K) := by
  have hn : (Fintype.card ι : ℂ)⁻¹ ≠ 0 :=
    inv_ne_zero (Nat.cast_ne_zero.mpr Fintype.card_ne_zero)
  have h (X : Mat ι) (hx : State X) :=
    (preserved_iff hx (channel_state K tp hx) hc).mpr
  have hu := unital K tp (remove_scale K _ _ hn
    (mixed_hs hc ht (h _ mixed_spectrum.state tests.1)))
  obtain ⟨W,hw,_,_,hT⟩ := align_fixed hp hi tp hu hc ht tests.2.1
  have hf := hs_from_response K hc ht tp hu _ (h _ plus_state tests.2.2)
  exact from_phases hw hT (remove_scale K _ _ hn hf)

def testsIn (B : Mat ι) (p : ι → ℝ) (c : ℝ) (E : Mat ι → Mat ι) :=
  ∀ X, X = mixed ι ∨ X = diag p ∨ X = plus ι →
    detector c (E (B*X*Bᴴ)) = detector c (B*X*Bᴴ)

theorem any_basis {E : Mat ι → Mat ι} (cp : CPTP E)
    {B : Mat ι} (hb : Bᴴ * B = 1) {p : ι → ℝ} (hp : Prob p) (hi : Function.Injective p)
    {c : ℝ} (hc : 0 ≤ c) (ht : c ≤ 4/3) :
    testsIn B p c E ↔ conjugation E := by
  have state (X : Mat ι) (hx : X = mixed ι ∨ X = diag p ∨ X = plus ι) : State X := by
    rcases hx with rfl|rfl|rfl
    · exact mixed_spectrum.state
    · exact (spectrum_diagonal hp).state
    exact plus_state
  have rot : conjugation (fun X => B*X*Bᴴ) :=
    ⟨B,hb,Matrix.mul_eq_one_comm.mp hb,fun _ => rfl⟩
  constructor
  · obtain ⟨K,tp,rfl⟩ := representation cp
    intro tests
    have h (X : Mat ι) (hx : X = mixed ι ∨ X = diag p ∨ X = plus ι) :
        detector c (channel (changeBasis K B 1) X) = detector c X := by
      simp only [changeBasis_apply,Matrix.conjTranspose_one,Matrix.one_mul,Matrix.mul_one]
      exact (tests X hx).trans (all_of_conjugation rot X (state X hx) c hc)
    obtain ⟨U,hu,hu',hf⟩ := forward (changeBasis_tp K tp hb (W := 1) (by simp)) hp hi hc ht
      ⟨h _ (.inl rfl),h _ (.inr (.inl rfl)),h _ (.inr (.inr rfl))⟩
    have hb' := Matrix.mul_eq_one_comm.mp hb
    have hun : (U*Bᴴ)ᴴ*(U*Bᴴ) = 1 := by
      rw [conjTranspose_mul,conjTranspose_conjTranspose,Matrix.mul_assoc,
        ← Matrix.mul_assoc Uᴴ,hu,Matrix.one_mul,hb']
    refine ⟨_,hun,Matrix.mul_eq_one_comm.mp hun,fun X => ?_⟩
    have eq := hf (Bᴴ*X*B)
    rw [changeBasis_apply,conjTranspose_one,Matrix.one_mul,Matrix.mul_one,
      ← Matrix.mul_assoc,← Matrix.mul_assoc,hb',Matrix.one_mul,Matrix.mul_assoc,
      hb',Matrix.mul_one] at eq
    rw [eq,conjTranspose_mul,conjTranspose_conjTranspose]
    simp only [Matrix.mul_assoc]
  · intro he X hx
    apply all_of_conjugation he _ _ c hc
    obtain ⟨x,hx'⟩ := spectral (state X hx)
    obtain ⟨_,_,_,hy,_,_⟩ := conjugation_response hx' hb c
    exact hy.state

end Kraus.Extension

end SymmetryOrder

end
