import SymmetryOrder.Gravity.GasFromTracks

noncomputable section

open Set Real

namespace SymmetryOrder.Rate

open Radial Radial.ProperRound Radial.Kinetic

/-!
# A unique spectrally admissible zero of the squared rate

This is a theorem about the normal constraint. It need not be reached
by a given evolution, and it does not determine the expansion sign.
-/

variable {ι : Type*} [Fintype ι] (b : Gas ι)
    {G r : ℝ} {a : ℝ → ℝ}

def reserve (G r x : ℝ) := 2*G*b.forecast r x - x

theorem decreasing (hg : 0 < G) (r : ℝ) : StrictAntiOn (reserve b G r) (Ioi 0) := by
  intro x hx y _ hxy
  have he := mul_le_mul_of_nonneg_left (b.spectrum_band hx hxy.le r).2
    (by positivity : 0 ≤ 2*G)
  unfold reserve
  linarith

theorem continuous_reserve (G r : ℝ) : ContinuousOn (reserve b G r) (Ioi 0) := by
  intro x hx
  apply ContinuousAt.continuousWithinAt
  have hn : x ≠ 0 := ne_of_gt hx
  unfold reserve Gas.forecast Gas.spectrum energy
  fun_prop (disch := assumption)

theorem bracket (hg : 0 < G) (hr : b.source a G r) :
    let c := 1+(deriv a r)^2
    let u := a r * √c
    let v := a r * c
    0 < u ∧ u ≤ v ∧ 0 ≤ reserve b G r u ∧ reserve b G r v ≤ 0 := by
  have ha := hr.1
  let c := 1+(deriv a r)^2
  have hc : 1 ≤ c := by unfold c; linarith [sq_nonneg (deriv a r)]
  have hc' : 0 < c := lt_of_lt_of_le one_pos hc
  have hs : 1 ≤ √c := Real.one_le_sqrt.mpr hc
  have hs' := Real.sq_sqrt hc'.le
  have he : √c ≤ c := by nlinarith
  have hu := le_mul_of_one_le_right ha.le hs
  have hv := le_mul_of_one_le_right ha.le hc
  have em := b.information_mass (r := r) hg hr (fun _ => rfl)
  rw [equator ha,peak] at em
  have hm : 2*G*b.forecast r (a r) = a r*c := by
    rw [← em]
    dsimp [c]
    field_simp
  have l := mul_le_mul_of_nonneg_left (b.spectrum_band ha hu r).1
    (by positivity : 0 ≤ 2*G)
  rw [mul_left_comm,hm] at l
  have k : a r/(a r*√c) * (a r*c) = a r*√c := by
    field_simp
    nlinarith
  rw [k] at l
  have u := mul_le_mul_of_nonneg_left (b.spectrum_band ha hv r).2
    (by positivity : 0 ≤ 2*G)
  rw [hm] at u
  exact ⟨by positivity,mul_le_mul_of_nonneg_left he ha.le,
    sub_nonneg.mpr l,sub_nonpos.mpr u⟩

theorem gate (hg : 0 < G) (hr : b.source a G r) :
    let c := 1+(deriv a r)^2
    ∃ x ∈ Icc (a r*√c) (a r*c), 0 < x ∧ reserve b G r x = 0 ∧
      (∀ y > 0, reserve b G r y = 0 ↔ y = x) ∧
      (∀ y > 0, (∃ v : ℝ, y*(1+v^2) = 2*G*b.forecast r y) ↔ y ≤ x) := by
  obtain ⟨hu,huv,hl,hv⟩ := bracket b hg hr
  have hf := (continuous_reserve b G r).mono ((Icc_subset_Ioi_iff huv).mpr hu)
  obtain ⟨x,hx,h₀⟩ := intermediate_value_Icc' huv hf ⟨hv,hl⟩
  have hp := hu.trans_le hx.1
  have hs := decreasing b hg r
  refine ⟨x,hx,hp,h₀,?_,?_⟩
  · intro y hy
    exact ⟨fun h => hs.injOn hy hp (h.trans h₀.symm),by rintro rfl; exact h₀⟩
  · intro y hy
    constructor
    · rintro ⟨v,he⟩
      by_contra! h
      have hk := hs hp hy h
      rw [h₀,reserve,← he] at hk
      nlinarith [mul_nonneg hy.le (sq_nonneg v)]
    · intro h
      have he : 0 ≤ reserve b G r y := h₀.ge.trans (hs.antitoneOn hy hp h)
      refine ⟨√(reserve b G r y/y),?_⟩
      rw [Real.sq_sqrt (div_nonneg he hy.le),reserve]
      field_simp
      ring

end SymmetryOrder.Rate
