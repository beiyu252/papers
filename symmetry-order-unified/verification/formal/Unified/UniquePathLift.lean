import Unified.PathLifting

/-!
Uniqueness of the entire lift and analytic germs along it. The base path
need only be continuous. Holomorphy is in the complex base variable.
-/
noncomputable section
namespace Unified.Monodromy

open Set Filter Topology BranchModel

variable {I : Type} [Fintype I] {P : I → Curve} {l : I → ℂ}
    {γ : unitInterval → ℂ} {F G : unitInterval → I → ℂ}

structure FollowsLog (P : I → Curve) (γ : unitInterval → ℂ) (l : I → ℂ)
    (F : unitInterval → I → ℂ) : Prop where
  initial : F 0 = l
  cont : Continuous F
  root : ∀ s, Root P (γ s) (F s)

theorem FollowsLog.unique (cg : Continuous γ) (reg : ∀ s, Reg P (γ s))
    (f : FollowsLog P γ l F) (g : FollowsLog P γ l G) : F = G := by
  have op : IsOpen {t | F t = G t} := by
    apply isOpen_iff_mem_nhds.mpr
    intro t ht
    have h : ∀ᶠ s in 𝓝 t, ∀ i, F s i = G s i :=
      eventually_all.mpr fun i => unique_log (x := γ) (u := fun s => F s i)
        (v := fun s => G s i) (reg _ i) cg.continuousAt
        ((continuous_apply i).comp f.cont).continuousAt
        ((continuous_apply i).comp g.cont).continuousAt (congrFun ht i)
        (Eventually.of_forall (fun s => f.root s i)) (Eventually.of_forall (fun s => g.root s i))
    exact h.mono fun _ e => funext e
  have cl : IsClopen {t | F t = G t} := ⟨isClosed_eq f.cont g.cont,op⟩
  have e := cl.eq_univ ⟨0,f.initial.trans g.initial.symm⟩
  exact funext fun t => show t ∈ {t | F t = G t} by rw [e]; exact mem_univ _

theorem FollowsLog.germs (f : FollowsLog P γ l F) (good : Good P)
    (cg : Continuous γ) (reg : ∀ s, Reg P (γ s)) (t : unitInterval) :
    ∃ (U : Set ℂ) (L : I → ℂ → ℂ), γ t ∈ U ∧ Disk P U ∧
      (∀ i, LogSection (P i) id U (L i)) ∧ ∀ᶠ s in 𝓝 t, logs L (γ s) = F s := by
  obtain ⟨U,h,d⟩ := good.disk (reg t)
  obtain ⟨L,e,m⟩ := d.element h (f.root t)
  have near : ∀ᶠ s in 𝓝 t, γ s ∈ U := cg.continuousAt.preimage_mem_nhds (d.op.mem_nhds h)
  have same : ∀ᶠ s in 𝓝 t, ∀ i, L i (γ s) = F s i :=
    eventually_all.mpr fun i => unique_log (x := γ) (u := fun s => L i (γ s))
      (v := fun s => F s i) (reg _ i) cg.continuousAt
      (((m i).hol _ h).continuousAt.comp cg.continuousAt) ((continuous_apply i).comp f.cont).continuousAt
      (congrFun e i) (near.mono fun _ hs => (m i).root _ hs)
      (Eventually.of_forall (fun s => f.root s i))
  exact ⟨U,L,h,d,m,same.mono fun _ e' => funext e'⟩

theorem unique_path (good : Good P) (cg : Continuous γ) (reg : ∀ s, Reg P (γ s))
    (init : Root P (γ 0) l) : ∃! F, FollowsLog P γ l F := by
  let p := projIcc (0:ℝ) 1 zero_le_one
  have hp (t : unitInterval) : p t = t := projIcc_of_mem _ t.property
  have h0 : p 0 = 0 := hp 0
  have c : Continuous (γ ∘ p) := cg.comp continuous_projIcc
  have r : Root P ((γ ∘ p) 0) l := by rw [Function.comp_apply,h0]; exact init
  obtain ⟨L,e,m,h⟩ := path_lift good c.continuousOn (fun _ _ => reg _) r
  have f : FollowsLog P γ l (fun t => L t) := by
    refine ⟨e,m.restrict,fun s => ?_⟩
    have a := h _ s.property
    rw [Function.comp_apply,hp] at a
    exact a
  exact ⟨_,f,fun _ g => g.unique cg reg f⟩

end Unified.Monodromy
