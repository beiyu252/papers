import Unified.RegularDisks

/-!
Any continuous lift over a connected parameter region belongs to one
continuation class. The accessible ordered root tuples form a finite
set even though the logarithms themselves need not do so.
-/
noncomputable section
namespace Unified.Monodromy

open Set Filter Topology BranchModel

variable {I : Type} [Fintype I] {P : I → Curve}

theorem along {T : Type} [TopologicalSpace T] {U : Set T}
    (good : Good P) (ho : IsOpen U) (hc : IsPreconnected U)
    {Z : T → ℂ} {L : I → T → ℂ}
    (cz : ∀ s ∈ U, ContinuousAt Z s) (hr : ∀ s ∈ U, Reg P (Z s))
    (cl : ∀ i s, s ∈ U → ContinuousAt (L i) s)
    (rt : ∀ s ∈ U, Root P (Z s) (fun i => L i s))
    {s t : T} (hs : s ∈ U) (ht : t ∈ U) :
    Chain P (Z s) (fun i => L i s) (Z t) (fun i => L i t) := by
  refine hc.induction₂ (fun x y => Chain P (Z x) (fun i => L i x) (Z y) (fun i => L i y))
    ?_ (fun _ _ _ _ _ _ h e => h.trans e) (fun _ _ _ _ h => h.symm) hs ht
  intro x hx
  obtain ⟨V,hv,d⟩ := good.disk (hr x hx)
  obtain ⟨M,e,hm,c⟩ := d.step hv (rt x hx)
  have mem : ∀ᶠ y in 𝓝 x, Z y ∈ V := (cz x hx).preimage_mem_nhds (d.op.mem_nhds hv)
  have eq : ∀ᶠ y in 𝓝 x, ∀ i, M i (Z y) = L i y := by
    refine eventually_all.mpr fun i => unique_log (x := Z) (u := fun y => M i (Z y))
      (hr _ hx i) (cz _ hx) (((hm i).hol _ hv).continuousAt.comp (cz _ hx))
      (cl i _ hx) (congrFun e i) (mem.mono fun _ h => (hm i).root _ h) ?_
    exact Filter.eventually_of_mem (ho.mem_nhds hx) (fun _ h => rt _ h i)
  filter_upwards [(mem.and eq).filter_mono nhdsWithin_le_nhds] with y hy
  have e' : logs M (Z y) = (fun i => L i y) := funext hy.2
  exact e' ▸ c _ hy.1

variable {a z : ℂ} {b l : I → ℂ}

def accessible (P : I → Curve) (a : ℂ) (b : I → ℂ) (z : ℂ) : Set (I → ℂ) :=
  {w | ∃ l, Chain P a b z l ∧ vals l = w}

theorem accessible_finite (hb : Root P a b) (hr : Reg P z) :
    (accessible P a b z).Finite := by
  classical
  let f (w : accessible P a b z) (i : I) : rootsAt (P i) z := by
    refine ⟨w.val i,(mem_rootsAt (hr i)).mpr ?_⟩
    obtain ⟨l,h,e⟩ := w.2
    rw [← e]
    exact h.target hb i
  refine Set.finite_coe_iff.mp (Finite.of_injective f ?_)
  intro u v e
  exact Subtype.ext (funext fun i => congrArg Subtype.val (congrFun e i))

open Classical in
def tuples (P : I → Curve) (a : ℂ) (b : I → ℂ) (z : ℂ) : Finset (I → ℂ) :=
  if h : (accessible P a b z).Finite then h.toFinset else ∅

theorem mem_tuples (hb : Root P a b) (hr : Reg P z) {w : I → ℂ} :
    w ∈ tuples P a b z ↔ ∃ l, Chain P a b z l ∧ vals l = w := by
  rw [tuples,dif_pos (accessible_finite hb hr),Set.Finite.mem_toFinset]
  rfl

end Unified.Monodromy
