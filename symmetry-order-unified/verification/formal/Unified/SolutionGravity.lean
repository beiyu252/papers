import Unified.FormalAdjoint

/-! Physical labels as real functions on actual solutions. Passing
these labels through any common quantization map gives the required
equation on generators. No equation on that map is imposed. -/
noncomputable section
namespace Unified.Einstein
open Set Cauchy Cosmos

variable {M V W E A : Type*} [TopologicalSpace M] [AddCommGroup V]
  [AddCommGroup W] [AddCommGroup E] [Module ℝ E] {d : Axis → E →ₗ[ℝ] E}
  (F : Realization M V W E d) (B : Testing d)

abbrev MetricSolutions (d : Axis → E →ₗ[ℝ] E) :=
  {h : TensorField E // SymmetricField h ∧ einstein d h = 0}

def label (f : TensorField E) (h : MetricSolutions d) : ℝ := probe B f h.val

def presented (F : Realization M V W E d) (f : {a : TensorField E // SymmetricField a}) :=
  F.tensor f.val

def decodeTest (F : Realization M V W E d) (g : M → V) : TensorField E :=
  letI : Nonempty {a : TensorField E // SymmetricField a} := ⟨⟨0,symmetric_zero⟩⟩
  (Function.invFun (presented F) g).val

def generator (F : Realization M V W E d) (B : Testing d)
    (Q : (MetricSolutions d → ℝ) → A) (g : M → V) : A :=
  Q (label B (decodeTest F g))

theorem recover_tensor (inj : Function.Injective (presented F)) {a : TensorField E}
    (ha : SymmetricField a) : decodeTest F (F.tensor a) = a := by
  letI : Nonempty {a : TensorField E // SymmetricField a} := ⟨⟨0,symmetric_zero⟩⟩
  exact congrArg Subtype.val (Function.leftInverse_invFun inj ⟨a,ha⟩)

theorem label_gauge {f : TensorField E} (hf : TestTensor B f) (sf : SymmetricField f)
    (zero : transverse d f = 0) (h k : MetricSolutions d) (w : VectorField E)
    (diff : k.val = h.val - gauge d w) : label B f k = label B f h := by
  rw [label,label,diff,probe_symm B f,probe_sub,probe_symm B _ f,probe_symm B _ f,
    gauge_adjoint B hf sf,zero]
  simp [vect]

theorem realized_constraint (comm : PartialCommutes d)
    (f : TensorField E) (sf : SymmetricField f) :
    F.tensor f ∈ test (linearGravity F comm) ↔
      HasCompactSupport (F.tensor f) ∧ transverse d f = 0 := by
  have z : F.D (F.tensor f) = 0 ↔ transverse d f = 0 := by
    rw [F.constraint f sf]
    exact ⟨fun h => F.injective (h.trans (map_zero F.vector).symm),
      fun h => by rw [h,map_zero]⟩
  exact ⟨fun h => ⟨h.2.1,z.mp h.2.2⟩,fun h => ⟨⟨f,sf,rfl⟩,h.1,z.mpr h.2⟩⟩

theorem generate_shell (comm : PartialCommutes d) (inj : Function.Injective (presented F))
    (compact : ∀ f, SymmetricField f → HasCompactSupport (F.tensor f) → TestTensor B f)
    (Q : (MetricSolutions d → ℝ) → A) :
    OnShell (linearGravity F comm) (generator F B Q) := by
  intro a ha g hg cg
  obtain ⟨f,sf,rfl⟩ := ha.1
  obtain ⟨k,sk,rfl⟩ := hg
  have sym : SymmetricField (f - einstein d k) := by
    intro i j
    simp only [Pi.sub_apply,sf i j,symmetric_tensor d k sk i j]
  change generator F B Q (F.tensor f - F.P (F.tensor k)) = generator F B Q (F.tensor f)
  rw [F.tensorLaw k sk,← map_sub,generator,generator,recover_tensor F inj sym,
    recover_tensor F inj sf]
  apply congrArg Q
  funext h
  exact on_solutions B f (compact k sk cg) sk h.property.1 h.property.2

end Unified.Einstein
