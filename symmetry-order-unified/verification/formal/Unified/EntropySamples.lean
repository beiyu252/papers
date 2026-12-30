import Unified.Dilution

/-! A finite family of entropy-only tests recovering the spectrum.
Endpoints at r=1 can have zero eigenvalues. -/
noncomputable section
namespace Unified
open Finset SymmetryOrderLaw

variable {ι : Type} [Fintype ι] [Nonempty ι]

theorem entropy_samples {p q : ι → ℝ} (hp : ∀ i, 0 ≤ p i) (hq : ∀ i, 0 ≤ q i)
    (np : ∑ i, p i = 1) (nq : ∑ i, q i = 1)
    (R : Finset ℝ) (size : R.card+1 = Fintype.card ι)
    (inside : ∀ r ∈ R, r ∈ Set.Ioc (0:ℝ) 1) :
    (∀ r ∈ R, deficit (dilute p r) = deficit (dilute q r)) ↔
      ∀ a : ℝ, (univ.filter (fun i => p i = a)).card =
        (univ.filter (fun i => q i = a)).card := by
  constructor
  · intro equal
    let f := fun x => alongEntropy p x - alongEntropy q x
    let g := fun x => alongSlope p x - alongSlope q x
    let k := fun x => alongCurvature p x - alongCurvature q x
    have hb : f 0 = 0 := by simp [f,alongEntropy,bits,dilute]
    have hz (r : ℝ) (hr : r ∈ R) : f r = 0 := by
      dsimp only [f]
      rw [sub_eq_zero]
      exact (bits_deficit _).trans ((equal r hr).trans (bits_deficit _).symm)
    have d (x : ℝ) (hx : x ∈ Set.Ico (0:ℝ) 1) : HasDerivAt f (g x) x :=
      (slope_entropy hp hx).sub (slope_entropy hq hx)
    have d' (x : ℝ) (hx : x ∈ Set.Ico (0:ℝ) 1) : HasDerivAt g (k x) x :=
      (curvature_entropy hp hx).sub (curvature_entropy hq hx)
    obtain ⟨S,hS,hs,he⟩ := rolle_anchored inside
      (fun _ _ => ((along_continuous p).sub (along_continuous q)).continuousOn)
      (fun x hx => d x ⟨hx.1.le,hx.2⟩) hb hz
    have h0 : g 0 = 0 := by simp only [g, slope_zero np, slope_zero nq, sub_zero]
    have hc (s : ℝ) (hs' : s ∈ S) : ContinuousOn g (Set.Icc 0 s) := by
      intro y hy
      exact (d' y ⟨hy.1,hy.2.trans_lt (hs s hs').2⟩).continuousAt.continuousWithinAt
    obtain ⟨T,hT,ht,hz'⟩ := rolle_anchored
      (fun x hx => show x ∈ Set.Ioc (0:ℝ) 1 from ⟨(hs x hx).1,(hs x hx).2.le⟩)
      hc (fun x hx => d' x ⟨hx.1.le,hx.2⟩) h0 he
    apply (finite_test hp hq np nq T (by rw [hT,hS,size]) ht).mp
    intro t h
    rw [gain_curvature,gain_curvature,sub_eq_zero.mp (hz' t h)]
  · intro h r _
    have e := all_statistics (powers_of_multiplicity _ _ h)
      (fun x => (r*x+(1-r)*weight ι) * Real.log (r*x+(1-r)*weight ι))
    rw [← bits_deficit, ← bits_deficit]
    unfold bits dilute
    rw [e]

theorem equal_prior_samples {p q : ι → ℝ} (hp : ∀ i, 0 ≤ p i) (hq : ∀ i, 0 ≤ q i)
    (np : ∑ i, p i = 1) (nq : ∑ i, q i = 1)
    (R : Finset ℝ) (size : R.card+1 = Fintype.card ι)
    (inside : ∀ r ∈ R, r ∈ Set.Ioc (0:ℝ) 1) :
    (∀ r ∈ R, gain (dilute p r) (1/2) = gain (dilute q r) (1/2)) ↔
      ∀ a : ℝ, (univ.filter (fun i => p i = a)).card =
        (univ.filter (fun i => q i = a)).card := by
  let T := R.image (fun r => r/2)
  have hT : T.card+1 = Fintype.card ι := by
    have inj : Function.Injective (fun r : ℝ => r/2) := by
      intro x y h
      change x/2 = y/2 at h
      linarith
    rw [show T.card = R.card from card_image_of_injective R inj,size]
  have ht : ∀ t ∈ T, t ∈ Set.Ioo (0:ℝ) 1 := by
    intro t h
    obtain ⟨r,hr,rfl⟩ := mem_image.mp h
    exact ⟨by linarith [(inside r hr).1],by linarith [(inside r hr).2]⟩
  rw [← finite_test hp hq np nq T hT ht]
  constructor
  · intro e t h
    obtain ⟨r,hr,rfl⟩ := mem_image.mp h
    have a := inside r hr
    have eq := e r hr
    rw [dilution hp a, dilution hq a] at eq
    have hpos : 0 < r/(2-r) := div_pos a.1 (by linarith [a.2])
    exact mul_left_cancel₀ hpos.ne' eq
  · intro e r hr
    rw [dilution hp (inside r hr), dilution hq (inside r hr),
      e (r/2) (mem_image_of_mem _ hr)]

theorem diluted_equivalence {p q : ι → ℝ} (hp : ∀ i, 0 ≤ p i) (hq : ∀ i, 0 ≤ q i)
    (np : ∑ i, p i = 1) (nq : ∑ i, q i = 1)
    (R : Finset ℝ) (size : R.card+1 = Fintype.card ι)
    (inside : ∀ r ∈ R, r ∈ Set.Ioc (0:ℝ) 1) :
    (∀ r ∈ R, gain (dilute p r) (1/2) = gain (dilute q r) (1/2)) ↔
    (∀ r ∈ R, deficit (dilute p r) = deficit (dilute q r)) :=
  (equal_prior_samples hp hq np nq R size inside).trans
    (entropy_samples hp hq np nq R size inside).symm

end Unified
