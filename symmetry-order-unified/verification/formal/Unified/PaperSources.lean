import Unified.TestExtension

/-! Recover the field equation on the generators from test integrals.
The separation hypothesis enters only the converse gauge test. -/
noncomputable section
namespace Unified.Paper
open Set Einstein Cauchy Cosmos

variable {M V W E A : Type*} [TopologicalSpace M] [AddCommGroup V]
  [AddCommGroup W] [AddCommGroup E] [Module ℝ E] {d : Axis → E →ₗ[ℝ] E}
  (F : Realization M V W E d)

theorem T98_gauge (comm : PartialCommutes d) (B : Testing d)
    {f : TensorField E} (hf : TestTensor B f) (sf : SymmetricField f)
    (cf : HasCompactSupport (F.tensor f))
    (sep : ∀ x ∈ B.tests, (∀ y, B.pair x y = 0) → x = 0) :
    F.tensor f ∈ test (linearGravity F comm) ↔ ∀ w, probe B f (gauge d w) = 0 := by
  rw [realized_constraint F comm f sf,gauge_constraint B hf sf sep,and_iff_right cf]

variable [Module ℝ V] [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]

theorem T98 [TopologicalSpace A] (comm : PartialCommutes d)
    (inj : Function.Injective (presented F))
    (U : Submodule ℝ E) (stable : ∀ i, ∀ f ∈ U, d i f ∈ U)
    (p : U →ₗ[ℝ] E →ₗ[ℝ] ℝ) (sym : ∀ f g : U, p f g = p g f)
    (parts : ∀ i, ∀ f : U, ∀ h, p ⟨d i f,stable i _ f.property⟩ h = -p f (d i h))
    (comp : ∀ f, SymmetricField f → HasCompactSupport (F.tensor f) → ∀ i j, f i j ∈ U)
    (Q : (MetricSolutions d → ℝ) → A) (C : Set A) (ω η : Input A)
    (cm : Continuous (quantum ω η).miss) (ca : Continuous (quantum ω η).alarm)
    {b : Band M}
    (cut : ∀ u ∈ regular F, ∀ v ∈ regular F, splice b.switch u v ∈ regular F)
    (waves : ∀ f ∈ regular F, HasCompactSupport f →
      WaveData F (1-b.switch) f ∧ WaveData F b.switch f) :
    ∃ B : Testing d, B.tests = U ∧ (∀ f : U, ∀ h, B.pair f h = p f h) ∧
      (∀ D : Testing d, (∀ x ∈ U, ∀ y, B.pair x y = D.pair x y) →
        ∀ f : TensorField E, TestTensor B f → ∀ h, probe B f h = probe D f h) ∧
      (∀ f : TensorField E, SymmetricField f → F.tensor f ∈ test (linearGravity F comm) →
        ∀ (h k : MetricSolutions d) (w : VectorField E),
          k.val = h.val - gauge d w → label B f k = label B f h) ∧
      let gen := generator F B Q
      let L := linearGravity F comm
      OnShell L gen ∧ sources L gen b.region = gen '' test L ∧
      (Dense (↑(StarAlgebra.adjoin ℝ (C ∪ gen '' test L)) : Set A) →
        CompletePair ω η (observables L gen C b.region)) := by
  obtain ⟨B,hU,hp⟩ := extend_tests U stable p sym parts
  have hf : ∀ f, SymmetricField f → HasCompactSupport (F.tensor f) → TestTensor B f := by
    intro f sf cf i j
    rw [hU]
    exact comp f sf cf i j
  have eq := generate_shell F B comm inj hf Q
  refine ⟨B,hU,hp,?_,?_,eq,time_slice _ _ eq (gravity_band F comm cut waves),?_⟩
  · intro D a f tf
    exact same_test_probe B D (by rw [hU]; exact a) tf
  · intro f sf tf
    obtain ⟨cf,z⟩ := (realized_constraint F comm f sf).mp tf
    exact label_gauge B (hf f sf cf) sf z
  · intro den
    exact (quantum_gravity F _ C ω η cm ca comm cut waves eq den).2

end Unified.Paper
