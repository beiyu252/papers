import SymmetryOrder.Directional.Distances

noncomputable section

open Real

namespace SymmetryOrder.Directional.Axes

/-!
# A scaling ambiguity for seven anchors without a known contrast
-/

theorem translate (o c b : Six ℝ) :
    dist o c - dist o b = square c - square b +
      (∑ i, o i * (b i - c i))/3 := by
  simp only [dist,square,six,Pi.sub_apply]
  ring

theorem sphere (b : Six ℝ) (c : Fin 6 → Six ℝ) (h : Function.Injective (normal b c)) :
    ∃ o, ∀ i, dist o (c i) = dist o b := by
  have hs := LinearMap.surjective_of_injective h
  obtain ⟨o,ho⟩ := hs (fun i => 3 * (square b-square (c i)))
  refine ⟨o,fun i => ?_⟩
  have he : (∑ k, o k * (b k - c i k)) = 3 * (square b-square (c i)) := congrFun ho i
  linarith only [translate o (c i) b,he]

theorem scaling (o z c : Six ℝ) :
    dist (o+(2:ℝ) • z) c - 2*dist (o+z) c = 2*square z - dist o c := by
  simp only [dist,square,six,Pi.add_apply,Pi.sub_apply,Pi.smul_apply,smul_eq_mul]
  ring

def flat (r : ℝ) : Six ℝ := fun _ => r

theorem flat_square (r : ℝ) : square (flat r) = r^2 := by
  simp only [square,six,flat]
  ring

theorem double (o b : Six ℝ) :
    ∃ x y : Six ℝ, x ≠ y ∧ ∀ c, dist o c = dist o b →
      1+dist y c = 2*(1+dist x c) := by
  let r := √((1+dist o b)/2)
  have h : 0 < (1+dist o b)/2 := by have := nn (o-b); unfold dist; linarith
  refine ⟨o+flat r,o+(2:ℝ) • flat r,?_,?_⟩
  · intro he
    have hm := congrFun he 0
    simp only [flat,Pi.add_apply,Pi.smul_apply,smul_eq_mul] at hm
    have hr : 0 < r := sqrt_pos.mpr h
    linarith
  · intro c hc
    have e := scaling o (flat r) c
    rw [flat_square,show r^2 = _ from sq_sqrt h.le,hc] at e
    linarith

theorem reflected (b : Six ℝ) (c : Fin 6 → Six ℝ) (h : ¬ Function.Injective (normal b c)) :
    ∃ x y : Six ℝ, x ≠ y ∧ dist x b = dist y b ∧ ∀ i, dist x (c i) = dist y (c i) := by
  obtain ⟨z,hz,hne⟩ := (Submodule.ne_bot_iff _).mp (mt LinearMap.ker_eq_bot.mp h)
  refine ⟨b+z,b-z,?_,mirror b b z (by simp),fun i =>
    mirror b (c i) z (congrFun (LinearMap.mem_ker.mp hz) i)⟩
  intro he
  apply hne
  funext i
  have h₁ := congrFun he i
  simp only [Pi.add_apply,Pi.sub_apply] at h₁
  change z i = 0
  linarith

end SymmetryOrder.Directional.Axes
