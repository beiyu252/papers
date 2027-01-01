import Unified.DecisionRisk
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-! Reversibility from arbitrary finite prehistories of a spanning panel.
The inputs need not be the same at different depths. Neither a stationary
measure nor an inverse for the step is assumed. -/
noncomputable section
namespace Unified.Prehistory
open Set Filter Topology

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  {J : Type*} {p : J → E} {D : Set E} {F : E →L[ℂ] E}

def Deep (F : E →L[ℂ] E) (D : Set E) (p : J → E) : Prop :=
  ∀ j (n : ℕ), p j ∈ closure ((F^n) '' D)

theorem steps (step : MapsTo F D D) (n : ℕ) : MapsTo (F^n) D D := by
  induction n with
  | zero => rw [pow_zero]; exact fun _ hx => hx
  | succ n ih =>
    intro x hx
    rw [pow_succ',ContinuousLinearMap.mul_apply]
    exact step (ih hx)

theorem reachable (compact : IsCompact D) (deep : Deep F D p) (j : J) (n : ℕ) :
    ∃ y ∈ D, (F^n) y = p j := by
  have h := deep j n
  rw [((compact.image (F^n).continuous).isClosed).closure_eq] at h
  exact h

theorem limit_evaluation {H : ℕ → E →L[ℂ] E} {x : ℕ → E} {G : E →L[ℂ] E} {y : E}
    (h : Tendsto H atTop (𝓝 G)) (k : Tendsto x atTop (𝓝 y)) :
    Tendsto (fun n => H n (x n)) atTop (𝓝 (G y)) := by
  have cont : Continuous (fun pair : (E →L[ℂ] E) × E => pair.1 pair.2) :=
    continuous_fst.clm_apply continuous_snd
  exact (cont.tendsto (G,y)).comp (h.prodMk_nhds k)

theorem cover_limit (compact : IsCompact D) (deep : Deep F D p)
    {B : E →L[ℂ] E} {n : ℕ → ℕ} (limit : Tendsto (fun i => F^(n i)) atTop (𝓝 B)) :
    ∀ j, p j ∈ B '' D := by
  intro j
  choose y hy ey using fun i => reachable compact deep j (n i)
  obtain ⟨z,hz,g,inc,conv⟩ := compact.tendsto_subseq hy
  refine ⟨z,hz,tendsto_nhds_unique (limit_evaluation (limit.comp inc.tendsto_atTop) conv) ?_⟩
  simpa only [Function.comp_apply,ey] using (tendsto_const_nhds (x := p j) (f := atTop (α := ℕ)))

theorem limit_surjective (span : Submodule.span ℂ (Set.range p) = ⊤)
    {B : E →L[ℂ] E} (h : ∀ j, p j ∈ B '' D) : Function.Surjective B := by
  apply LinearMap.range_eq_top.mp
  rw [eq_top_iff,← span]
  apply Submodule.span_le.mpr
  rintro _ ⟨j,rfl⟩
  obtain ⟨y,_,hy⟩ := h j
  exact ⟨y,hy⟩

def samples (p : J → E) : (E →L[ℂ] E) →ₗ[ℂ] (J → E) where
  toFun A j := A (p j)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem tomography (span : Submodule.span ℂ (Set.range p) = ⊤) :
    Function.Injective (samples p) := by
  intro A B h
  apply LinearMap.ext_on span
  rintro _ ⟨j,rfl⟩
  exact congrFun h j

variable [FiniteDimensional ℂ E] [Fintype J]

theorem compact_steps (compact : IsCompact D) (step : MapsTo F D D)
    (span : Submodule.span ℂ (Set.range p) = ⊤) (deep : Deep F D p) :
    ∃ K : Set (E →L[ℂ] E), IsCompact K ∧ ∀ n : ℕ, F^n ∈ K := by
  obtain ⟨g,hg⟩ := (samples p).exists_leftInverse_of_injective
    (LinearMap.ker_eq_bot.mpr (tomography span))
  have obs (j : J) : p j ∈ D := by
    obtain ⟨x,hx,e⟩ := reachable compact deep j 0
    simpa only [← e,pow_zero,ContinuousLinearMap.one_apply] using hx
  have h : IsCompact (Set.univ.pi (fun _ : J => D)) := isCompact_univ_pi (fun _ => compact)
  refine ⟨_,h.image g.continuous_of_finiteDimensional,fun n =>
    ⟨samples p (F^n),fun j _ => steps step n (obs j),LinearMap.congr_fun hg (F^n)⟩⟩

omit [FiniteDimensional ℂ E] [Fintype J] in
theorem preserved_limit (compact : IsCompact D) (step : MapsTo F D D)
    {B : E →L[ℂ] E} {n : ℕ → ℕ} (limit : Tendsto (fun i => F^(n i)) atTop (𝓝 B)) :
    MapsTo B D D := by
  intro x hx
  exact compact.isClosed.mem_of_tendsto (limit_evaluation limit tendsto_const_nhds)
    (Eventually.of_forall (fun i => steps step (n i) hx))

theorem reverse_step (compact : IsCompact D) (step : MapsTo F D D)
    (span : Submodule.span ℂ (Set.range p) = ⊤) (deep : Deep F D p) :
    ∃ C : E →L[ℂ] E, MapsTo C D D ∧
      Function.LeftInverse C F ∧ Function.RightInverse C F ∧
      ∃ r : ℕ → ℕ, Tendsto (fun j => F^(r j)) atTop (𝓝 C) := by
  obtain ⟨K,ck,hk⟩ := compact_steps compact step span deep
  obtain ⟨B,_,n,inc,nb⟩ := ck.tendsto_subseq (x := fun i => F^i) hk
  have onto := limit_surjective span (cover_limit compact deep nb)
  let r (i : ℕ) := n (i+1) - (n i+1)
  have h (i : ℕ) : r i + (n i+1) = n (i+1) :=
    Nat.sub_add_cancel (inc (Nat.lt_succ_self i))
  obtain ⟨C,_,g,strict,gc⟩ := ck.tendsto_subseq (x := fun i => F^(r i)) (fun i => hk _)
  have next : Tendsto (fun i => F^(n (g i+1))) atTop (𝓝 B) :=
    (nb.comp (tendsto_add_atTop_nat 1)).comp strict.tendsto_atTop
  have curr : Tendsto (fun i => F^(n (g i))) atTop (𝓝 B) := nb.comp strict.tendsto_atTop
  have limit : Tendsto (fun i => F^(r (g i))) atTop (𝓝 C) := gc
  have first : C * F * B = B := by
    apply tendsto_nhds_unique ((limit.mul (tendsto_const_nhds (x := F))).mul curr)
    convert next using 1
    funext i
    rw [mul_assoc,← pow_succ',← pow_add,h]
  have second : F * C * B = B := by
    apply tendsto_nhds_unique (((tendsto_const_nhds (x := F)).mul limit).mul curr)
    convert next using 1
    funext i
    rw [← pow_succ',← pow_add,show r (g i)+1+n (g i) = n (g i+1) by
      rw [add_assoc,add_comm 1,h]]
  refine ⟨C,preserved_limit compact step limit,?_,?_,_,limit⟩
  · intro x
    obtain ⟨y,rfl⟩ := onto x
    exact DFunLike.congr_fun first y
  · intro x
    obtain ⟨y,rfl⟩ := onto x
    exact DFunLike.congr_fun second y

end Unified.Prehistory
