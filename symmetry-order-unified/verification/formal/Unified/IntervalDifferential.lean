import Unified.IntervalGenerator
import Mathlib.Analysis.Calculus.Deriv.MeanValue

/-! The block trace test itself needs no linear generator,
analyticity or constancy of rank. -/
noncomputable section
namespace Unified.Window

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] {A B : ℝ → Mat I}
  {L M : Mat I →ₗ[ℝ] Mat I} {J S : Set ℝ} {s b c : ℝ}


open Relations

theorem zero_interior {f : ℝ → ℝ} (hj : J.OrdConnected) (hf : ContinuousOn f J)
    (d : ∀ t ∈ interior J, HasDerivAt f 0 t) {u w : ℝ} (hu : u ∈ J) (hw : w ∈ J) :
    f u = f w := by
  have inc (x y : ℝ) (hx : x ∈ J) (hy : y ∈ J) (lt : x < y) : f x = f y := by
    have sub := hj.out hx hy
    have inner : Ioo x y ⊆ interior J := by rw [← interior_Icc];exact interior_mono sub
    obtain ⟨_,_,e⟩ := exists_hasDerivAt_eq_slope f (fun _ => 0) lt (hf.mono sub)
      (fun t ht => d t (inner ht))
    exact (sub_eq_zero.mp ((div_eq_zero_iff.mp e.symm).resolve_right
      (sub_ne_zero.mpr lt.ne'))).symm
  rcases lt_trichotomy u w with l|rfl|l
  · exact inc _ _ hu hw l
  · rfl
  · exact (inc _ _ hw hu l).symm

omit [DecidableEq I] in
theorem hermitian_deriv (v : ∀ t ∈ J, State (A t)) (reg : Regular A J)
    (ht : s ∈ interior J) : (deriv A s).IsHermitian := by
  let adj : Mat I →ₗ[ℝ] Mat I :=
    { toFun := star
      map_add' := star_add
      map_smul' := by intro r X; simp only [RingHom.id_apply,star_smul,star_trivial] }
  have d := (reg.2 s ht).hasDerivAt
  have e : A =ᶠ[𝓝 s] adj.toContinuousLinearMap ∘ A :=
    Filter.eventuallyEq_of_mem (mem_interior_iff_mem_nhds.mp ht) fun t h => (v t h).1.1.symm
  exact ((adj.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt s d).congr_of_eventuallyEq e).unique d

theorem differential_iff (hj : J.OrdConnected) (v : ∀ t ∈ J, State (A t))
    (reg : Regular A J) : IsoOn A J v ↔ Quiet A J v := by
  constructor
  · intro iso t ht r hr
    have h := (v t (interior_subset ht)).1.1
    have im := hermitian_pair_real (block_pos h r).isHermitian (hermitian_deriv v reg ht)
    refine Complex.ext (interpolate_zero h (deriv A t) (fun n => ?_) hr) im
    have e : (fun _ => ((A t)^(n+1)).trace.re) =ᶠ[𝓝 t] (fun s => ((A s)^(n+1)).trace.re) := by
      filter_upwards [mem_interior_iff_mem_nhds.mp ht] with u hu
      rw [trace_moment h,trace_moment (v u hu).1.1]
      exact powers_of_multiplicity _ _ (iso t (interior_subset ht) u hu) _
    have p := (power_rate (reg.2 t ht).hasDerivAt n).congr_of_eventuallyEq e
    exact (mul_eq_zero.mp (p.unique (hasDerivAt_const _ _))).resolve_left (by positivity)
  intro q u hu w hw
  apply same_multiplicity
  intro n
  change ∑ i, (v u hu).1.1.eigenvalues i ^ n = ∑ i, (v w hw).1.1.eigenvalues i ^ n
  rw [← trace_moment (v u hu).1.1,← trace_moment (v w hw).1.1]
  apply zero_interior (f := fun t => ((A t)^n).trace.re) hj _ _ hu hw
  · exact (realTrace I).continuous.comp_continuousOn (reg.1.pow n)
  intro t ht
  have h := (v t (interior_subset ht)).1.1
  have z : ∀ r ∈ levels h, reading (block h r) (deriv A t) = 0 := by
    intro r hr
    rw [reading,q t ht r hr,Complex.zero_re]
  exact stationary_trace_power (reg.2 t ht).hasDerivAt n (vanishing_power_pairing h _ z _)

end Unified.Window
