import Unified.FlatEinstein
import Unified.GreenCut

/-! Build the constrained system of the cutoff theorem from the flat
Einstein differential complex. Only the action of local differential
operators on smooth symmetric tensors and smooth vectors is specified. -/
noncomputable section
namespace Unified.Einstein
open Cauchy Set

variable {M V W E : Type*} [TopologicalSpace M] [AddCommGroup V]
  [AddCommGroup W] [AddCommGroup E] [Module ℝ E]

def SymmetricField (h : TensorField E) : Prop := ∀ i j, h i j = h j i

structure Realization (M V W E : Type*) [TopologicalSpace M] [AddCommGroup V]
    [AddCommGroup W] [AddCommGroup E] [Module ℝ E] (d : Axis → E →ₗ[ℝ] E) where
  tensor : TensorField E →+ (M → V)
  vector : VectorField E →+ (M → W)
  injective : Function.Injective vector
  P : (M → V) → (M → V)
  D : (M → V) → (M → W)
  T : (M → W) → (M → V)
  plocal : LocalAtGerms P
  dlocal : LocalAtGerms D
  tensorLaw : ∀ h, SymmetricField h → P (tensor h) = tensor (einstein d h)
  constraint : ∀ h, SymmetricField h → D (tensor h) = vector (transverse d h)
  gaugeLaw : ∀ w, T (vector w) = tensor (gauge d w)

variable {d : Axis → E →ₗ[ℝ] E} (F : Realization M V W E d)

omit [Module ℝ E] in
theorem symmetric_zero : SymmetricField (0 : TensorField E) := fun _ _ => rfl

omit [Module ℝ E] in
theorem symmetric_add {h k : TensorField E} (a : SymmetricField h) (b : SymmetricField k) :
    SymmetricField (h+k) := by
  intro i j
  simp only [Pi.add_apply,a i j,b i j]

def regular (F : Realization M V W E d) : AddSubgroup (M → V) where
  carrier := F.tensor '' {h | SymmetricField h}
  zero_mem' := ⟨0,symmetric_zero,map_zero _⟩
  add_mem' := by
    rintro _ _ ⟨h,hh,rfl⟩ ⟨k,hk,rfl⟩
    exact ⟨h+k,symmetric_add hh hk,map_add _ _ _⟩
  neg_mem' := by
    rintro _ ⟨h,hh,rfl⟩
    exact ⟨-h,show SymmetricField (-h) from fun i j => congrArg Neg.neg (hh i j),map_neg _ _⟩

theorem tensor_zero : F.P 0 = 0 := by
  have e := F.tensorLaw 0 symmetric_zero
  have z : einstein d 0 = 0 := by
    funext i j
    simp [einstein,transverse,boxTwo,box,gauge,metricTerm,divergence]
  simpa only [z,map_zero] using e

theorem gauge_zero : F.T 0 = 0 := by
  have e := F.gaugeLaw 0
  have z : gauge d 0 = 0 := by
    funext i j
    simp [gauge,metricTerm,divergence]
  simpa only [z,map_zero] using e

theorem constraint_add {f g : M → V} (hf : f ∈ regular F) (hg : g ∈ regular F) :
    F.D (f+g) = F.D f + F.D g := by
  obtain ⟨x,hx,rfl⟩ := hf
  obtain ⟨y,hy,rfl⟩ := hg
  have add : transverse d (x+y) = transverse d x + transverse d y := by
    funext i
    simp only [transverse,Pi.add_apply,map_add,smul_add,Finset.sum_add_distrib]
  rw [← map_add,F.constraint _ (symmetric_add hx hy),add,map_add,
    F.constraint _ hx,F.constraint _ hy]

def linearGravity (F : Realization M V W E d) (comm : PartialCommutes d) :
    Cauchy.System M V W where
  reg := regular F
  aux := Set.range F.vector
  P := F.P
  D := F.D
  T := F.T
  preg := by
    rintro _ ⟨x,hx,rfl⟩
    exact ⟨einstein d x,symmetric_tensor d x hx,(F.tensorLaw x hx).symm⟩
  dreg := by
    rintro _ ⟨x,hx,rfl⟩
    exact ⟨transverse d x,(F.constraint x hx).symm⟩
  treg := by
    rintro _ ⟨w,rfl⟩
    exact ⟨gauge d w,symmetric_gauge d w,(F.gaugeLaw w).symm⟩
  plocal := F.plocal
  dlocal := F.dlocal
  pzero := tensor_zero F
  tzero := gauge_zero F
  dadd := fun _ hf _ hg => constraint_add F hf hg
  bianchi := by
    rintro _ ⟨x,hx,rfl⟩
    rw [F.tensorLaw x hx,F.constraint _ (symmetric_tensor d x hx),linear_bianchi d comm,map_zero]

/-- Scalar wave equation input, applied componentwise on the two ranks.
No Green inverse is postulated for the constrained operator. -/
def WaveData (F : Realization M V W E d) (a : M → ℝ) (f : M → V) : Prop :=
  ∃ h, SymmetricField h ∧ ∃ K : Set M, F.tensor (boxTwo d h) = f ∧
    tsupport (F.tensor h) ⊆ K ∧ IsCompact (tsupport a ∩ K) ∧
    ∀ w, tsupport (F.vector w) ⊆ K → boxOne d w = 0 → w = 0

theorem from_waves (comm : PartialCommutes d) {a : M → ℝ} {f : M → V}
    (data : WaveData F a f) : OneSide (linearGravity F comm) a f := by
  obtain ⟨h,sh,K,bh,su,cu,unique⟩ := data
  refine ⟨F.tensor h,⟨h,sh,rfl⟩,K,?_,su,cu,?_⟩
  · change F.P (F.tensor h) + F.T (F.D (F.tensor h)) = _
    rw [F.tensorLaw h sh,F.constraint h sh,F.gaugeLaw,← map_add,fixed_wave,bh]
  · rintro _ ⟨w,rfl⟩ sw hw
    change F.D (F.T (F.vector w)) = 0 at hw
    rw [F.gaugeLaw,F.constraint _ (symmetric_gauge d w),subsidiary_wave d comm] at hw
    have z := F.injective (hw.trans (map_zero F.vector).symm)
    rw [unique w sw z,map_zero]

theorem gravity_band [Module ℝ V] (comm : PartialCommutes d) {b : Band M}
    (cut : ∀ u ∈ regular F, ∀ v ∈ regular F, splice b.switch u v ∈ regular F)
    (waves : ∀ f ∈ regular F, HasCompactSupport f →
      WaveData F (1-b.switch) f ∧ WaveData F b.switch f) :
    GreenBand (linearGravity F comm) b := by
  refine ⟨cut,fun f hf => ?_⟩
  obtain ⟨hu,hv⟩ := waves f hf.1 hf.2.1
  exact ⟨from_waves F comm hu,from_waves F comm hv⟩

end Unified.Einstein
