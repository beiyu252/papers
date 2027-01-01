import Unified.ObservationBlock

/-! When the output and its derivative vanish, the trajectory and
its velocity agree with those of the isospectral reference path. -/
noncomputable section
namespace Unified.Sampling

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped ComplexOrder Matrix.Norms.Operator

variable {N : Type}

variable [Fintype N] [DecidableEq N] {x : ℝ → N → ℂ}
  {D : (N → ℂ) →ₗ[ℝ] (N → ℂ)} {f : (N → ℂ) →ₗ[ℝ] ℂ} {s t : ℝ}

omit [Fintype N] [DecidableEq N] in
theorem ratio {u v : N → ℂ} (hu : ∀ i, ‖u i‖ = 1) (hv : ∀ i, ‖v i‖ = 1) :
    ∃ r : Option N → ℂ, (∀ i, ‖r i‖ = 1) ∧ attach 0 u = r * attach 0 v := by
  let r : Option N → ℂ := fun | none => 1 | some i => u i / v i
  refine ⟨r,?_,?_⟩
  · rintro (_|i)
    · exact norm_one
    · simp [r,hu,hv]
  · funext i
    cases i with
    | none => exact (one_mul (0:ℂ)).symm
    | some i =>
      have ne : v i ≠ 0 := norm_ne_zero_iff.mp ((hv i).symm ▸ one_ne_zero)
      exact (div_mul_cancel₀ (u i) ne).symm

theorem reference (hx : ∀ t i, ‖x t i‖ = 1) : Rigid (path x 0) := by
  have v (t : ℝ) := (definite (f := 0) hx (by simp) t).1
  refine ⟨v,?_⟩
  intro s t
  obtain ⟨r,hr,e⟩ := ratio (hx s) (hx t)
  have m : State (pack (r * attach 0 (x t))) := e ▸ show State (pack (attach 0 (x s))) from v s
  have eq : (⟨_,v s⟩ : Snapshot (Space N)) = ⟨_,m⟩ := Subtype.ext (congrArg pack e)
  change sameSpectrum (⟨_,v s⟩ : Snapshot (Space N)) ⟨_,v t⟩
  rw [eq]
  exact phases hr m (v t)

theorem equal_velocity (hd : ∀ t, HasDerivAt x (D (x t)) t)
    (hg : HasDerivAt (fun t => f (x t)) 0 t) :
    lift (drive D f) (path x f t) = lift (drive D 0) (path x 0 t) := by
  have vel (k : (N → ℂ) →ₗ[ℝ] ℂ) :
      lift (drive D k) (path x k t) = scale (Option N) • side (attach k (D (x t))) := by
    have ex : extract (path x k t) = scale (Option N) • attach k (x t) :=
      funext (coordinate _)
    change side (drive D k (extract (path x k t))) = _
    rw [ex,map_smul,map_smul]
    rfl
  rw [vel,vel,at_zero (exact_zero hd hg)]

theorem tangency (hd : ∀ t, HasDerivAt x (D (x t)) t)
    (hx : ∀ t i, ‖x t i‖ = 1) (hz : f (x t) = 0)
    (hg : HasDerivAt (fun t => f (x t)) 0 t) :
    Stationary (lift (drive D f)) (path x f t) := by
  have h := stationary_at (dynamics hd 0) (reference hx) t
  have e : path x f t = path x 0 t := congrArg pack (at_zero hz)
  have q := equal_velocity hd hg
  rw [e] at q ⊢
  exact ⟨h.choose,fun a ha => by rw [q]; exact h.choose_spec a ha⟩

end Unified.Sampling
