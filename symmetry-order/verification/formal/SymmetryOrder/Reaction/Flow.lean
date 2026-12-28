import Mathlib.Analysis.ODE.PicardLindelof
import Mathlib.Analysis.ODE.Gronwall
import Mathlib.Analysis.Calculus.MeanValue

noncomputable section

open Set Topology Filter

namespace SymmetryOrder.Reaction.Flow

/-!
# Isolated solutions on any open connected time interval

Regularity is checked on substituted states, without asking whether
a solution map already exists or whether it preserves a quantity.
-/

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {F : E → E} {J : Set ℝ} {x y u v : ℝ → E} {s : ℝ}

def motion (J : Set ℝ) (F : E → E) (x u : ℝ → E) :=
  ∀ t ∈ J, HasDerivAt x (F (x t) + u t) t

def closed (J : Set ℝ) (u : ℝ → E) := ∀ t ∈ J, u t = 0

theorem remove (a : motion J F x u) (b : closed J u) (hs : s ∈ J) :
    HasDerivAt x (F (x s)) s := by
  simpa only [b s hs,add_zero] using a s hs

theorem near (reg : ContDiffAt ℝ 1 F (x s)) (o : IsOpen J)
    (a : motion J F x u) (b : motion J F y v) (c : closed J u) (d : closed J v)
    (hs : s ∈ J) (e : x s = y s) : x =ᶠ[𝓝 s] y := by
  obtain ⟨K,W,hW,k⟩ := reg.exists_lipschitzOnWith
  have xu := (remove a c hs).continuousAt
  have yu := (remove b d hs).continuousAt
  refine ODE_solution_unique_of_eventually (v := fun _ => F)
    (s := fun _ => W) (K := K) (Eventually.of_forall fun _ => k) ?_ ?_ e
  · filter_upwards [o.mem_nhds hs,xu.preimage_mem_nhds hW] with t ht hw
    exact ⟨remove a c ht,hw⟩
  · rw [e] at hW
    filter_upwards [o.mem_nhds hs,yu.preimage_mem_nhds hW] with t ht hw
    exact ⟨remove b d ht,hw⟩

theorem isolated (reg : ∀ t ∈ J, ContDiffAt ℝ 1 F (x t)) (o : IsOpen J)
    (j : IsPreconnected J) (a : motion J F x u) (b : motion J F y v)
    (c : closed J u) (d : closed J v) (hs : s ∈ J) (e : x s = y s) :
    EqOn x y J := by
  let U := {t ∈ J | x t = y t}
  let V := {t ∈ J | x t ≠ y t}
  have l : IsOpen U := by
    rw [isOpen_iff_mem_nhds]
    rintro t ⟨h,ht⟩
    exact inter_mem (o.mem_nhds h) (near (reg t h) o a b c d h ht)
  have k : IsOpen V := by
    rw [isOpen_iff_mem_nhds]
    rintro t ⟨h,ht⟩
    have q := (remove a c h).continuousAt.sub (remove b d h).continuousAt
    have w : (x-y) t ≠ 0 := sub_ne_zero.mpr ht
    filter_upwards [o.mem_nhds h,q.preimage_mem_nhds (isOpen_ne.mem_nhds w)] with z hz hw
    exact ⟨hz,sub_ne_zero.mp hw⟩
  have dis : Disjoint U V := Set.disjoint_left.mpr (fun _ p q => q.2 p.2)
  have cover : J ⊆ U ∪ V := by
    intro t h
    by_cases q : x t = y t
    · exact Or.inl ⟨h,q⟩
    exact Or.inr ⟨h,q⟩
  have sub := j.subset_left_of_subset_union l k dis cover ⟨s,hs,hs,e⟩
  exact fun _ h => (sub h).2

theorem solve [CompleteSpace E] {p : E} (reg : ContDiffAt ℝ 1 F p) (s : ℝ) :
    ∃ x : ℝ → E, x s = p ∧ ∃ ε > (0:ℝ), motion (Ioo (s-ε) (s+ε)) F x 0 := by
  obtain ⟨f,h,r,p,k⟩ :=
    reg.exists_forall_mem_closedBall_exists_eq_forall_mem_Ioo_hasDerivAt₀ s
  exact ⟨f,h,r,p,fun t ht => by simpa only [Pi.zero_apply,add_zero] using k t ht⟩

theorem steady (o : IsOpen J) (j : IsPreconnected J)
    (z : ∀ t ∈ J, HasDerivAt x 0 t) {t : ℝ} (a : s ∈ J) (b : t ∈ J) :
    x s = x t := by
  have h : motion J (fun _ => (0:E)) x 0 :=
    fun r hr => by simpa only [add_zero,Pi.zero_apply] using z r hr
  have k : motion J (fun _ => (0:E)) (fun _ => x s) 0 :=
    fun r _ => by simpa using hasDerivAt_const r (x s)
  exact (isolated (fun _ _ => contDiffAt_const) o j h k
    (fun _ _ => rfl) (fun _ _ => rfl) a rfl b).symm

end SymmetryOrder.Reaction.Flow
