import SymmetryOrder.Kasner.Uniform
import SymmetryOrder.Kasner.Contrast

noncomputable section

open Real Set MeasureTheory

namespace SymmetryOrder.Kasner.Noise

/-!
# A common noisy record defeats every multiplicative guarantee

The reference, preparation pair, clock and all instrument settings
can be shared. Only the two reported gain components incur error.
-/

variable (p q : Measure Sector) [IsProbabilityMeasure p] [IsProbabilityMeasure q]
    (s : Time) (h : p ≠ q)

def fits (ε : ℝ) (u : Sector) : Prop :=
  ∀ t : Time, ∀ l ≥ 0, ∀ R ≥ 0,
    let a := signal p q l u t R
    let b := baseline (saved p q s) l (R/(t:ℝ))
    |a.1-b.1| < ε ∧ |a.2-b.2| < ε

include h

theorem fit_test {ε : ℝ} (u : Sector)
    (hu : 8*saved p q s < 3*ε*(u:ℝ)^2) : fits p q s ε u := by
  intro t l hl R hr a b
  have hi := (transfer p q s t h).2.1
  have hw := uniform u hl (div_nonneg hr t.property.le) hi
  have hb : a.1 + a.2 = b.1 + b.2 := by
    unfold b
    rw [show a = signal p q l u t R from rfl,(record p q s t h l u R).2]
    simp [baseline]
  have e : |a.2-b.2| = |a.1-b.1| := by
    rw [show a.2-b.2 = -(a.1-b.1) by linarith only [hb],abs_neg]
  rw [e,and_self]
  have h₁ : a.1 = _ := congrArg Prod.fst (record p q s t h l u R).1
  rw [h₁]
  dsimp only [b]
  rw [abs_of_nonneg hw.1]
  apply lt_of_mul_lt_mul_right _ (sq_nonneg (u:ℝ))
  exact hw.2.trans_lt (by linarith only [hu])

theorem close {ε : ℝ} (he : 0 < ε) (u : Sector)
    (hu : 8*saved p q s/(3*ε) < (u:ℝ)) : fits p q s ε u := by
  apply fit_test p q s h
  have h₂ := (div_lt_iff₀ (show 0 < 3*ε by positivity)).mp hu
  have h₃ : (u:ℝ) ≤ (u:ℝ)^2 := by nlinarith only [show 1 < (u:ℝ) from u.property]
  linarith only [h₂,mul_le_mul_of_nonneg_left h₃ he.le]

theorem indistinguishable {ε G M : ℝ} (he : 0 < ε) (hg : 0 < G) (hm : 0 < M) :
    ∃ u v : Sector, fits p q s ε u ∧ fits p q s ε v ∧
      M^2*(powers v).energy G 1 < (powers u).energy G 1 ∧
      ∀ a : ℝ, (powers u).energy G 1 > M*a ∨ a > M*(powers v).energy G 1 := by
  obtain ⟨b,hb⟩ := exists_gt (max 1 (8*saved p q s/(3*ε)))
  let u : Sector := ⟨b,lt_of_le_of_lt (le_max_left _ _) hb⟩
  have hu := lt_of_le_of_lt (le_max_right _ _) hb
  have hp := (powers u).positive_energy hg one_pos
  obtain ⟨c,hc⟩ := exists_gt (max b (M^2*common G/(powers u).energy G 1))
  have hv := lt_of_le_of_lt (le_max_left _ _) hc
  let v : Sector := ⟨c,lt_trans u.property hv⟩
  have diff : M^2*(powers v).energy G 1 < (powers u).energy G 1 := by
    have g := (div_lt_iff₀ hp).mp (lt_of_le_of_lt (le_max_right _ _) hc)
    have k := mul_lt_mul_of_pos_left (shrink v hg) (pow_pos hm 2)
    apply lt_of_mul_lt_mul_left _ (one_pos.trans v.property).le
    change M^2 * ((v:ℝ) * _) < _ at k
    change M^2*common G < (v:ℝ) * _ at g
    linarith only [k,g]
  refine ⟨u,v,close p q s h he u hu,close p q s h he v (hu.trans hv),diff,?_⟩
  intro a
  by_contra! hh
  linarith only [diff,hh.1,mul_le_mul_of_nonneg_left hh.2 hm.le]

end SymmetryOrder.Kasner.Noise
