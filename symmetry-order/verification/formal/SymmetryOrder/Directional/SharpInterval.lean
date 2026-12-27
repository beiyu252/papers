import SymmetryOrder.Directional.Interval
import SymmetryOrder.Directional.Twin

noncomputable section

open Real

namespace SymmetryOrder.Directional.Filtered

open Prediction Rate
open Axes (Six)

namespace Twin

open Pauli Rate.Spin

/-!
# Attainability of the entire interval and the decision radius

All real offsets have the same full response curve throughout the
interval. The state and filter are also held fixed.
-/

def shape (m z : ℝ) : Six ℝ := Axes.pack (m+z) (m-z) (-(2/3)*m) 0 0 0

theorem pair (m z : ℝ) :
    Axes.square (Axes.read (shape m z)) = (20/3*m^2+4*z^2)/15 ∧
      QShape.diagonal state 1 (plane (embed (shape m z))) = m^2-z^2 := by
  rw [Axes.energy,marked]
  simp only [Axes.theta,Axes.frobenius,shape,Axes.p0,Axes.p1,Axes.p2,Axes.p3,Axes.p4,Axes.p5]
  constructor <;> ring

def compatible (q : ℝ) (K : Six (selfAdjoint M)) :=
  ∀ c : Six ℝ, second state 1 (shift (Axes.read K) c) = q+Axes.square c

theorem reach {q d : ℝ} (lo : -15*q/4 ≤ d) (hi : d ≤ 9*q/4) :
    ∃ K, compatible q K ∧ QShape.diagonal state 1 (plane K) = d := by
  let m := √((45*q+12*d)/32)
  let z := √((45*q-20*d)/32)
  have hm : m^2 = (45*q+12*d)/32 := sq_sqrt (by linarith)
  have hz : z^2 = (45*q-20*d)/32 := sq_sqrt (by linarith)
  refine ⟨embed (shape m z),?_,?_⟩
  · intro c
    rw [every_shift,(pair m z).1,hm,hz]
    ring
  rw [(pair m z).2,hm,hz]
  ring

theorem exact_range (q d : ℝ) :
    (∃ K, compatible q K ∧ QShape.diagonal state 1 (plane K) = d) ↔
    -15*q/4 ≤ d ∧ d ≤ 9*q/4 := by
  constructor
  · rintro ⟨K,h,rfl⟩
    have e := h 0
    have z : shift (Axes.read K) 0 = Axes.read K := by funext k; simp [shift]
    rw [z,show Axes.square 0 = 0 from (Axes.null _).2 rfl,add_zero] at e
    exact e ▸ interval state 1 K
  · exact fun a => reach a.1 a.2

theorem minimax {q : ℝ} (hq : 0 ≤ q) (f : (Six ℝ → ℝ) → ℝ) :
    ∃ K, compatible q K ∧ 3*q ≤
      |QShape.diagonal state 1 (plane K) - f (fun c => second state 1 (shift (Axes.read K) c))| := by
  let m := f (fun c => q+Axes.square c)
  rcases le_total m (-3*q/4) with h | h
  · obtain ⟨K,hk,e⟩ := reach (by linarith : -15*q/4 ≤ 9*q/4) le_rfl
    refine ⟨K,hk,?_⟩
    rw [e,funext hk]
    exact le_trans (by unfold m at h; linarith) (le_abs_self _)
  obtain ⟨K,hk,e⟩ := reach le_rfl (by linarith : -15*q/4 ≤ 9*q/4)
  refine ⟨K,hk,?_⟩
  rw [e,funext hk]
  exact le_trans (by unfold m at h; linarith) (neg_le_abs _)

end Twin

end SymmetryOrder.Directional.Filtered
