import Unified.SampleChart

/-!
Sampled real analytic splitting, including arbitrary collisions. A shift
removes the zero flags in the chart. Two different linear combinations
then recover the original tuple without inverting a singular polynomial.
-/
noncomputable section
namespace Unified.Splitting

open Filter Topology Finset SpectralChart

variable {I : Type} [Fintype I] {a : ℝ} {p q : Tuple I} {x : I → ℝ} {u : Ultrafilter ℝ}

theorem separated_branches (m : MomentAnalytic p) (hu : (u : Filter ℝ) ≤ 𝓝[≠] a)
    (e : Expr p a q) (l : Tendsto q (u : Filter ℝ) (𝓝 x))
    (same : ∀ᶠ t in (u : Filter ℝ), ∀ i j, x i = x j → p t i = p t j) :
    Branches q u a := by
  obtain ⟨d,hd⟩ := (Set.finite_range x).exists_notMem
  let r : Tuple I := fun t i => q t i - d
  let y : I → ℝ := fun i => x i - d
  have er : Expr p a r := e.sub (Expr.const (MeromorphicAt.const d a))
  have tr : Tendsto r (u : Filter ℝ) (𝓝 y) := tendsto_pi_nhds.mpr fun i =>
    (tendsto_pi_nhds.mp l i).sub tendsto_const_nhds
  have ny (i) : y i ≠ 0 := sub_ne_zero.mpr (fun h => hd ⟨i,h⟩)
  have nr := Filter.eventually_all.mpr fun i => (tendsto_pi_nhds.mp tr i).eventually_ne (ny i)
  have rev : ∀ᶠ t in (u : Filter ℝ), ∀ i j, y i ≠ y j → r t i ≠ r t j := by
    refine Filter.eventually_all.mpr fun i => Filter.eventually_all.mpr fun j =>
      Filter.eventually_all.mpr fun ne => ?_
    have z := ((tendsto_pi_nhds.mp tr i).sub (tendsto_pi_nhds.mp tr j)).eventually_ne
      (sub_ne_zero.mpr ne)
    exact z.mono fun _ h => sub_ne_zero.mp h
  have pat : ∀ᶠ t in (u : Filter ℝ), Recurring.pattern (r t) = Recurring.pattern y := by
    filter_upwards [same,nr,rev] with t ht nt rt
    apply Prod.ext
    · exact Set.ext fun i => iff_of_false (nt i) (ny i)
    · exact Set.ext fun z => show r t z.1 = r t z.2 ↔ y z.1 = y z.2 from
        ⟨fun he => by_contra (fun h => rt _ _ h he),fun he =>
          er.same (ht _ _ (sub_left_inj.mp he))⟩
  obtain ⟨f,hf,ef⟩ := inverse_chart m hu er tr pat
  refine ⟨fun i t => f i t + d,fun i => (hf i).fun_add analyticAt_const,?_⟩
  filter_upwards [ef] with t ht i
  exact (congrArg (· + d) (ht i)).trans (sub_add_cancel _ _)

theorem split_samples (m : MomentAnalytic p) (hu : (u : Filter ℝ) ≤ 𝓝[≠] a) :
    Branches p u a := by
  obtain ⟨q,y,hq,tq,sep⟩ := separator m hu
  obtain ⟨x,tp⟩ := base_limit hu m
  obtain ⟨c,nc,hc⟩ := combine y x
  obtain ⟨f,hf,ef⟩ := separated_branches m hu hq tq sep
  let r : Tuple I := fun t i => q t i + c * p t i
  let z : I → ℝ := fun i => y i + c * x i
  have er : Expr p a r := hq.add (Expr.base.scale (MeromorphicAt.const c a))
  have tr : Tendsto r (u : Filter ℝ) (𝓝 z) := tendsto_pi_nhds.mpr fun i =>
    (tendsto_pi_nhds.mp tq i).add (tendsto_const_nhds.mul (tendsto_pi_nhds.mp tp i))
  have sr : ∀ᶠ t in (u : Filter ℝ), ∀ i j, z i = z j → p t i = p t j :=
    sep.mono fun _ ht i j eq => ht i j (hc i j eq).1
  obtain ⟨g,hg,eg⟩ := separated_branches m hu er tr sr
  refine ⟨fun i t => (g i t - f i t) * c⁻¹,
    fun i => ((hg i).fun_sub (hf i)).fun_mul analyticAt_const,?_⟩
  filter_upwards [ef,eg] with t et gt i
  simp only [gt i,et i,r,add_sub_cancel_left]
  field_simp

end Unified.Splitting
