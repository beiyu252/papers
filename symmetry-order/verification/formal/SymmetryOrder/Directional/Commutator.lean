import SymmetryOrder.Directional.Rows
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order

noncomputable section

open Filter Set Topology
open scoped Interval

namespace SymmetryOrder.Directional.Response

/-!
# From local commutators to bounded rows

The couplings need not be time independent and no sum over the
whole system occurs. The next patch contains both local factors
and its entire unit ball is an allowed family of tests.
-/

variable {A I : Type*} [CStarAlgebra A]

def kick (h x : A) := Complex.I • (h*x-x*h)

theorem kick_bound (h x : A) (hx : ‖x‖ ≤ 1) : ‖kick h x‖ ≤ 2*‖h‖ := by
  rw [kick,norm_smul,Complex.norm_I,one_mul]
  exact (norm_sub_le _ _).trans (by
    linarith [norm_mul_le h x,norm_mul_le x h,mul_le_mul_of_nonneg_left hx (norm_nonneg h)])

def Includes (z : I → A) (h x : A) : Prop :=
  ∃ U : StarSubalgebra ℂ A, h ∈ U ∧ x ∈ U ∧
    ∀ a ∈ U, ‖a‖ ≤ 1 → ∃ j, z j = a

theorem single {z : I → A} {h x : A} (hx : ‖x‖ ≤ 1) (g : Includes z h x) :
    ∃ i, kick h x = (2*‖h‖) • z i := by
  obtain ⟨U,hh,hux,all⟩ := g
  by_cases he : h = 0
  · obtain ⟨i,_⟩ := all 0 U.zero_mem (by simp)
    exact ⟨i,by simp [kick,he]⟩
  have hp : 0 < 2*‖h‖ := mul_pos (by norm_num) (norm_pos_iff.mpr he)
  have hu : kick h x ∈ U :=
    U.smul_mem (U.sub_mem (U.mul_mem hh hux) (U.mul_mem hux hh)) _
  have hs : (2*‖h‖)⁻¹ • kick h x ∈ U := by
    rw [← Complex.coe_smul]
    exact U.smul_mem hu _
  have hl : ‖(2*‖h‖)⁻¹ • kick h x‖ ≤ 1 := by
    rw [norm_smul,Real.norm_eq_abs,abs_of_pos (inv_pos.2 hp),inv_mul_le_iff₀ hp,mul_one]
    exact kick_bound h x hx
  obtain ⟨i,hi⟩ := all _ hs hl
  exact ⟨i,by rw [hi,smul_inv_smul₀ hp.ne']⟩

theorem commutators {z : I → A} {x : A} {m : ℕ} {w : ℝ} (H : Fin m → A)
    (hx : ‖x‖ ≤ 1) (h : (∑ k, 2*‖H k‖) ≤ w) (g : ∀ k, Includes z (H k) x) :
    Row z w (∑ k, kick (H k) x) := by
  choose j hj using fun k => single hx (g k)
  rw [Finset.sum_congr rfl (fun k _ => hj k)]
  apply exact_row j (fun k => 2*‖H k‖)
  simpa only [abs_of_nonneg (mul_nonneg (by norm_num : (0:ℝ) ≤ 2) (norm_nonneg _))] using h

end SymmetryOrder.Directional.Response
