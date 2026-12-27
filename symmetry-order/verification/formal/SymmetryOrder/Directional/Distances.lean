import SymmetryOrder.Directional.Shear
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.LinearAlgebra.Dimension.Constructions

noncomputable section

open Real

namespace SymmetryOrder.Directional.Axes

/-!
# Global identifiability from distances to fixed references

No continuity of a putative decoder is assumed. The lower bound
concerns fixed common-channel offsets, with both gains available.
-/

def offset (i : Fin 6) (k : Fin 6) : ℝ := if i=k then 1 else 0
def dist (x c : Six ℝ) := square (x-c)

theorem diff (x : Six ℝ) (i : Fin 6) :
    dist x (offset i) - dist x 0 = (1-2*x i)/6 := by
  rw [dist,dist,sub_zero,square,square,← sub_div,← Finset.sum_sub_distrib]
  have h (k : Fin 6) :
      (x - offset i) k ^ 2 - x k ^ 2 = if i=k then 1-2*x k else 0 := by
    rw [Pi.sub_apply,offset]
    split <;> ring
  simp only [h,Fintype.sum_ite_eq]

def coordinate (D : Six ℝ → ℝ) (i : Fin 6) := (1+6*(D 0-D (offset i)))/2

theorem recover (x : Six ℝ) : coordinate (dist x) = x := by
  funext i
  unfold coordinate
  linarith only [diff x i]

def normal {m : ℕ} (base : Six ℝ) (c : Fin m → Six ℝ) :
    Six ℝ →ₗ[ℝ] (Fin m → ℝ) where
  toFun x i := ∑ k, x k * (base k - c i k)
  map_add' x y := by
    funext i
    simp only [Pi.add_apply,add_mul,Finset.sum_add_distrib]
  map_smul' r x := by
    funext i
    simp only [RingHom.id_apply,Pi.smul_apply,smul_eq_mul,mul_assoc,Finset.mul_sum]

theorem orthogonal {m : ℕ} (hm : m < 6) (base : Six ℝ) (c : Fin m → Six ℝ) :
    ∃ z : Six ℝ, z ≠ 0 ∧ ∀ i, ∑ k, z k * (base k - c i k) = 0 := by
  have h : ¬ Function.Injective (normal base c) := by
    intro hi
    have he := LinearMap.finrank_le_finrank_of_injective hi
    simp only [Six,Module.finrank_pi,Fintype.card_fin] at he
    exact hm.not_ge he
  obtain ⟨z,hz,hne⟩ := (Submodule.ne_bot_iff _).mp (mt LinearMap.ker_eq_bot.mp h)
  exact ⟨z,hne,fun i => congrFun (LinearMap.mem_ker.mp hz) i⟩

theorem mirror (base c z : Six ℝ) (h : (∑ k, z k * (base k - c k)) = 0) :
    dist (base+z) c = dist (base-z) c := by
  rw [dist,dist,square,square]
  apply congrArg (· / (6:ℝ))
  apply sub_eq_zero.mp
  rw [← Finset.sum_sub_distrib]
  have e (k : Fin 6) : (base+z-c) k ^ 2 - (base-z-c) k ^ 2 =
      4 * (z k * (base k - c k)) := by
    simp only [Pi.sub_apply,Pi.add_apply]
    ring
  simp_rw [e,← Finset.mul_sum,h,mul_zero]

theorem too_few {m : ℕ} (hm : m < 6) (base : Six ℝ) (c : Fin m → Six ℝ) :
    ∃ K H : Six ℝ, K ≠ H ∧ dist (read K) base = dist (read H) base ∧
      ∀ i, dist (read K) (c i) = dist (read H) (c i) := by
  obtain ⟨z,hz,h⟩ := orthogonal hm base c
  refine ⟨decode (base+z),decode (base-z),?_,?_,?_⟩
  · intro e
    have h₁ := congrArg read e
    rw [onto,onto] at h₁
    apply hz
    funext k
    have h₂ := congrFun h₁ k
    rw [Pi.add_apply,Pi.sub_apply] at h₂
    change z k = 0
    linarith
  · rw [onto,onto]
    exact mirror _ _ _ (by simp)
  · intro i
    rw [onto,onto]
    exact mirror _ _ _ (h i)

end SymmetryOrder.Directional.Axes
