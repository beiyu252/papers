import Unified.LogPeriods

/-!
Continue every entropy identity on an open connected disc. Integer
relations are transported in the reverse direction by the same identity
theorem. The direction matters because a new relation is tested at the
endpoint of a continuation.
-/
noncomputable section
namespace Unified.LogPeriods

open Filter Topology Finset BranchModel

variable {I : Type} [Fintype I] {P : I → Curve} {k : I → ℤ}
  {c z : ℂ} {L : I → ℂ → ℂ} {U : Set ℂ}

theorem height_hol (k : I → ℤ) (hl : ∀ i, AnalyticAt ℂ (L i) z) :
    AnalyticAt ℂ (height k L) z :=
  univ.analyticAt_fun_sum (fun i _ => analyticAt_const.fun_mul (hl i))

theorem moment_hol (n : I → ℤ) (hl : ∀ i, AnalyticAt ℂ (L i) z) :
    AnalyticAt ℂ (moment n L) z :=
  univ.analyticAt_fun_sum (fun i _ => analyticAt_const.fun_mul (hl i).cexp)

theorem entropy_hol (hl : ∀ i, AnalyticAt ℂ (L i) z) :
    AnalyticAt ℂ (entropy L) z :=
  univ.analyticAt_fun_sum (fun i _ => (hl i).cexp.fun_mul (hl i))

theorem replace_germs {M : I → ℂ → ℂ} (hr : ∀ i, Regular (P i) z)
    (hl : Sheet P k c z L) (an : ∀ i, AnalyticAt ℂ (M i) z)
    (rt : ∀ i, ∀ᶠ u in 𝓝 z, atPoint (P i) u (Complex.exp (M i u)) = 0)
    (eq : ∀ i, M i z = L i z) : Sheet P k c z M := by
  have same : ∀ᶠ w in 𝓝 z, ∀ i, M i w = L i w :=
    eventually_all.mpr fun i => unique_log (x := id) (hr i) continuousAt_id
      (an i).continuousAt (hl.hol i).continuousAt (eq i) (rt i) (hl.roots i)
  refine ⟨an,rt,?_,?_,?_⟩
  · filter_upwards [same,hl.conserved] with w h he
    simpa only [entropy,h] using he
  · filter_upwards [same,hl.product] with w h he
    simpa only [height,h] using he
  · intro n hn
    apply hl.relations n
    filter_upwards [same,hn] with w h he
    simpa only [moment,h] using he

theorem propagate (ho : IsOpen U) (hc : IsPreconnected U) (hz : z ∈ U)
    (an : ∀ i, AnalyticOnNhd ℂ (L i) U)
    (rt : ∀ i, ∀ w ∈ U, atPoint (P i) w (Complex.exp (L i w)) = 0)
    (hl : Sheet P k c z L) : ∀ w ∈ U, Sheet P k c w L := by
  have ae : AnalyticOnNhd ℂ (entropy L) U := fun _ h => entropy_hol (fun i => an i _ h)
  have ap : AnalyticOnNhd ℂ (fun w => Complex.exp (height k L w)) U :=
    fun _ h => (height_hol k (fun i => an i _ h)).cexp
  have he := ae.eqOn_of_preconnected_of_eventuallyEq (analyticOnNhd_const (v := c)) hc hz
    hl.conserved
  have hp := ap.eqOn_of_preconnected_of_eventuallyEq analyticOnNhd_id hc hz hl.product
  intro w hw
  refine ⟨fun i => an i w hw,fun i => ?_,?_,?_,?_⟩
  · filter_upwards [ho.mem_nhds hw] with u hu
    exact rt i u hu
  · filter_upwards [ho.mem_nhds hw] with u hu
    exact he hu
  · filter_upwards [ho.mem_nhds hw] with u hu
    exact hp hu
  · intro n hn
    have am : AnalyticOnNhd ℂ (moment n L) U := fun _ h => moment_hol n (fun i => an i _ h)
    have eq := am.eqOn_of_preconnected_of_eventuallyEq (analyticOnNhd_const (v := 0)) hc hw hn
    apply hl.relations n
    filter_upwards [ho.mem_nhds hz] with u hu
    exact eq hu

theorem extend_sheet (ho : IsOpen U) (hc : IsPreconnected U) (hz : z ∈ U)
    (hr : ∀ i, Regular (P i) z) (cover : ∀ i, Extends (P i) U) (hl : Sheet P k c z L) :
    ∃ M : I → ℂ → ℂ, (∀ i, M i z = L i z) ∧ ∀ u ∈ U, Sheet P k c u M := by
  choose M an eq r using fun i => cover i z hz (hr i) (L i z) (hl.roots i).self_of_nhds
  have h := replace_germs hr hl (fun i => an i z hz)
    (fun i => by filter_upwards [ho.mem_nhds hz] with u hu; exact r i u hu) eq
  exact ⟨M,eq,propagate ho hc hz an r h⟩

end Unified.LogPeriods
