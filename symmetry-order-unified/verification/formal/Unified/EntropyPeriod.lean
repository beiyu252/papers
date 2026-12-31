import Unified.ContinuationChain
import Unified.SheetContinuation

/-!
Continue the entropy identity as an identity of germs. A period of
a closed chain on returning to the original root tuple gives an
integer linear relation on that tuple throughout a neighborhood.
-/
noncomputable section
namespace Unified.Monodromy

open Filter Topology BranchModel LogPeriods

variable {I : Type} [Fintype I]

structure Element (P : I → Curve) (z : ℂ) (l : I → ℂ) (L : I → ℂ → ℂ) : Prop where
  hol : ∀ i, AnalyticAt ℂ (L i) z
  source : logs L z = l
  roots : ∀ i, ∀ᶠ u in 𝓝 z, atPoint (P i) u (Complex.exp (L i u)) = 0

def Entropic (P : I → Curve) (c z : ℂ) (l : I → ℂ) : Prop :=
  ∃ L, Element P z l L ∧ ∀ᶠ u in 𝓝 z, entropy L u = c

variable {P : I → Curve} {c z w : ℂ} {l m : I → ℂ} {L M : I → ℂ → ℂ}

theorem Element.same (h : Element P z l L) (g : Element P z l M) (hr : Reg P z) :
    ∀ᶠ u in 𝓝 z, ∀ i, L i u = M i u :=
  eventually_all.mpr fun i => unique_log (x := id) (hr i) continuousAt_id
    (h.hol i).continuousAt (g.hol i).continuousAt (congrFun (h.source.trans g.source.symm) i)
    (h.roots i) (g.roots i)

theorem Element.entropy_eq (h : Element P z l L) (hr : Reg P z) (he : Entropic P c z l) :
    ∀ᶠ u in 𝓝 z, entropy L u = c := by
  obtain ⟨M,g,hc⟩ := he
  filter_upwards [h.same g hr,hc] with u hu eu
  simpa only [entropy,hu] using eu

omit [Fintype I] in
theorem on_chart {U : Set ℂ} (ho : IsOpen U) (hz : z ∈ U)
    (h : ∀ i, LogSection (P i) id U (L i)) : Element P z (logs L z) L :=
  ⟨fun i => (h i).hol _ hz,rfl,fun i =>
    Filter.eventually_of_mem (ho.mem_nhds hz) (h i).root⟩

theorem Chain.entropic (h : Chain P z l w m) (he : Entropic P c z l) :
    Entropic P c w m := by
  induction h with
  | refl => exact he
  | @chart U z w ho hc hz hw hr L hl =>
    have an : AnalyticOnNhd ℂ (entropy L) U :=
      fun _ h => entropy_hol (fun i => (hl i).hol _ h)
    have loc := (on_chart ho hz hl).entropy_eq (hr _ hz) he
    have eq := an.eqOn_of_preconnected_of_eventuallyEq (analyticOnNhd_const (v := c)) hc hz loc
    exact ⟨L,on_chart ho hw hl,Filter.eventually_of_mem (ho.mem_nhds hw) (fun _ h => eq h)⟩
  | trans _ _ h e => exact e (h he)

theorem period_relation (hr : Reg P z) (h : Element P z l L)
    (he : ∀ᶠ u in 𝓝 z, entropy L u = c) {n : I → ℤ} (hn : Returns P z l n) :
    ∀ᶠ u in 𝓝 z, moment n L u = 0 := by
  let M (i : I) (u : ℂ) := L i u + n i * period
  have g : Element P z (translate n l) M := by
    refine ⟨fun i => (h.hol i).fun_add analyticAt_const,by rw [← h.source]; rfl,?_⟩
    intro i
    simp only [M,exp_shift]
    exact h.roots i
  have hm := g.entropy_eq hr (Chain.entropic hn ⟨L,h,he⟩)
  filter_upwards [hm,he] with u m e
  apply mul_right_cancel₀ period_ne
  rw [zero_mul]
  calc
    _ = entropy M u - entropy L u := by
      unfold entropy moment M
      rw [Finset.sum_mul,← Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl
      intro i _
      rw [exp_shift]
      ring
    _ = 0 := by rw [m,e,sub_self]

end Unified.Monodromy
