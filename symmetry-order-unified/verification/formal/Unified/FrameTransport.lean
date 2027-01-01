import Unified.IntrinsicTrace
import Unified.OneInput
import Unified.DeepHistories

/-! A complex-linear map taking states onto states is bistochastic in
every pair of frames. No complete positivity or unitality assumption. -/
noncomputable section
namespace Unified.Prehistory
open Matrix Finset SymmetryOrderLaw
open SymmetryOrder.Kraus (Spectrum)
open scoped Matrix.Norms.Operator ComplexOrder

variable {I : Type} [Fintype I] [DecidableEq I] {V W X : Mat I}
  {F : Mat I →L[ℂ] Mat I}

def states (I : Type) [Fintype I] : Set (Mat I) := {X | State X}

def ray (V : Mat I) (i : I) : Mat I := rot V (Matrix.single i i 1)

def entry (W : Mat I) (i : I) : Mat I →ₗ[ℝ] ℝ where
  toFun X := (rot Wᴴ X i i).re
  map_add' X Y := by simp only [rot,add_mul,mul_add,Matrix.add_apply,Complex.add_re]
  map_smul' r X := by
    simp only [rot,mul_smul_comm,smul_mul_assoc,Matrix.smul_apply,Complex.smul_re,RingHom.id_apply]

theorem frame_entry (hw : Wᴴ * W = 1) (i : I) : entry W i (ray W i) = 1 := by
  change (rot Wᴴ (rot W _) i i).re = _
  rw [rot_back hw, Matrix.single_apply_same,Complex.one_re]

theorem frame_state (hv : Vᴴ*V=1) (i : I) : ray V i ∈ states I := by
  have eq : (Matrix.single i i 1 : Mat I) = Matrix.diagonal (Pi.single i 1) := by
    ext j k
    by_cases h : i=j
    · subst j
      simp [Matrix.single,Matrix.diagonal_apply]
    · simp [Matrix.single,Matrix.diagonal_apply,h,Ne.symm h]
  have pos : (Matrix.single i i 1 : Mat I).PosSemidef := by
    rw [eq]
    apply Matrix.PosSemidef.diagonal
    intro j
    simp [Pi.single_apply]
    split <;> simp
  refine ⟨pos.mul_mul_conjTranspose_same V,?_⟩
  rw [ray,rot,SymmetryOrder.Kraus.trace_rotate V hv,eq]
  simp

theorem entry_prob (hw : Wᴴ*W=1) (hx : X ∈ states I) :
    SymmetryOrder.Probe.Prob (fun i => entry W i X) := by
  have w : (Wᴴ)ᴴ * Wᴴ = 1 := by
    rw [conjTranspose_conjTranspose]
    exact Matrix.mul_eq_one_comm.mp hw
  constructor
  · intro i
    have pos : (rot Wᴴ X).PosSemidef := hx.1.mul_mul_conjTranspose_same Wᴴ
    have z := (Complex.nonneg_iff.mp (pos.submatrix (fun _ : Unit => i)).trace_nonneg).1
    change 0 ≤ (rot Wᴴ X i i).re
    simpa [Matrix.trace] using z
  · change ∑ i, (rot Wᴴ X i i).re = _
    rw [← Complex.re_sum]
    change (rot Wᴴ X).trace.re = _
    rw [rot,SymmetryOrder.Kraus.trace_rotate _ w,hx.2]

theorem frame_sum (hv : Vᴴ * V = 1) : ∑ j, ray V j = 1 := by
  unfold ray rot
  rw [← Matrix.sum_mul,← Matrix.mul_sum,Cosmos.unit_resolution,mul_one]
  exact Matrix.mul_eq_one_comm.mp hv

theorem frame_mix (V : Mat I) (p : I → ℝ) :
    ∑ j, p j • ray V j = rot V (SymmetryOrder.Kraus.diag p) := by
  have diag : (∑ j, p j • Matrix.single j j (1:ℂ)) = SymmetryOrder.Kraus.diag p := by
    ext i k
    rw [Matrix.sum_apply,Finset.sum_eq_single i]
    · simp [Matrix.single,SymmetryOrder.Kraus.diag,Matrix.diagonal_apply,Complex.real_smul]
    · intro j _ h
      simp [Matrix.single,h]
    · simp
  unfold ray rot
  rw [← diag,Matrix.mul_sum,Matrix.sum_mul]
  simp only [mul_smul_comm,smul_mul_assoc]

