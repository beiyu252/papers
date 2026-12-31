import Unified.ReachableTuples

/-!
The chart-chain definition is equivalent to path connectivity in the
space of regular logarithm tuples. In particular the return periods
are exactly the increments of actual lifts of closed base paths.
-/
noncomputable section
namespace Unified.Monodromy

open Set Filter Topology BranchModel

variable {I : Type}

def totalSpace (P : I → Curve) : Set (ℂ × (I → ℂ)) :=
  {x | Reg P x.1 ∧ Root P x.1 x.2}

variable {P : I → Curve} {z w : ℂ} {l m : I → ℂ}

theorem Chain.regular (h : Chain P z l w m) (hz : Reg P z) : Reg P w := by
  induction h with
  | refl => exact hz
  | chart _ _ _ hw hr _ _ => exact hr _ hw
  | trans _ _ h e => exact e (h hz)

theorem Chain.joined (h : Chain P z l w m) (hz : Reg P z) (hl : Root P z l) :
    JoinedIn (totalSpace P) (z,l) (w,m) := by
  induction h with
  | refl => exact .refl ⟨hz,hl⟩
  | trans h _ ih ie => exact (ih hz hl).trans (ie (h.regular hz) (h.target hl))
  | @chart U z w ho hc hz' hw hr L g =>
    have j := (ho.isConnected_iff_isPathConnected.mp ⟨⟨_,hz'⟩,hc⟩).joinedIn _ hz' _ hw
    have c : ContinuousOn (fun u => (u,logs L u)) U := continuousOn_id.prodMk
      (continuousOn_pi.mpr (fun i => (g i).hol.continuousOn))
    refine (j.map_continuousOn c).mono ?_
    rintro _ ⟨u,hu,rfl⟩
    exact ⟨hr _ hu,fun i => (g i).root _ hu⟩

variable [Fintype I]

theorem chain_of_joined (good : Good P) (h : JoinedIn (totalSpace P) (z,l) (w,m)) :
    Chain P z l w m := by
  obtain ⟨γ,hγ⟩ := h
  have c (i : I) : Continuous (fun t => (γ t).2 i) :=
    (continuous_apply i).comp γ.continuous.snd
  have h := along (Z := fun t => (γ t).1) (L := fun i t => (γ t).2 i)
    good isOpen_univ isPreconnected_univ
    (fun _ _ => γ.continuous.fst.continuousAt) (fun t _ => (hγ t).1)
    (fun i _ _ => (c i).continuousAt) (fun t _ => (hγ t).2) (mem_univ 0) (mem_univ 1)
  simpa only [γ.source,γ.target] using h

theorem chain_iff_joined (good : Good P) (hz : Reg P z) (hl : Root P z l) :
    Chain P z l w m ↔ JoinedIn (totalSpace P) (z,l) (w,m) :=
  ⟨fun h => h.joined hz hl,chain_of_joined good⟩

theorem returns_iff (good : Good P) (hz : Reg P z) (hl : Root P z l) (n : I → ℤ) :
    Returns P z l n ↔ JoinedIn (totalSpace P) (z,l) (z,translate n l) :=
  chain_iff_joined good hz hl

end Unified.Monodromy
