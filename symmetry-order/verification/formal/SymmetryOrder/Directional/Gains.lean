import SymmetryOrder.Directional.Distances
import SymmetryOrder.Rate.Independent

noncomputable section

open Real

namespace SymmetryOrder.Directional.Axes

open Rate

/-!
# Symmetry and order of the six-direction experiment

On the control arm a direction is sampled uniformly and independently
after a single shared template has been chosen. The cost therefore
averages *before* the optimization. Both readings are optimal gains.
-/

variable {A B C : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup C]
    [Module ℝ A] [Module ℝ B] [Module ℝ C] (P : Experiment A)

def S (K c : Six ℝ) := evenMean P (nn (read K-c)) 1
def O (K c : Six ℝ) := oddMean P (nn (read K-c)) 1
def signal (i : ℝ) (x c : Six ℝ) := i / (1+dist x c)

theorem cost (K c : Six ℝ) (b : A) :
    (∑ k, P.trial.cost (((read K-c) k) • b))/6 =
      dist (read K) c * P.trial.cost b := by
  simp_rw [P.quadratic,← Finset.sum_mul]
  unfold dist square
  ring

theorem formula (K c : Six ℝ) :
    S P K c = signal P.I (read K) c ∧
    O P K c = dist (read K) c * P.I / (1+dist (read K) c) ∧
    S P K c + O P K c = P.I := by
  simpa only [S,O,signal,dist,one_pow,one_mul] using pair_mean P (nn (read K-c)) 1

theorem shear_gain (K : Six ℝ) :
    let d := theta K^2 + 2/15 * frobenius (shear K)
    S P K 0 = P.I / (1+d) ∧ O P K 0 = d * P.I / (1+d) := by
  dsimp only
  rw [← split,(formula P K 0).1,(formula P K 0).2.1,signal,dist,sub_zero]
  exact ⟨rfl,rfl⟩

theorem rest (hi : 0 < P.I) (K : Six ℝ) : O P K 0 = 0 ↔ K = 0 := by
  rw [(formula P K 0).2.1,dist,sub_zero,div_eq_zero_iff,
    or_iff_left (show (1+square (read K)) ≠ 0 by linarith [nn (read K)]),
    mul_eq_zero,or_iff_left hi.ne',zero]

def reconstruct (i : ℝ) (s : Six ℝ → ℝ) :=
  decode (coordinate fun c => squared i (s c))

theorem calibrated {i : ℝ} (hi : 0 < i) (x : Six ℝ) :
    squared i (signal i x 0) = square x ∧
    (fun c => squared i (signal i x c)) = dist x := by
  have h : (fun c => squared i (signal i x c)) = dist x := by
    funext c
    have hd : 0 < 1+dist x c := add_pos_of_pos_of_nonneg one_pos (nn _)
    unfold squared signal
    field_simp
    ring
  exact ⟨(congrFun h 0).trans (by rw [dist,sub_zero]),h⟩

theorem seven {i : ℝ} (hi : 0 < i) (K : Six ℝ) :
    reconstruct i (signal i (read K)) = K := by
  rw [reconstruct,(calibrated hi _).2,recover,inverse]

theorem necessary {m : ℕ} (hm : m < 6) (base : Six ℝ) (c : Fin m → Six ℝ) :
    ∃ K H : Six ℝ, K ≠ H ∧
    (S P K base,O P K base) = (S P H base,O P H base) ∧
    ∀ i, (S P K (c i),O P K (c i)) = (S P H (c i),O P H (c i)) := by
  obtain ⟨K,H,h,h₀,h₁⟩ := too_few hm base c
  have eq (a : Six ℝ) (he : dist (read K) a = dist (read H) a) :
      (S P K a,O P K a) = (S P H a,O P H a) := by
    rw [(formula P K _).1,(formula P H _).1,(formula P K _).2.1,(formula P H _).2.1,
      signal,signal,he]
  exact ⟨K,H,h,eq _ h₀,fun i => eq _ (h₁ i)⟩

variable {P} {Q : Experiment B} {U : Experiment C} (L : Link P Q U)

include L

theorem conserved (K H c d : Six ℝ) :
    S Q K c + O Q K c = S U H d + O U H d := by
  rw [(formula Q _ _).2.2,(formula U _ _).2.2,← L.transport 0,reference,Q.panel]

theorem recover_later {z : ℝ} (hp : 0 < reference Q z) (K : Six ℝ) :
    reconstruct (reference Q z) (S U K) = K := by
  have h : S U K = signal (reference Q z) (read K) := by
    rw [L.transport]
    exact funext fun a => (formula U K a).1
  rw [h,seven hp]

end SymmetryOrder.Directional.Axes
