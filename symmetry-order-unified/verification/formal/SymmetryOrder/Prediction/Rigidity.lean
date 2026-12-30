import SymmetryOrder.Prediction.Spectrum

noncomputable section

open Matrix

namespace SymmetryOrder.Prediction.MatrixStates

open Kraus Probe

/-!
# Strict information loss under genuine doubly stochastic mixing

An exact tangent remainder is used instead of a strict convexity
citation. It handles zero eigenvalues without taking a limit.
-/

def slope (a x : ℝ) := 1/2 - 2*a^2/(x+a)^2

theorem tangent {a x y : ℝ} (ha : 0 < a) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    term a x - term a y - slope a y * (x-y) =
      2*a^2*(x-y)^2/((x+a)*(y+a)^2) := by
  unfold term slope
  field_simp
  ring

theorem ordered {a x y : ℝ} (ha : 0 < a) (hx : 0 ≤ x) (h : x ≤ y) :
    slope a x ≤ slope a y := by
  unfold slope
  apply sub_le_sub_left
  exact div_le_div_of_nonneg_left (by positivity) (by positivity)
    (pow_le_pow_left₀ (by positivity) (add_le_add_right h _) 2)

variable {ι : Type*} [Fintype ι]

theorem rigidity [DecidableEq ι] {a : ℝ} (ha : 0 < a) {p z : ι → ℝ} (hp : Prob p) (hz : Prob z)
    {T : Matrix ι ι ℝ} (hT : T ∈ doublyStochastic ℝ ι) (hm : T *ᵥ p = z)
    (ho : Monovary z p)
    (he : ∑ i, term a (z i) = ∑ i, term a (p i)) : p = z := by
  let d := fun i => slope a (z i)
  have hs := support hT hm d (by intro i j hij; exact ordered ha (hz.1 i) (ho hij))
  let b := fun i => term a (p i) - term a (z i) - d i * (p i-z i)
  have e (i : ι) : b i = 2*a^2*(p i-z i)^2/((p i+a)*(z i+a)^2) :=
    tangent ha (hp.1 i) (hz.1 i)
  have nn (i : ι) : 0 ≤ b i := by
    have hx := hp.1 i
    have hy := hz.1 i
    rw [e]
    positivity
  have st : ∑ i, b i = 0 := by
    apply le_antisymm _ (Finset.sum_nonneg (fun i _ => nn i))
    simp only [b,mul_sub,Finset.sum_sub_distrib,he]
    linarith
  funext i
  have h := (Finset.sum_eq_zero_iff_of_nonneg (fun j _ => nn j)).mp st i (Finset.mem_univ _)
  by_contra hn
  have hx := hp.1 i
  have hy := hz.1 i
  have hpos := sq_pos_of_ne_zero (sub_ne_zero.mpr hn)
  rw [e] at h
  exact (by positivity : 0 < 2*a^2*(p i-z i)^2/((p i+a)*(z i+a)^2)).ne h.symm

variable [DecidableEq ι] [Nonempty ι]

theorem white_zero : statistic (mixed_spectrum (ι := ι)).state = 0 := by
  rw [spectrum_value _ mixed_spectrum]
  simp [term,flatWeight]

theorem vanishing {X : Mat ι} (h : Kraus.State X) (hz : statistic h = 0) :
    HS X = HS (mixed ι) := by
  obtain ⟨p,hp⟩ := spectral h
  rw [spectrum_value h hp] at hz
  have hn (i : ι) : 0 ≤ term (flatWeight ι) (p i) := by
    have h₁ := hp.1.1 i
    have h₂ := weight_pos ι
    unfold term
    positivity
  have he : p = fun _ => flatWeight ι := by
    funext i
    have h₁ := hp.1.1 i
    have h₂ := weight_pos ι
    have e := (Finset.sum_eq_zero_iff_of_nonneg (fun j _ => hn j)).mp hz i (Finset.mem_univ _)
    by_contra hne
    have hpos := sq_pos_of_ne_zero (sub_ne_zero.mpr hne)
    exact (by unfold term; positivity : 0 < term (flatWeight ι) (p i)).ne e.symm
  rw [spectrum_hs hp,spectrum_hs mixed_spectrum,he]
  rfl

theorem purity {α : Type*} [Fintype α] (K : α → Mat ι) (tp : TP K)
    (hu : channel K 1 = 1) {X : Mat ι} (hx : Kraus.State X)
    (h : statistic (channel_state K tp hx) = statistic hx) :
    HS (channel K X) = HS X := by
  obtain ⟨p,hp⟩ := spectral hx
  obtain ⟨y,hy⟩ := spectral (channel_state K tp hx)
  obtain ⟨σ,ho⟩ := align p y
  have hz := hy.permute σ
  rw [spectrum_value _ hz,spectrum_value _ hp] at h
  rw [spectrum_hs hp,spectrum_hs hz]
  obtain ⟨h₁,V,hv,hv',ei⟩ := hp
  obtain ⟨h₂,W,hw,hw',eo⟩ := hz
  have ht := transition_doubly _ (changeBasis_tp K tp hv hw') (changeBasis_uni K hu hv' hw)
  rw [rigidity (weight_pos ι) h₁ h₂ ht (spectrum_map K hw ei eo) ho h]

end SymmetryOrder.Prediction.MatrixStates
