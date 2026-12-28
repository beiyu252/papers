import SymmetryOrder.Directional.Subspace

noncomputable section

open Filter Set Topology
open scoped Interval

namespace SymmetryOrder.Intrinsic.Precision

open Directional.Response

/-!
# Propagation in successive balls of the same phase space

Here n is a number of binary digits. There is no tower of n-point
correlators. The same curve must cross each ball on its way out.
-/

variable {s t : ℝ}

theorem distance_rigid {u : ℝ} (h : u ∈ [[s,t]]) (e : |t-s| ≤ |u-s|) : u = t := by
  rcases le_total s t with l | l
  · rw [uIcc_of_le l] at h
    rw [abs_of_nonneg (sub_nonneg.2 l),abs_of_nonneg (sub_nonneg.2 h.1)] at e
    linarith [h.2]
  rw [uIcc_of_ge l] at h
  rw [abs_of_nonpos (sub_nonpos.2 l),abs_of_nonpos (sub_nonpos.2 h.2)] at e
  linarith [h.1]

theorem first {g : ℝ → ℝ} {h : ℝ} (c : ContinuousOn g [[s,t]])
    (lo : g s ≤ h) (hi : h ≤ g t) :
    ∃ v ∈ [[s,t]], g v = h ∧ ∀ u ∈ [[s,v]], g u ≤ h := by
  let F := [[s,t]] ∩ g ⁻¹' {h}
  have hc : IsCompact F := isCompact_uIcc.of_isClosed_subset (c.preimage_isClosed_of_isClosed
    isCompact_uIcc.isClosed isClosed_singleton) inter_subset_left
  obtain ⟨v,hv,ev⟩ := intermediate_value_uIcc c (mem_uIcc_of_le lo hi)
  have ne : F.Nonempty := ⟨v,hv,ev⟩
  obtain ⟨a,ha,hm⟩ := hc.exists_isMinOn ne (show ContinuousOn (fun x => |x-s|) F by fun_prop)
  refine ⟨a,ha.1,ha.2,?_⟩
  intro u hu
  by_contra! big
  have sub := uIcc_subset_uIcc (show s ∈ [[s,t]] from left_mem_uIcc) ha.1
  have sub' := uIcc_subset_uIcc (show s ∈ [[s,a]] from left_mem_uIcc) hu
  obtain ⟨b,hb,eb⟩ := intermediate_value_uIcc (c.mono (sub'.trans sub)) (mem_uIcc_of_le lo big.le)
  have he := hm (show b ∈ F from ⟨sub (sub' hb),eb⟩)
  have ea : u = a := distance_rigid hu (le_trans he (reach hb))
  have hh : g a = h := ha.2
  exact (ne_of_gt big) (by rw [ea,hh])

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    {w : ℕ → ℝ} {z : ℝ → X} {J : Set ℝ}

def Control (w : ℕ → ℝ) (J : Set ℝ) (z : ℝ → X) : Prop :=
  ∀ t ∈ J, ∃ v, HasDerivAt z v t ∧
    ∀ n, ‖z t‖ < level n → ‖v‖ ≤ w n * level n

variable (r : Rates w) (h : Control w J z) (sub : [[s,t]] ⊆ J)
include r h sub

theorem advance (n : ℕ) (start : ‖z s‖ ≤ level (n+1+1))
    (time : |t-s| ≤ step w n) : ‖z t‖ ≤ level (n+1) := by
  have hn := level_pos n
  simp only [next_level] at start ⊢
  by_contra! big
  obtain ⟨a,al,au⟩ := exists_between (lt_min big (show level n/2 < level n by linarith))
  have c : ContinuousOn (fun u => ‖z u‖) [[s,t]] :=
    fun u hu => (h u (sub hu)).choose_spec.1.continuousAt.norm.continuousWithinAt
  obtain ⟨v,hv,eq,bound⟩ := first c (show ‖z s‖ ≤ a by linarith) (lt_min_iff.mp au).1.le
  have inside := uIcc_subset_uIcc (show s ∈ [[s,t]] from left_mem_uIcc) hv
  have e : |‖z v‖ - ‖z s‖| ≤ w n * level n * |v-s| := by
    apply difference
    intro u hu
    obtain ⟨y,hy,hb⟩ := h u (sub (inside hu))
    exact ⟨y,hy,hb n ((bound u hu).trans_lt (lt_min_iff.mp au).2)⟩
  have hp := r.pos n
  have d := e.trans (mul_le_mul_of_nonneg_left ((reach hv).trans time) (mul_pos hp hn).le)
  rw [show w n * level n * step w n = level n/4 by unfold step; field_simp] at d
  linarith only [eq,al,(le_abs_self _).trans d,start]

theorem digits (n m : ℕ) (start : ‖z s‖ ≤ level (n+m+1))
    (time : |t-s| ≤ travel w n m) : ‖z t‖ ≤ level (n+1) := by
  induction m generalizing n t with
  | zero =>
    simp [travel] at time
    rwa [sub_eq_zero.mp time]
  | succ m ih =>
    rw [add_stage] at time
    obtain ⟨v,hv,e,f⟩ := split_window (travel_pos r _ _) (step_pos r _).le time
    have a := ih ((uIcc_subset_uIcc left_mem_uIcc hv).trans sub) (n+1)
      (by rwa [show n+1+m+1 = n+(m+1)+1 by omega]) e
    exact advance r h ((uIcc_subset_uIcc hv right_mem_uIcc).trans sub) n a f

theorem no_escape (long : ¬ Summable (step w)) (start : z s = 0) : z t = 0 := by
  have hc (n : ℕ) : Tendsto (travel w n) atTop atTop :=
    (not_summable_iff_tendsto_nat_atTop_of_nonneg (fun k => (step_pos r (k+n)).le)).mp
      (fun hs => long ((summable_nat_add_iff n).mp hs))
  have bound (n : ℕ) : ‖z t‖ ≤ level n / 2 := by
    obtain ⟨m,hm⟩ := ((hc n).eventually (eventually_ge_atTop |t-s|)).exists
    rw [← next_level]
    exact digits r h sub n m (by rw [start,norm_zero]; exact (level_pos _).le) hm
  have lim : Tendsto level atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  apply norm_le_zero_iff.mp
  exact ge_of_tendsto (by simpa only [zero_div] using lim.div_const 2)
    (Eventually.of_forall bound)

end SymmetryOrder.Intrinsic.Precision
