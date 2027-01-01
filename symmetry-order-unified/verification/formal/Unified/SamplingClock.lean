import Unified.SamplingWindow

/-!
A single affine change of clock places the reference schedule inside any prescribed interval. The scaled generator is fixed before the observation times are perturbed.
-/
noncomputable section
namespace Unified.SharpSamples

open Set Filter Topology Matrix SymmetryOrderLaw Contact Module Incidence
open SymmetryOrder.Kraus (mixed)
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]

section
open scoped ComplexOrder
variable {J : Type} [Fintype J] {a b : ℝ} {L : End ℝ (Mat I)} {t : J → ℝ}

omit [Nonempty I] [Fintype J] in
theorem retime {s r : ℝ} (p : 0 < r)
    (h : Failure L ((fun x => r * (x-s)) '' Icc a b) (fun j => r * (t j - s))) :
    Failure (r • L) (Icc a b) t := by
  let f (x : ℝ) := r*(x-s)
  have sur : Function.Surjective f :=
    fun x => ⟨x/r+s,by unfold f; rw [add_sub_cancel_right,mul_div_cancel₀ _ p.ne']⟩
  obtain ⟨A,c,d,n,k,e⟩ := h
  refine ⟨A ∘ f,c,?_,fun u => n (FiniteTests.surjective_clock sur u),
    fun z hz => k _ (mem_image_of_mem f hz),e⟩
  intro z
  have q : HasDerivAt f r z := by
    simpa [f] using (((hasDerivAt_id' z).sub_const s).const_mul r)
  exact (d (f z)).scomp z q

theorem fit_times (lt : a < b) (t : J → ℝ) :
    ∃ s r : ℝ, 0 < r ∧ ∀ j, t j / r + s ∈ Ioo a b := by
  obtain ⟨s,hs⟩ := nonempty_Ioo.mpr lt
  have e : ∀ᶠ r : ℝ in atTop, ∀ j, t j / r + s ∈ Ioo a b := by
    apply Filter.eventually_all.mpr
    intro j
    have c : Tendsto (fun r : ℝ => t j / r) atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop tendsto_id
    exact (show Tendsto (fun r : ℝ => t j/r + s) atTop (𝓝 s) by
      simpa using c.add (tendsto_const_nhds (x:=s))).eventually (isOpen_Ioo.mem_nhds hs)
  obtain ⟨r,hp,h⟩ := ((eventually_gt_atTop (0:ℝ)).and e).exists
  exact ⟨s,r,hp,h⟩

omit [Nonempty I] in
theorem fit_window (lt : a < b)
    (h : ∀ K : Set ℝ, IsCompact K → ∀ᶠ u in 𝓝 t, Failure L K u) :
    ∃ (M : End ℝ (Mat I)) (v : J → ℝ), (∀ j, v j ∈ Ioo a b) ∧
      ∀ᶠ u in 𝓝 v, Failure M (Icc a b) u := by
  obtain ⟨s,r,p,k⟩ := fit_times lt t
  let f (x : ℝ) := r*(x-s)
  let v (j : J) := t j/r+s
  have ct : Continuous f := by unfold f; fun_prop
  have c : Continuous (fun u : J → ℝ => f ∘ u) :=
    continuous_pi fun j => ct.comp (continuous_apply j)
  have e : f ∘ v = t := by
    funext j
    simp [f,v,mul_div_cancel₀ _ p.ne']
  refine ⟨r • L,v,k,?_⟩
  exact ((c.tendsto' _ _ e).eventually (h _ (isCompact_Icc.image ct))).mono
    (fun _ hu => retime p hu)

end

end Unified.SharpSamples
