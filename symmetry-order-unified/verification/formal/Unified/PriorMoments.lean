import Unified.ResolventTests

/-! A single accumulating prior set determines every moment of an injective
bounded coordinate, even if neither entropy is finite. -/
noncomputable section
namespace Unified.Pencil
open Filter Topology Set MeasureTheory

variable {c t : ℝ} {μ ν : Measure Axis} [IsFiniteMeasure μ] [IsFiniteMeasure ν]

def moment (μ : Measure Axis) (c : ℝ) (n : ℕ) (t : ℝ) :=
  ∫ s, coord c s ^ n * coord t s ∂μ

theorem moment_cont (μ : Measure Axis) [IsFiniteMeasure μ] (hc : c ∈ Ioo (0:ℝ) 1) (n : ℕ) :
    ContinuousAt (moment μ c n) c := by
  refine ContinuousOn.continuousAt (s := Ioo (0:ℝ) 1) ?_ (isOpen_Ioo.mem_nhds hc)
  rw [continuousOn_iff_continuous_restrict]
  letI : LocallyCompactSpace (Ioo (0:ℝ) 1) := isOpen_Ioo.isOpenEmbedding_subtypeVal.locallyCompactSpace
  let f := fun t : Ioo (0:ℝ) 1 => fun s : Axis => coord c s ^ n * coord t s
  have cf : Continuous (Function.uncurry f) := by
    apply Continuous.mul (((cont_coord hc).comp continuous_snd).pow n)
    refine (cont_delta.comp continuous_snd).div ?_ (fun p => (denom p.1.property p.2).ne')
    unfold complement
    fun_prop
  simpa only [setIntegral_univ] using
    (continuous_parametric_integral_of_continuous (μ := μ) cf isCompact_univ)

theorem moment_step (μ : Measure Axis) [IsFiniteMeasure μ] (hc : c ∈ Ioo (0:ℝ) 1)
    (ht : t ∈ Ioo (0:ℝ) 1) (n : ℕ) :
    moment μ c n t - moment μ c n c = (c-t) * moment μ c (n+1) t := by
  unfold moment
  have ci := (cont_coord hc).pow n
  rw [← integral_sub (finite_axis (ci.mul (cont_coord ht))) (finite_axis (ci.mul (cont_coord hc))),
    ← integral_const_mul]
  apply integral_congr_ae
  filter_upwards with s
  rw [← mul_sub,divided ht hc,pow_succ]
  ring

theorem interior_moments (hc : c ∈ Ioo (0:ℝ) 1) {l : Filter ℝ} [NeBot l]
    (hl : l ≤ 𝓝[≠] c)
    (h : ∀ᶠ t in l, (∫ s, coord t s ∂μ) = ∫ s, coord t s ∂ν)
    (n : ℕ) : (∫ s, coord c s ^ (n+1) ∂μ) = ∫ s, coord c s ^ (n+1) ∂ν := by
  have sub := hl.trans nhdsWithin_le_nhds
  have atc (k : ℕ) (eq : moment μ c k =ᶠ[l] moment ν c k) :
      moment μ c k c = moment ν c k c :=
    tendsto_nhds_unique (((moment_cont μ hc k).tendsto.mono_left sub).congr' eq)
      ((moment_cont ν hc k).tendsto.mono_left sub)
  have all (k : ℕ) : moment μ c k =ᶠ[l] moment ν c k := by
    induction k with
    | zero => simpa only [EventuallyEq,moment,pow_zero,one_mul] using h
    | succ k ih =>
      filter_upwards [ih, sub (isOpen_Ioo.mem_nhds hc),
        hl (self_mem_nhdsWithin : {c}ᶜ ∈ 𝓝[≠] c)] with t he ht ne
      apply mul_left_cancel₀ (sub_ne_zero.mpr (Ne.symm (show t ≠ c from ne)))
      rw [← moment_step μ hc ht,← moment_step ν hc ht,he,atc k ih]
  simpa only [pow_succ,moment] using atc n (all n)

end Unified.Pencil
