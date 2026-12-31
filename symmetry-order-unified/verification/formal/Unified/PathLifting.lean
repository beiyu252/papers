import Unified.PathMonodromy

/-!
Lift a prescribed continuous path, not just its endpoints. We keep
the labels and an arbitrary chosen vector of logarithms at time zero.
The proof continues across local trivializing discs in both directions.
-/
noncomputable section
namespace Unified.Monodromy

open Set Filter Metric Topology BranchModel

variable {I : Type}

def LiftTo (P : I → Curve) (γ : ℝ → ℂ) (l : I → ℂ) (t : ℝ) : Prop :=
  ∃ F : ℝ → I → ℂ, F 0 = l ∧ ContinuousOn F (Icc 0 t) ∧
    ∀ s ∈ Icc 0 t, Root P (γ s) (F s)

variable {P : I → Curve} {γ : ℝ → ℂ} {l : I → ℂ} {s t : ℝ}

theorem LiftTo.forward (h : LiftTo P γ l s) (hs : 0 ≤ s) (st : s ≤ t)
    (cg : ContinuousOn γ (Icc s t)) {U : Set ℂ} (d : Disk P U)
    (sub : MapsTo γ (Icc s t) U) : LiftTo P γ l t := by
  classical
  obtain ⟨F,e,c,r⟩ := h
  obtain ⟨G,hg,g⟩ := d.element (sub (left_mem_Icc.mpr st)) (r s (right_mem_Icc.mpr hs))
  let H := (Icc 0 s).piecewise F (logs G ∘ γ)
  have left : EqOn H F (Icc 0 s) := piecewise_eqOn _ _ _
  have right : EqOn H (logs G ∘ γ) (Icc s t) := by
    intro x hx
    by_cases h : x ∈ Icc 0 s
    · have ex : x = s := le_antisymm h.2 hx.1
      rw [left h,ex]
      exact hg.symm
    exact piecewise_eq_of_notMem _ _ _ h
  have c' : ContinuousOn (logs G) U :=
    continuousOn_pi.mpr fun i => (g i).hol.continuousOn
  refine ⟨H,(left (left_mem_Icc.mpr hs)).trans e,?_⟩
  rw [← Icc_union_Icc_eq_Icc hs st]
  refine ⟨(c.congr left).union_of_isClosed ((c'.comp cg sub).congr right)
    isClosed_Icc isClosed_Icc,?_⟩
  rintro x (hx|hx)
  · rw [left hx]; exact r _ hx
  rw [right hx]
  exact fun i => (g i).root _ (sub hx)

theorem LiftTo.move (h : LiftTo P γ l s) (hs : 0 ≤ s)
    (cg : ContinuousOn γ (Icc s t)) {U : Set ℂ} (d : Disk P U)
    (sub : MapsTo γ (Icc s t) U) : LiftTo P γ l t := by
  rcases le_total s t with st|st
  · exact h.forward hs st cg d sub
  obtain ⟨F,e,c,r⟩ := h
  have hst := Icc_subset_Icc (le_refl (0:ℝ)) st
  exact ⟨F,e,c.mono hst,fun _ hx => r _ (hst hx)⟩

theorem path_lift [Fintype I] (good : Good P) (cg : ContinuousOn γ (Icc 0 1))
    (reg : ∀ t ∈ Icc (0:ℝ) 1, Reg P (γ t)) (init : Root P (γ 0) l) :
    LiftTo P γ l 1 := by
  have localEq (t) (ht : t ∈ Icc (0:ℝ) 1) :
      ∀ᶠ s in 𝓝[Icc (0:ℝ) 1] t, LiftTo P γ l t ↔ LiftTo P γ l s := by
    obtain ⟨U,hu,d⟩ := good.disk (reg _ ht)
    obtain ⟨r,hr,h⟩ := Metric.mem_nhdsWithin_iff.mp
      ((cg _ ht).preimage_mem_nhdsWithin (d.op.mem_nhds hu))
    have ht' : t ∈ ball t r := mem_ball_self hr
    filter_upwards [self_mem_nhdsWithin,
      mem_nhdsWithin_of_mem_nhds (ball_mem_nhds t hr)] with s hs bs
    have ts := Icc_subset_Icc ht.1 hs.2
    have st := Icc_subset_Icc hs.1 ht.2
    have c := (convex_ball t r).ordConnected
    exact ⟨fun e => e.move ht.1 (cg.mono ts) d (fun _ hx => h ⟨c.out ht' bs hx,ts hx⟩),
      fun e => e.move hs.1 (cg.mono st) d (fun _ hx => h ⟨c.out bs ht' hx,st hx⟩)⟩
  have base : LiftTo P γ l 0 := by
    refine ⟨fun _ => l,rfl,continuousOn_const,fun t h => ?_⟩
    rw [le_antisymm h.2 h.1]
    exact init
  exact (isPreconnected_Icc.induction₂ (fun s t => LiftTo P γ l s ↔ LiftTo P γ l t)
    localEq (fun _ _ _ _ _ _ h e => h.trans e) (fun _ _ _ _ e => e.symm)
    (left_mem_Icc.mpr zero_le_one) (right_mem_Icc.mpr zero_le_one)).mp base

end Unified.Monodromy
