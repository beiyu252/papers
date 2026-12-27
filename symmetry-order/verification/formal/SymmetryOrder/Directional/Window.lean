import SymmetryOrder.Directional.EinsteinRows
import SymmetryOrder.Directional.Total

noncomputable section

open Set
open scoped Interval

namespace SymmetryOrder.Directional.Field

open Response Coord

/-!
# The history principle instantiated for the four-field flow

The fields need not be uniformly bounded over history. Compactness
of each clock interval supplies the rescaling in the quadratic lift.
-/

variable {A B : Type*} [CStarAlgebra A] [Ring B] [StarRing B] [Algebra ℝ B]

section Window

variable {s t Λ : ℝ} {z drive : Coord → ℝ → A} {N : ℝ → ℝ}
    (eq : ∀ u ∈ [[s,t]], ∀ i, HasDerivAt (z i)
      (N u • rhs Λ (fun k => z k u) i + drive i u) u)
    (clock : ContinuousOn N [[s,t]])

include eq clock in
theorem bound : ∃ m : ℝ, 0 < m ∧ ∀ u ∈ [[s,t]],
    |N u| ≤ m ∧ ∀ i, ‖z i u‖ ≤ m := by
  let k := fun u => |N u|+‖z X u‖+‖z Y u‖+‖z U u‖+‖z V u‖+1
  have hc (i : Coord) : ContinuousOn (z i) [[s,t]] :=
    fun r hr => (eq r hr i).continuousAt.continuousWithinAt
  have hh : ContinuousOn k [[s,t]] := ((((clock.abs.add (hc X).norm).add (hc Y).norm).add
    (hc U).norm).add (hc V).norm).add continuousOn_const
  obtain ⟨m,hm⟩ := (isCompact_uIcc (a := s) (b := t)).bddAbove_image hh
  refine ⟨m,?_,?_⟩
  · have h : k t ≤ m := hm (mem_image_of_mem _ right_mem_uIcc)
    exact lt_of_lt_of_le (by unfold k; positivity) h
  intro u hu
  have he : k u ≤ m := hm (mem_image_of_mem _ hu)
  unfold k at he
  constructor
  · linarith [norm_nonneg (z X u),norm_nonneg (z Y u),norm_nonneg (z U u),norm_nonneg (z V u)]
  · intro i
    cases i <;> linarith [abs_nonneg (N u),norm_nonneg (z X u),
      norm_nonneg (z Y u),norm_nonneg (z U u),norm_nonneg (z V u)]

include eq clock in
theorem window :
    ∃ M C : ℝ, 0 < M ∧ 0 < C ∧
      System [[s,t]] C (fun i u => M • z i u) (fun i u => M • drive i u) := by
  obtain ⟨m,hp,hb⟩ := bound eq clock
  let w := m⁻¹ * |Λ| + 9/m⁻¹
  have h : 0 < w := by unfold w; positivity
  refine ⟨m⁻¹,m*w,inv_pos.2 hp,mul_pos hp h,?_,?_⟩
  · intro u hu i
    rw [norm_smul,Real.norm_eq_abs,abs_of_pos (inv_pos.2 hp),inv_mul_le_iff₀ hp,mul_one]
    exact (hb u hu).2 i
  · intro u hu i
    have he := (eq u hu i).const_smul m⁻¹
    rw [smul_add] at he
    exact ⟨_,he,(row z u (inv_pos.2 hp) Λ (N u) i).mono
      (mul_le_mul_of_nonneg_right (hb u hu).1 h.le)⟩

include eq clock in
theorem moves (iso : ∀ u ∈ [[s,t]], ∀ i, drive i u = 0)
    (U : StarSubalgebra ℝ A) (cl : IsClosed (U : Set A)) (start : ∀ i, z i s ∈ U) :
    ∀ i, z i t ∈ U := by
  obtain ⟨M,C,hm,hc,h⟩ := window eq clock
  let x := fun a u => M • z a u
  have g : Equation [[s,t]] (linear C) (lift x) 0 :=
    lift_equation hc h (fun u hu a => by simp [iso u hu a])
  have r := linear_ok hc
  have init (n : ℕ) (l : List Coord) : lift x n l s ∈ U :=
    evaluation (x := x) (t := s) (fun a => U.smul_mem (start a) M) (n+1) l
  intro i
  have ht : lift x 0 [i] t ∈ U := closed r (divergent r hc (fun _ => le_rfl))
    g (fun _ _ _ _ => rfl) U.toSubalgebra.toSubmodule cl init 0 [i]
  have h₁ : M • z i t ∈ U := by simpa [lift,terms,word,x] using ht
  simpa only [inv_smul_smul₀ hm.ne'] using U.smul_mem h₁ M⁻¹

end Window

end SymmetryOrder.Directional.Field
