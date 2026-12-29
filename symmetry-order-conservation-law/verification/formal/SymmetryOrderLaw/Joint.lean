import SymmetryOrderLaw.Device
import SymmetryOrderLaw.Upper

/-!
The fixed-time obstruction survives a whole device of arbitrary finite
size. We use a maximally mixed auxiliary state to identify the upper
spectral block. The entropy change itself holds for any fixed state.
-/

namespace SymmetryOrderLaw.Device

open Matrix Finset Real Ellipse
open scoped ComplexOrder Kronecker Matrix.Norms.Operator

noncomputable section

variable {e : Type} [Fintype e] [DecidableEq e] [Nonempty e]

def blank (e : Type) [Fintype e] [DecidableEq e] : Mat e :=
  (Fintype.card e : ℝ)⁻¹ • (1 : Mat e)

theorem blank_full : (blank e).PosDef :=
  Matrix.PosDef.one.smul (by positivity : 0 < (Fintype.card e : ℝ)⁻¹)

theorem blank_state : State (blank e) := by
  refine ⟨blank_full.posSemidef,?_⟩
  rw [blank, trace_smul, Matrix.trace_one, Complex.smul_re, Complex.natCast_re, smul_eq_mul]
  exact inv_mul_cancel₀ (by positivity)

variable (W : Wiring (Fin 2) e) {B : Mat e}

def joint (B : Mat e) (t : ℝ) := wired W (qubit (orbit t)) B

def upper := wired W (qubit normal) 1

omit [Nonempty e] in
theorem joint_hermitian (b : B.IsHermitian) (t : ℝ) : (joint W B t).IsHermitian :=
  wired_hermitian W (hermitian _) b

omit [Nonempty e] in
theorem joint_history (hb : State B) :
    HistoryData (together W B paths) (deviceStates W B actualPlane) ∧
    joint W B ∈ together W B paths :=
  ⟨include_device W plane_history hb, ⟨_,plane_nonempty,rfl⟩⟩

omit [Nonempty e] in
theorem joint_average (b : B.IsHermitian) (t : ℝ) :
    MomentMatch (joint W B t) (wired W mixed B) :=
  wired_match W (signal_twirl _) B b

/-- The precise increment of the two information terms, in bits.
The wiring may even be different at the two comparison times. -/
theorem joint_gain (hb : State B) (V : Wiring (Fin 2) e)
    {C D : Mat (Fin 2 × e)} (c : C.IsHermitian) (f : D.IsHermitian)
    (m0 : MomentMatch (joint W B 0) C) (m1 : MomentMatch (joint V B 1) D) :
    symmetricInfo f + orderedInfo (joint_hermitian V hb.1.isHermitian 1) f -
      (symmetricInfo c + orderedInfo (joint_hermitian W hb.1.isHermitian 0) c) =
        binaryBits (3/8) - binaryBits (1/8) := by
  have h0 := total_of_wired W (signal_state 0) hb c m0
  have h1 := total_of_wired V (signal_state 1) hb f m1
  have in0 : entropyBits (hermitian (orbit 0)).eigenvalues = binaryBits (3/8) := by
    rw [spectral_entropy _ (r := 1/4) (by rw [initial_radius]; norm_num)]
    norm_num
  have in1 : entropyBits (hermitian (orbit 1)).eigenvalues = binaryBits (1/8) := by
    rw [spectral_entropy _ (r := 3/4) (by rw [final_radius]; norm_num)]
    norm_num
  refine (congrArg₂ (· - ·) h1 h0).trans ?_
  unfold deficit
  rw [in0,in1]
  ring

omit [Nonempty e] in
theorem joint_rate (hb : State B) :
    HasDerivAt (fun s => reading (upper W) (joint W B s)) (π / (4 * √5)) (1/2) := by
  simpa only [upper, joint, wired_read W _ _ hb] using actual_rate

omit [Nonempty e] in
theorem joint_fails (hb : State B) :
    ¬ BranchTest (fun s => reading (upper W) (joint W B s)) (1/2) :=
  obstruction (joint_rate W hb) (by positivity)

omit [Nonempty e] in
theorem upper_square : upper W * upper W = upper W := by
  rw [upper, wired_mul, one_mul, frozen_projector _ normal_unit]

theorem upper_nonzero : upper W ≠ 0 := by
  intro he
  have h := wired_trace W (qubit normal) (1 : Mat e)
  change (upper W).trace = _ at h
  rw [he, trace_zero, Ellipse.trace_one, one_mul, Matrix.trace_one] at h
  exact (Nat.cast_ne_zero.mpr Fintype.card_ne_zero) h.symm

theorem joint_affine :
    ∃ x y : ℝ, 0 < y ∧ joint W (blank e) (1/2) =
      x • (1 : Mat (Fin 2 × e)) + y • upper W := by
  obtain ⟨r,hr,h⟩ := half_spectral
  let a := (Fintype.card e : ℝ)⁻¹
  refine ⟨a*((1-r)/2), a*r, by unfold a; positivity, ?_⟩
  have h1 : wired W (qubit (orbit (1/2))) 1 =
      ((1-r)/2) • (1 : Mat (Fin 2 × e)) + r • upper W := by
    rw [h, ← wired_one W]
    simp only [upper, wired, add_kronecker, smul_kronecker, Matrix.mul_add, Matrix.add_mul,
      mul_smul_comm, smul_mul_assoc]
  have h2 : joint W (blank e) (1/2) = a • wired W (qubit (orbit (1/2))) 1 := by
    simp only [joint, blank, wired, kronecker_smul, mul_smul_comm, smul_mul_assoc, a]
  rw [h2, h1, smul_add, smul_smul, smul_smul]

theorem joint_upper :
    let a := joint_hermitian W (blank_full (e := e)).isHermitian (1/2)
    ∃ z ∈ levels a, block a z = upper W ∧ ∀ c ∈ levels a, c ≤ z := by
  obtain ⟨x,y,hy,hA⟩ := joint_affine W
  exact ⟨x+y,upper_block _ (upper_square W) (upper_nonzero W) hy hA⟩

end

end SymmetryOrderLaw.Device
