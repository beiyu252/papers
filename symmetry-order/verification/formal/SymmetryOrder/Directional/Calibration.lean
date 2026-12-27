import SymmetryOrder.Directional.Gains
import SymmetryOrder.Directional.Reflection
import SymmetryOrder.Prediction.Analyzer
import SymmetryOrder.Rate.Observables

noncomputable section

open Real

namespace SymmetryOrder.Directional.Axes

open Rate Prediction

/-!
# One earlier sum replaces exactly one later symmetry measurement

The adverse contrasts are achieved by states of a four-point system.
The lower bound permits arbitrary *fixed* offsets and an arbitrary
decoder. The upper bound uses a single extra negative offset.
-/

def realized (i : ℝ) : Prop :=
  ∃ p q : State Analyzer.Quad, (observe p q).I = i

theorem possible : realized (1/4) ∧ realized (1/2) := by
  have h (u : ℝ) (hu : |u| ≤ 1) : realized ((1+u^2)/4) := by
    have hp : |(1:ℝ)| ≤ 1 := by norm_num
    have hq : |(-1:ℝ)| ≤ 1 := by norm_num
    have hv : |-u| ≤ 1 := by rwa [abs_neg]
    refine ⟨Analyzer.prep hp hu,Analyzer.prep hq hv,?_⟩
    change (Analyzer.setup hp hu).total / 2 = _
    rw [Analyzer.unrestricted]
    ring
  constructor
  · have e := h 0 (by norm_num)
    norm_num at e
    exact e
  · have e := h 1 (by norm_num)
    norm_num at e
    exact e

theorem dark_seven (b : Six ℝ) (c : Fin 6 → Six ℝ) :
    ∃ i j : ℝ, realized i ∧ realized j ∧ 0 < i ∧ 0 < j ∧
      ∃ K H : Six ℝ, K ≠ H ∧ signal i (read K) b = signal j (read H) b ∧
        ∀ k, signal i (read K) (c k) = signal j (read H) (c k) := by
  have sep {x y : Six ℝ} (hne : x ≠ y) : decode x ≠ decode y := by
    intro he
    apply hne
    simpa only [onto] using congrArg read he
  by_cases h : Function.Injective (normal b c)
  · obtain ⟨o,ho⟩ := sphere b c h
    obtain ⟨x,y,hne,hd⟩ := double o b
    have eq (a : Six ℝ) (ha : dist o a = dist o b) :
        signal (1/4) (read (decode x)) a = signal (1/2) (read (decode y)) a := by
      rw [onto,onto,signal,signal,hd a ha]
      rw [div_mul_eq_div_div]
      ring
    exact ⟨_,_,possible.1,possible.2,by norm_num,by norm_num,_,_,sep hne,
      eq b rfl,fun k => eq _ (ho k)⟩
  · obtain ⟨x,y,hne,eb,ec⟩ := reflected b c h
    exact ⟨_,_,possible.2,possible.2,by norm_num,by norm_num,_,_,sep hne,
      by rw [signal,signal,onto,onto,eb],fun k => by rw [signal,signal,onto,onto,ec]⟩

def contrast (k : Fin 6) (s : Six ℝ → ℝ) :=
  (3 * (1/s (offset k)+1/s (-offset k)-2/s 0))⁻¹

theorem opposite (x : Six ℝ) (k : Fin 6) :
    dist x (offset k) + dist x (-offset k) - 2 * dist x 0 = 1/3 := by
  have he : dist x (-offset k) = dist (-x) (offset k) := by
    unfold dist square
    simp only [Pi.neg_apply,Pi.sub_apply]
    apply congrArg (· / (6:ℝ))
    apply Finset.sum_congr rfl
    intro i _
    ring
  have hz : dist (-x) 0 = dist x 0 := by simp [dist,square,Pi.neg_apply]
  have h := diff (-x) k
  rw [hz,Pi.neg_apply] at h
  rw [he]
  linarith only [h,diff x k]

theorem eighth {i : ℝ} (hi : 0 < i) (x : Six ℝ) (k : Fin 6) :
    contrast k (signal i x) = i := by
  have reci (a : Six ℝ) : 1/signal i x a = (1+dist x a)/i := by
    rw [signal,one_div,inv_div]
  rw [contrast,reci,reci,show (2:ℝ)/signal i x 0=2*(1/signal i x 0) by ring,reci]
  have he : 3*((1+dist x (offset k))/i + (1+dist x (-offset k))/i -
      2*((1+dist x 0)/i)) = i⁻¹ := by
    field_simp
    linarith only [opposite x k]
  rw [he,inv_inv]

theorem independent {i : ℝ} (hi : 0 < i) (K : Six ℝ) (k : Fin 6) :
    let s := signal i (read K)
    contrast k s = i ∧ reconstruct (contrast k s) s = K := by
  dsimp only
  rw [eighth hi,seven hi]
  exact ⟨rfl,rfl⟩

end SymmetryOrder.Directional.Axes