def responseRow (F : Mat I →L[ℂ] Mat I) (W : Mat I) (i : I) : Mat I →ₗ[ℝ] ℝ :=
  (entry W i).comp (F.restrictScalars ℝ).toLinearMap

theorem response_nonnegative (step : Set.MapsTo F (states I) (states I))
    (hw : Wᴴ*W=1) (i : I) (hx : X ∈ states I) : 0 ≤ responseRow F W i X :=
  (entry_prob hw (step hx)).1 i

theorem response_one (step : Set.MapsTo F (states I) (states I))
    (onto : states I ⊆ F '' states I) (hw : Wᴴ*W=1) (i : I) :
    1 ≤ responseRow F W i 1 := by
  obtain ⟨Y,hy,e⟩ := onto (frame_state hw i)
  have one : responseRow F W i Y = 1 := by
    change entry W i (F Y) = _
    rw [e,frame_entry hw]
  obtain ⟨hp,U,hu,_,er⟩ := spectral_witness (show State Y from hy)
  let p := hy.1.isHermitian.eigenvalues
  have mx : ∑ j, p j • ray U j = Y := (frame_mix U p).trans er.symm
  rw [← one,← mx,← frame_sum hu,map_sum,map_sum]
  apply sum_le_sum
  intro j _
  rw [map_smul,smul_eq_mul]
  have hj : p j ≤ 1 := (Finset.single_le_sum (fun k _ => hp.1 k) (mem_univ j)).trans_eq hp.2
  exact mul_le_of_le_one_left (response_nonnegative step hw i (frame_state hu j)) hj

def transition (F : Mat I →L[ℂ] Mat I) (V W : Mat I) : Matrix I I ℝ :=
  Matrix.of (fun i j => responseRow F W i (ray V j))

theorem frame_doubly (step : Set.MapsTo F (states I) (states I))
    (onto : states I ⊆ F '' states I) (hv : Vᴴ*V=1) (hw : Wᴴ*W=1) :
    transition F V W ∈ doublyStochastic ℝ I := by
  have col (j : I) : ∑ i, transition F V W i j = 1 := (entry_prob hw (step (frame_state hv j))).2
  have low (i : I) : 1 ≤ ∑ j, transition F V W i j := by
    change 1 ≤ ∑ j, responseRow F W i (ray V j)
    rw [← map_sum,frame_sum hv]
    exact response_one step onto hw i
  have all : ∑ i, (∑ j, transition F V W i j) = ∑ _ : I, (1 : ℝ) := by
    rw [sum_comm]
    exact sum_congr rfl fun j _ => col j
  exact mem_doublyStochastic_iff_sum.mpr
    ⟨fun i j => response_nonnegative step hw i (frame_state hv j),
      fun i => ((sum_eq_sum_iff_of_le (fun k _ => low k)).mp all.symm i (mem_univ i)).symm,col⟩

theorem eigen_transport {p q : I → ℝ} (hw : Wᴴ*W=1) (x : X = rot V (SymmetryOrder.Kraus.diag p))
    (y : F X = rot W (SymmetryOrder.Kraus.diag q)) : transition F V W *ᵥ p = q := by
  funext i
  change (∑ j, responseRow F W i (ray V j) * p j) = _
  calc
    _ = ∑ j, responseRow F W i (p j • ray V j) := by
      exact sum_congr rfl fun j _ => by rw [map_smul,smul_eq_mul,mul_comm]
    _ = q i := by
      rw [← map_sum,frame_mix,← x]
      change (rot Wᴴ (F X) i i).re = _
      rw [y,rot_back hw,SymmetryOrder.Kraus.diag,diagonal_apply_eq,Complex.ofReal_re]

end Unified.Prehistory
