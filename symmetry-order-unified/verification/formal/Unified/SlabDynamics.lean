import Unified.ModeSpace

/-! Every slice carries the full algebraic solution space. Evolution is
constructed from the coefficients, including for infinitely many modes. -/
noncomputable section
namespace Unified.Slab
open Set

variable {I : Type*} {a b t : ℝ} {r : ℝ → ℝ} {k : I → ℝ → ℝ}

def Solution (r : ℝ → ℝ) (k : I → ℝ → ℝ) (a b : ℝ) (z : ℝ → Phase I) : Prop :=
  ∀ i, Mode r (k i) a b (fun t => z t i)

def forward (F : ∀ i, Frame r (k i) a b) (t : ℝ) := block fun i => push (F i) t
def backward (F : ∀ i, Frame r (k i) a b) (t : ℝ) := block fun i => pull (F i) t

variable (F : ∀ i, Frame r (k i) a b)

theorem start (x : Phase I) : forward F a x = x :=
  Finsupp.ext fun i => initial (F i) (x i)

theorem trajectory (x : Phase I) : Solution r k a b (fun t => forward F t x) :=
  fun i => evolved (F i) (x i)

theorem returns (ht : t ∈ Icc a b) (x : Phase I) : backward F t (forward F t x) = x :=
  Finsupp.ext fun i => left_inverse (F i) ht (x i)

theorem reaches (ht : t ∈ Icc a b) (x : Phase I) : forward F t (backward F t x) = x :=
  Finsupp.ext fun i => right_inverse (F i) ht (x i)

theorem canonical (ht : t ∈ Icc a b) (x y : Phase I) :
    symp (forward F t x) (forward F t y) = symp x y := by
  simp only [symp,forward,block_at,preserves _ ht]

theorem canonical_back (ht : t ∈ Icc a b) (x y : Phase I) :
    symp (backward F t x) (backward F t y) = symp x y := by
  rw [← canonical F ht (backward F t x) (backward F t y),reaches F ht,reaches F ht]

theorem from_slice {z : ℝ → Phase I} (h : Solution r k a b z) (ht : t ∈ Icc a b) :
    backward F t (z t) = z a :=
  Finsupp.ext fun i => reconstruction (F i) (h i) ht

include F in
theorem unique_on_slab {z w : ℝ → Phase I} (h : Solution r k a b z)
    (g : Solution r k a b w) (ht : t ∈ Icc a b) (e : z t = w t) :
    EqOn z w (Icc a b) := by
  have eq : z a = w a := by rw [← from_slice F h ht,← from_slice F g ht,e]
  intro s hs
  rw [← reaches F hs (z s),← reaches F hs (w s),from_slice F h hs,from_slice F g hs,eq]

theorem from_coefficients (cr : ContinuousOn r (Icc a b))
    (ck : ∀ i, ContinuousOn (k i) (Icc a b)) (ab : a ≤ b) :
    Nonempty (∀ i, Frame r (k i) a b) :=
  ⟨fun i => Classical.choice (build cr (ck i) ab)⟩

theorem cauchy_data (cr : ContinuousOn r (Icc a b))
    (ck : ∀ i, ContinuousOn (k i) (Icc a b)) (ht : t ∈ Icc a b) (x : Phase I) :
    ∃ z, Solution r k a b z ∧ z t = x ∧
      ∀ w, Solution r k a b w → w t = x → EqOn z w (Icc a b) := by
  obtain ⟨G⟩ := from_coefficients cr ck (ht.1.trans ht.2)
  exact ⟨_,trajectory G (backward G t x),reaches G ht x,fun _ h e =>
    unique_on_slab G (trajectory G _) h ht ((reaches G ht x).trans e.symm)⟩

/-- A label is a solution of the field equation. This is the local relation
on test data, before any state or representation has been chosen. -/
def OnSolutions {A : Type*} (r : ℝ → ℝ) (k : I → ℝ → ℝ) (a b : ℝ)
    (W : ℝ → Phase I → A) : Prop :=
  ∀ z, Solution r k a b z → ∀ t ∈ Icc a b, W t (z t) = W a (z a)

theorem local_relation {A : Type*} (gen : Phase I → A) :
    OnSolutions r k a b (fun t x => gen (backward F t x)) := by
  intro z hz t ht
  dsimp only
  rw [from_slice F hz ht,from_slice F hz (left_mem_Icc.mpr (ht.1.trans ht.2))]

theorem slice_range {A : Type*} (cr : ContinuousOn r (Icc a b))
    (ck : ∀ i, ContinuousOn (k i) (Icc a b))
    {W : ℝ → Phase I → A} (rel : OnSolutions r k a b W) (ht : t ∈ Icc a b) :
    range (W t) = range (W a) := by
  apply Subset.antisymm
  · rintro _ ⟨x,rfl⟩
    obtain ⟨z,hz,hx,_⟩ := cauchy_data cr ck ht x
    exact ⟨z a,(rel z hz t ht).symm.trans (congrArg (W t) hx)⟩
  · rintro _ ⟨x,rfl⟩
    obtain ⟨z,hz,hx,_⟩ := cauchy_data cr ck (left_mem_Icc.mpr (ht.1.trans ht.2)) x
    exact ⟨z t,(rel z hz t ht).trans (congrArg (W a) hx)⟩

end Unified.Slab
