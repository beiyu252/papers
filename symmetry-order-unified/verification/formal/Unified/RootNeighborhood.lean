import Unified.HolomorphicRoot

/-!
An actual continuation neighbourhood, uniform in the starting sheet and
the chosen logarithm. The uniformity is needed for transport in both
directions. No logarithm is assumed to have finitely many values.
-/
noncomputable section
namespace Unified.BranchModel

open Filter Topology Set

variable {p : Curve} {z : ℂ}

theorem unique_log {T : Type} [TopologicalSpace T] {t : T} {x u v : T → ℂ}
    (hr : Regular p (x t)) (cx : ContinuousAt x t) (cu : ContinuousAt u t)
    (cv : ContinuousAt v t) (uv : u t = v t)
    (hu : ∀ᶠ s in 𝓝 t, atPoint p (x s) (Complex.exp (u s)) = 0)
    (hv : ∀ᶠ s in 𝓝 t, atPoint p (x s) (Complex.exp (v s)) = 0) :
    u =ᶠ[𝓝 t] v := by
  obtain ⟨g,_,_,_,inv⟩ := log_chart hr hu.self_of_nhds
  have inv' := inv
  rw [uv] at inv'
  filter_upwards [(cx.prodMk cu).eventually inv,(cx.prodMk cv).eventually inv',hu,hv]
    with s h k a b
  exact (h a).symm.trans (k b)

theorem separate {J : Type} [Finite J] (f : J → ℂ → ℂ)
    (hc : ∀ j, ContinuousAt (f j) z)
    (hd : Function.Injective (fun j => f j z)) :
    ∀ᶠ u in 𝓝 z, Function.Injective (fun j => f j u) := by
  have h : ∀ᶠ u in 𝓝 z, ∀ i j : J, i ≠ j → f i u ≠ f j u := by
    refine eventually_all.mpr fun i => eventually_all.mpr fun j => ?_
    by_cases e : i = j
    · exact Eventually.of_forall fun _ hij => (hij e).elim
    have hn := ((hc i).sub (hc j)).eventually_ne (sub_ne_zero.mpr (mt (@hd i j) e))
    exact hn.mono fun _ h' _ => sub_ne_zero.mp h'
  exact h.mono fun _ hu i j he => by_contra fun hij => hu i j hij he

def Extends (p : Curve) (U : Set ℂ) : Prop :=
  ∀ z ∈ U, Regular p z → ∀ L : ℂ, atPoint p z (Complex.exp L) = 0 →
    ∃ g : ℂ → ℂ, AnalyticOnNhd ℂ g U ∧ g z = L ∧
      ∀ u ∈ U, atPoint p u (Complex.exp (g u)) = 0

theorem restrict {U V : Set ℂ} (h : Extends p U) (sub : V ⊆ U) : Extends p V := by
  intro u hu hr L hL
  obtain ⟨g,hg,e,h⟩ := h u (sub hu) hr L hL
  exact ⟨g, hg.mono sub,e,fun _ h' => h _ (sub h')⟩

theorem neighborhood (hr : Regular p z) : ∃ U ∈ 𝓝 z, Extends p U := by
  classical
  let J := ↥(rootsAt p z)
  have init (j : J) : atPoint p z (Complex.exp (Complex.log j.val)) = 0 := by
    have hj := (mem_rootsAt hr).mp j.2
    rwa [Complex.exp_log (root_ne hr hj)]
  choose g hg using fun j => log_chart hr (init j)
  let r (j : J) (w : ℂ) := Complex.exp (g j w)
  have rz (j : J) : r j z = j.val := by
    unfold r
    rw [(hg j).2.1,Complex.exp_log (root_ne hr ((mem_rootsAt hr).mp j.2))]
  have hj : Function.Injective (fun j => r j z) := by
    simp only [rz]
    exact Subtype.val_injective
  let U := {u | (∀ j, AnalyticAt ℂ (g j) u) ∧ (∀ j, atPoint p u (r j u) = 0) ∧
    Function.Injective (fun j => r j u)}
  have hu : U ∈ 𝓝 z := (eventually_all.mpr fun j => (hg j).1.eventually_analyticAt).and
    ((eventually_all.mpr fun j => (hg j).2.2.1).and
      (separate r (fun j => (hg j).1.cexp.continuousAt) hj))
  refine ⟨U,hu,?_⟩
  intro w hw rw' L hL
  let b (j : J) : rootsAt p w := ⟨r j w,(mem_rootsAt rw').mpr (hw.2.1 j)⟩
  have onto : Function.Surjective b :=
    ((Fintype.bijective_iff_injective_and_card b).mpr
      ⟨fun i j e => hw.2.2 (congrArg Subtype.val e),
        by rw [Fintype.card_coe,Fintype.card_coe,count hr,count rw']⟩).2
  obtain ⟨j,ej⟩ := onto ⟨_,(mem_rootsAt rw').mpr hL⟩
  have eq : Complex.exp (g j w) = Complex.exp L := congrArg Subtype.val ej
  let d := L - g j w
  have ed : Complex.exp d = 1 := by
    unfold d
    rw [Complex.exp_sub,eq,div_self (Complex.exp_ne_zero _)]
  refine ⟨fun u => g j u + d,fun _ h => (h.1 j).fun_add analyticAt_const,
    by dsimp [d]; ring,?_⟩
  intro u h
  rw [Complex.exp_add,ed,mul_one]
  exact h.2.1 j

end Unified.BranchModel
