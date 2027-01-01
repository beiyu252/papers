import Unified.FixedDimension

/-! One finite prefix works at every location and every positive
scale of a fixed-dimensional schedule. -/
noncomputable section
namespace Unified.FiniteTests

open Set SymmetryOrderLaw Matrix Contact Module
open scoped Matrix.Norms.Operator

variable {D : Type} [AddCommGroup D] [Module ℝ D] [FiniteDimensional ℝ D]
  {F : Type} [AddCommGroup F] [Module ℝ F] [FiniteDimensional ℝ F]

variable {I : Type} [Fintype I] [DecidableEq I]

variable {L : End ℝ (Mat I)} {A : ℝ → Mat I} {b : ℝ} {T S : Set ℝ}

theorem Certificate.mono (h : Certificate L b T) (inc : T ⊆ S) : Certificate L b S := by
  intro A d
  obtain ⟨e,f⟩ := h A d
  exact ⟨⟨fun r => ⟨⟨0,r.choose 0⟩,fun t _ => stationary_at d r t⟩,
    fun z => e.mpr ⟨z.1,fun t ht => z.2 t (inc ht)⟩⟩,
    ⟨fun r => ⟨⟨0,r.choose 0⟩,fun t _ => all_matches r b t⟩,
    fun z => f.mpr ⟨z.1,fun t ht => z.2 t (inc ht)⟩⟩⟩

theorem surjective_clock {φ : ℝ → ℝ} (s : Function.Surjective φ)
    (h : Rigid (A ∘ φ)) : Rigid A := by
  obtain ⟨v,sp⟩ := h
  have hv (t : ℝ) : State (A t) := by obtain ⟨u,rfl⟩ := s t; exact v u
  refine ⟨hv,?_⟩
  intro u w
  obtain ⟨t,rfl⟩ := s u
  obtain ⟨r,rfl⟩ := s w
  exact sp t r

theorem rescale (a : ℝ) {δ : ℝ} (hd : 0 < δ) (h : Certificate (δ • L) 0 T) :
    Certificate L a ((fun t => a + δ*t) '' T) := by
  let φ := fun t => a + δ*t
  have sur : Function.Surjective φ := by
    intro t
    exact ⟨(t-a)/δ,by rw [show φ _ = a + δ * ((t-a)/δ) from rfl,
      mul_div_cancel₀ _ hd.ne',add_sub_cancel]⟩
  intro A d
  have dc : Follows (δ • L) (A ∘ φ) := by
    intro t
    have q : HasDerivAt φ δ t := by
      simpa only [mul_one] using (((hasDerivAt_id' t).const_mul δ).const_add a)
    exact (d (φ t)).scomp t q
  have ok : (∃ v, State (A v)) → ∃ v, State ((A ∘ φ) v) := by
    rintro ⟨v,hv⟩
    obtain ⟨w,rfl⟩ := sur v
    exact ⟨w,hv⟩
  obtain ⟨e,f⟩ := h _ dc
  refine ⟨⟨fun r => ⟨⟨0,r.choose 0⟩,fun t _ => stationary_at d r t⟩,?_⟩,
    ⟨fun r => ⟨⟨0,r.choose 0⟩,fun t _ => all_matches r a t⟩,?_⟩⟩
  · rintro ⟨v,z⟩
    refine surjective_clock sur (e.mpr ⟨ok v,?_⟩)
    intro t ht
    obtain ⟨hh,hz⟩ := z (φ t) ⟨t,ht,rfl⟩
    refine ⟨hh,fun r hr => ?_⟩
    rw [LinearMap.smul_apply,Matrix.mul_smul,Matrix.trace_smul]
    change δ • (block hh r * L (A (φ t))).trace = 0
    rw [hz r hr,smul_zero]
  · rintro ⟨v,z⟩
    refine surjective_clock sur (f.mpr ⟨ok v,?_⟩)
    intro t ht
    rw [Function.comp_apply,Function.comp_apply,show φ 0 = a by simp [φ]]
    exact z (φ t) ⟨t,ht,rfl⟩

def prefixSet (a δ : ℝ) (m : ℕ) := schedule a δ '' Iic m

theorem prefix_bound (I : Type) [Fintype I] [DecidableEq I] :
    ∃ m : ℕ, ∀ a δ : ℝ, 0 < δ → ∀ L : End ℝ (Mat I),
      Certificate L a (prefixSet a δ m) := by
  obtain ⟨T,ht,sub,_,h⟩ := uniform I 0 zero_lt_one
  have q : (schedule 0 1 ⁻¹' T).Finite := ht.preimage (schedule_inj zero_lt_one).injOn
  obtain ⟨m,hm⟩ := q.exists_le
  refine ⟨m,fun a δ hd L => (rescale a hd (h (δ • L))).mono ?_⟩
  rintro _ ⟨t,ht',rfl⟩
  obtain ⟨n,rfl⟩ := sub ht'
  exact ⟨n,hm n ht',by simp [schedule]⟩

end Unified.FiniteTests
