import Unified.LimitingPairs

/-! Approximate mixing need only be available at two times, at one
interior fraction depending on the two times. -/
noncomputable section
namespace Unified.Limits
open Matrix SymmetryOrderLaw
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I] {Γ : Paths I}

def mix {r : ℝ} (hr : r ∈ Set.Ioo (0:ℝ) 1) (X Y : Snapshot I) : Snapshot I :=
  ⟨r • X.1 + (1-r) • Y.1,states_convex X.2 Y.2 hr.1.le (sub_nonneg.mpr hr.2.le) (by ring)⟩

def join {r : ℝ} (hr : r ∈ Set.Ioo (0:ℝ) 1) (z : Pair I × Pair I) : Pair I :=
  (mix hr z.1.1 z.2.1,mix hr z.1.2 z.2.2)

def twoTimeMix (Γ : Paths I) : Prop :=
  ∀ s t, ∃ r : ℝ, ∃ hr : r ∈ Set.Ioo (0:ℝ) 1, ∀ P ∈ pairs Γ s t,
    ∀ Q ∈ pairs Γ s t, join hr (P,Q) ∈ closure (pairs Γ s t)

omit [DecidableEq I] [Nonempty I] in
theorem join_continuous {r : ℝ} (hr : r ∈ Set.Ioo (0:ℝ) 1) :
    Continuous (join (I:=I) hr) := by
  unfold join mix
  fun_prop

omit [DecidableEq I] [Nonempty I] in
theorem convex_implies (cv : Convex ℝ Γ) : twoTimeMix Γ := by
  intro s t
  refine ⟨1/2,by constructor <;> norm_num,?_⟩
  rintro P ⟨γ,m,h,k⟩ Q ⟨ρ,n,u,w⟩
  apply subset_closure
  refine ⟨_,cv m n (show (0:ℝ) ≤ 1/2 by norm_num)
    (show (0:ℝ) ≤ 1-1/2 by norm_num) (by ring),?_,?_⟩
  · simp only [Pi.add_apply,Pi.smul_apply,h,u]; rfl
  · simp only [Pi.add_apply,Pi.smul_apply,k,w]; rfl

theorem local_suffices (h : twoTimeMix Γ) : ifWhite Γ := by
  intro s t u
  obtain ⟨r,hr,ok⟩ := h s t
  let A := pairs Γ s t
  have f : Set.MapsTo (join hr) (A ×ˢ A) (closure A) :=
    fun z hz => ok z.1 hz.1 z.2 hz.2
  have g := f.closure (join_continuous hr)
  rw [closure_prod_eq,closure_closure] at g
  intro P p
  exact ⟨r,⟨hr.1,hr.2.le⟩,hr.2,g (x:=(P,white I,white I)) ⟨p,u⟩⟩

theorem approximate (v : admissible Γ) (h : twoTimeMix Γ) (u : nearWhite Γ) :
    (Conserved Γ predictionRead ↔ familyIso Γ) ∧
    (Conserved Γ entropyRead ↔ familyIso Γ) :=
  near_equivalence v u (local_suffices h)

end Unified.Limits
