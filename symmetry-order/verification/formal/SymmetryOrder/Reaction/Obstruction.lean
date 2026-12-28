import SymmetryOrder.Reaction.Memory
import SymmetryOrder.Reaction.Gains
import SymmetryOrder.Intrinsic.Principal

noncomputable section

namespace SymmetryOrder.Reaction.Release

open Real Set Intrinsic.Delay Prediction Rate

/-!
# Failure of isolation alone, with nonzero backreaction

The history label is never a measurement input. Controls can be
arbitrary, even different in the two experiments.
-/

def actual (b t : ℝ) : Sample :=
  ⟨0,Intrinsic.diagonal (rate b t) (rate b t) (rate b t),
    drive (field b t),spin b t,(pure b t).le⟩

def compare (b c t : ℝ) :=
  observe (Point.atPoint (read b t)) (Point.atPoint (read c t))

variable {b c s : ℝ} (hb : 0 ≤ b) (h : b < c) (hs : s ≤ b)

include hb h hs

theorem faithful (S O : ∀ t, Full t → Full t → ℝ)
    (nil : ∀ t a, S t a a + O t a a = 0)
    (pos : ∀ t a a', a ≠ a' → 0 < S t a a' + O t a a') :
    S s (read b s) (read c s) + O s (read b s) (read c s) <
    S c (read b c) (read c c) + O c (read b c) (read c c) := by
  rw [equal hb h hs,nil]
  exact pos _ _ _ (distinct h)

theorem measured (j k : Sample) (a l m d u w : ℝ) :
    total (compare b c s) j a l m = 0 ∧ total (compare b c c) k d u w = 1/2 := by
  rw [sum,sum]
  change Point.index (read b s) (read c s) / 2 = _ ∧
    Point.index (read b c) (read c c) / 2 = _
  rw [equal hb h hs,Point.same,zero_div,Point.distinct (distinct h)]
  exact ⟨rfl,rfl⟩

theorem failure (a l m d u w : ℝ) :
    Closed (scale b) (rate b) (field b) (speed b) (spin b) ∧
    Closed (scale c) (rate c) (field c) (speed c) (spin c) ∧
    (∀ t ≤ s, read b t = read c t) ∧
    (∀ j t, 36 ≤ (actual j t).stress ∧
      0 < (actual j t).arm.dispersion (spin j t) ∧ deriv (spin j) t ≠ 0 ∧
      3*rate j t^2 ≠ (speed j t)^2/2) ∧
    (∀ x y r, ball r → |p x y r| ≤ e x y r) ∧
    3*rate c c^2 < 3*rate b c^2 ∧
    total (compare b c s) (actual b s) a l m = 0 ∧
    total (compare b c c) (actual b c) d u w = 1/2 :=
  ⟨coupled b,coupled c,fun _ ht => equal hb h (ht.trans hs),active,
    fun x y _ hr => (source x y hr).2,geometry h,measured hb h hs _ _ _ _ _ _ _ _⟩

omit hb h hs in
theorem finite_memory {A : Type*} [Finite A] (tag : ℕ → A) :
    ¬ ∃ recover : Full 0 → A → ℕ, ∀ n : ℕ, recover (read n 0) (tag n) = n := by
  rintro ⟨f,k⟩
  have base (n : ℕ) : read n 0 = read 0 0 := by
    by_cases u : n = 0
    · simp [u]
    exact (equal (le_refl 0) (Nat.cast_pos.mpr (Nat.pos_of_ne_zero u)) le_rfl).symm
  have back : Function.LeftInverse (f (read 0 0)) tag := by
    intro n
    rw [← base n,k]
  letI := Finite.of_injective _ back.injective
  exact not_finite ℕ

end SymmetryOrder.Reaction.Release
