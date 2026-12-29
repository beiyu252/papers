import SymmetryOrderLaw.Wired

/-!
Complete histories on a larger device. Undo a fixed wiring and trace
out the auxiliary system. On the product family this is a left inverse.
The effect identity below holds also on correlated inputs.
-/

namespace SymmetryOrderLaw.Device

open Matrix Finset
open scoped Kronecker ComplexOrder Matrix.Norms.Operator

noncomputable section

variable {d e : Type} [Fintype d] [DecidableEq d] [Fintype e] [DecidableEq e]
variable (W : Wiring d e) {B : Mat e}

def undo (R : Mat (d × e)) : Mat (d × e) :=
  star (W : Mat (d × e)) * R * (W : Mat (d × e))

def marginal (R : Mat (d × e)) : Mat d :=
  Matrix.of fun i j => ∑ a, undo W R (i,a) (j,a)

theorem undo_wired (A : Mat d) (B : Mat e) : undo W (wired W A B) = A ⊗ₖ B := by
  let U : Mat (d × e) := W
  have hu : star U * U = 1 := mem_unitaryGroup_iff'.mp W.property
  unfold undo wired
  rw [← mul_assoc, ← mul_assoc, mem_unitaryGroup_iff'.mp W.property,
    one_mul, mul_assoc, hu, mul_one]

theorem marginal_wired (A : Mat d) (hb : State B) : marginal W (wired W A B) = A := by
  ext i j
  simp only [marginal, Matrix.of_apply, undo_wired, kronecker_apply, ← Finset.mul_sum]
  change A i j * B.trace = A i j
  rw [state_trace hb, mul_one]

theorem test_marginal (P : Mat d) (R : Mat (d × e)) :
    reading (wired W P 1) R = reading P (marginal W R) := by
  unfold reading wired
  let U : Mat (d × e) := W
  have h : (U * (P ⊗ₖ (1 : Mat e)) * star U * R).trace =
      ((P ⊗ₖ (1 : Mat e)) * undo W R).trace := by
    rw [mul_assoc, Matrix.mul_assoc, trace_mul_comm U, Matrix.mul_assoc]
    rfl
  rw [h]
  congr 1
  simp only [trace, Fintype.sum_prod_type, diag_apply, Matrix.mul_apply,
    kronecker_apply, Matrix.one_apply, mul_ite, mul_one, mul_zero, ite_mul, zero_mul,
    marginal, Matrix.of_apply, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Finset.sum_comm]
  simp

def embed (B : Mat e) : Mat d →L[ℝ] Mat (d × e) :=
  LinearMap.toContinuousLinearMap (𝕜 := ℝ) {
    toFun := fun A => wired W A B
    map_add' := by
      intro X Y
      simp only [wired, add_kronecker, Matrix.mul_add, Matrix.add_mul]
    map_smul' := by
      intro r X
      simp only [wired, smul_kronecker, mul_smul_comm, smul_mul_assoc, RingHom.id_apply] }

def together (B : Mat e) (Γ : Set (ℝ → Mat d)) : Set (ℝ → Mat (d × e)) :=
  (fun γ t => embed W B (γ t)) '' Γ

def deviceStates (B : Mat e) (K : Set (Mat d)) : Set (Mat (d × e)) :=
  (embed W B) '' K

theorem include_device {Γ : Set (ℝ → Mat d)} {K : Set (Mat d)}
    (h : HistoryData Γ K) (hb : State B) :
    HistoryData (together W B Γ) (deviceStates W B K) := by
  have hd (γ) (hg : γ ∈ Γ) (t : ℝ) :
      HasDerivAt (fun s => embed W B (γ s)) (embed W B (deriv γ t)) t :=
    (embed W B).hasFDerivAt.comp_hasDerivAt t (h.regular γ hg t).hasDerivAt
  refine ⟨?_,?_,?_,?_,?_,?_⟩
  · rintro _ ⟨γ,hg,rfl⟩ t
    exact (hd γ hg t).differentiableAt
  · rintro _ ⟨X,hx,rfl⟩
    exact wired_state W (h.valid X hx) hb
  · rintro _ ⟨γ,hg,rfl⟩ t
    exact ⟨γ t,h.inside γ hg t,rfl⟩
  · rintro _ ⟨X,hx,rfl⟩
    obtain ⟨γ,hg,rfl⟩ := h.through X hx
    exact ⟨_,⟨γ,hg,rfl⟩,rfl⟩
  · rintro _ ⟨γ,hg,rfl⟩ _ ⟨η,hη,rfl⟩ a b ha hb' hab
    refine ⟨_,h.mixing hg hη ha hb' hab,?_⟩
    funext s
    simp only [Pi.add_apply, Pi.smul_apply, map_add, map_smul]
  · rintro _ ⟨γ,hg,rfl⟩ _ ⟨η,hη,rfl⟩ t s he
    change wired W (γ t) B = wired W (η s) B at he
    have hr := congrArg (marginal W) he
    rw [marginal_wired W _ hb, marginal_wired W _ hb] at hr
    exact (hd γ hg t).deriv.trans ((congrArg (embed W B) (h.unique γ hg η hη t s hr)).trans
      (hd η hη s).deriv.symm)

end

end SymmetryOrderLaw.Device
