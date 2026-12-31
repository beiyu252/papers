import Unified.RealSheet
import Unified.IntegralCoordinates

/-!
Integer powers annihilating the additive relations among the branches
give a constant product. No finite-sheetedness of logarithms is assumed.
-/
noncomputable section
namespace Unified.ProductParameter

open Finset Filter Topology Germs BranchModel LogPeriods IntermediateField Metric

variable {I : Type} [Fintype I] {a b : ℝ} {k : I → ℤ} {f : I → ℝ → ℝ}

theorem relation {U : Set ℝ} (ho : IsOpen U) (hc : IsPreconnected U)
    (ha : a ∈ U) (hb : b ∈ U) (hf : ∀ i, AnalyticOnNhd ℝ (f i) U)
    (hk : Perp (fun i => realGerm (hf i a ha)) k)
    (n : I → ℤ) (he : ∀ᶠ t in 𝓝 b, ∑ i, (n i : ℂ) * (f i t : ℂ) = 0) :
    ∑ i, k i * n i = 0 := by
  have an : AnalyticOnNhd ℝ (fun t => ∑ i, (n i : ℂ) * (f i t : ℂ)) U :=
    fun t ht => univ.analyticAt_fun_sum fun i _ =>
      analyticAt_const.fun_mul (complex_analytic (hf i t ht))
  have e := (travel ho hc ha hb an he).filter_mono (nhdsWithin_le_nhds (s := Set.Ioi a))
  apply hk n
  have r := (rep_iff (sum_rep univ _ _ (fun i =>
      mul_rep (const_rep a (n i : ℂ)) (Germs.value (hf i a ha)))) (zero_rep a)).mpr e
  simpa only [map_intCast,zsmul_eq_mul] using r

theorem obstruction (hf : ∀ i, AnalyticAt ℝ (f i) a) (hp : ∀ i, 0 < f i a)
    {c : ℝ} (he : ∃ᶠ t in 𝓝[≠] a, ∑ i, f i t * Real.log (f i t) = c)
    (hk : Perp (fun i => realGerm (hf i)) k)
    {H : G a} (rep : Rep H (fun t => (coord f k t : ℂ))) (ht : Transcendental ℂ H)
    (alg : ∀ i, IsAlgebraic ℂ⟮H⟯ (realGerm (hf i))) : False := by
  choose P cert eq using fun i =>
    local_equation ht (alg i) (positive_ne (hf i) (hp i)) rep (Germs.value (hf i))
  have an : AnalyticAt ℝ (fun t => ∑ i, f i t * Real.log (f i t)) a :=
    univ.analyticAt_fun_sum fun i _ => (hf i).fun_mul (log_analytic (hf i) (hp i).ne')
  have ec := (an.frequently_eq_iff_eventually_eq (analyticAt_const (v := c))).mp he
  have loc : ∀ᶠ t in 𝓝 a, ∀ i, AnalyticAt ℝ (f i) t ∧ 0 < f i t :=
    eventually_all.mpr fun i => (hf i).eventually_analyticAt.and
      ((hf i).continuousAt.eventually (lt_mem_nhds (hp i)))
  obtain ⟨r,hr,good⟩ := Metric.mem_nhds_iff.mp loc
  let U := ball a r
  have ha : a ∈ U := mem_ball_self hr
  have ho : IsOpen U := isOpen_ball
  have hc : IsPreconnected U := (convex_ball a r).isPreconnected
  have fa (i) : AnalyticOnNhd ℝ (f i) U := fun _ hu => (good hu i).1
  have pp (t : ℝ) (hu : t ∈ U) (i : I) : 0 < f i t := (good hu i).2
  have ah : AnalyticOnNhd ℝ (coord f k) U := fun t hu =>
    coord_analytic (fun i => fa i t hu) (pp t hu) k
  have regular_times := avoid rep ht (ah a ha) (circles cert)
  obtain ⟨b,hb⟩ := ordinary ((regular_times.and (eventually_all.mpr eq)).and
    ((ec.and (eventually_mem_set.mpr (ho.mem_nhds ha))).filter_mono nhdsWithin_le_nhds))
  have mem : b ∈ U := hb.self_of_nhds.2.2
  have reg : RegularCircle P ‖(coord f k b : ℂ)‖ := by
    rw [Complex.norm_real,Real.norm_of_nonneg (coord_pos (pp b mem) k).le]
    exact hb.self_of_nhds.1.1
  obtain ⟨v,hv⟩ := from_real (g := fun t => (coord f k t : ℂ)) (c := c)
    (fun i => fa i b mem) (pp b mem) (complex_analytic (ah b mem)).continuousAt
    (accumulate rep ht ho hc ha mem ah) (reg _ rfl)
    (fun i => hb.mono fun _ h => h.1.2 i) (hb.mono fun _ h => h.2.1)
    (fun _ => rfl) (relation ho hc ha mem fa hk)
  exact loop reg hv

theorem constant_product (hf : ∀ i, AnalyticAt ℝ (f i) a) (hp : ∀ i, 0 < f i a)
    {z : G a} (alg : ∀ i, IsAlgebraic ℂ⟮z⟯ (realGerm (hf i)))
    {c : ℝ} (he : ∃ᶠ t in 𝓝[≠] a, ∑ i, f i t * Real.log (f i t) = c)
    (hk : Perp (fun i => realGerm (hf i)) k) :
    time a (∏ i, realGerm (hf i) ^ k i) = 0 := by
  by_contra hn
  have ht : Transcendental ℂ (∏ i, realGerm (hf i) ^ k i) :=
    fun ha => hn (DiffField.kills_algebraic (time a) (constants a).1 ha)
  exact obstruction hf hp he hk (coord_rep hf k) ht
    (fun i => exchange ht (product_algebraic alg k) (alg i))

end Unified.ProductParameter
