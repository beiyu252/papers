import Unified.MatrixPrior

/-! A normalized cyclic reference is forced on every full matrix chart.
Two isometries with orthogonal ranges obstruct the same prescription. -/
noncomputable section
namespace Unified.Cosmos
open Matrix Finset SymmetryOrderLaw
open SymmetryOrder.Kraus (mixed)
open scoped ComplexOrder

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A]

def Tracial (τ : Input A) : Prop :=
  ∀ x y, τ.read (x*y) = τ.read (y*x)

theorem no_trace (τ : Input A) {u v : A} (hu : star u * u = 1) (hv : star v * v = 1)
    (orth : star u * v = 0) : ¬ Tracial τ := by
  intro c
  have e := congrArg star orth
  rw [StarMul.star_mul,star_star,star_zero] at e
  let p := u * star u
  let q := v * star v
  have pp : p*p = p := by
    unfold p
    rw [← mul_assoc,mul_assoc u (star u),hu,mul_one]
  have qq : q*q = q := by
    unfold q
    rw [← mul_assoc,mul_assoc v (star v),hv,mul_one]
  have pq : p*q = 0 := by
    unfold p q
    rw [← mul_assoc,mul_assoc u (star u),orth,mul_zero,zero_mul]
  have qp : q*p = 0 := by
    unfold p q
    rw [← mul_assoc,mul_assoc v (star v),e,mul_zero,zero_mul]
  have hp : star p = p := by simp [p]
  have hq : star q = q := by simp [q]
  have h := τ.positive (1-p-q)
  have rp : τ.read p = 1 := by rw [show p = u*star u from rfl,c,hu,τ.unit]
  have rq : τ.read q = 1 := by rw [show q = v*star v from rfl,c,hv,τ.unit]
  simp only [star_sub,star_one,hp,hq,sub_mul,mul_sub,one_mul,mul_one,pp,qq,pq,qp,
    map_sub,map_zero,rp,rq,τ.unit] at h
  linarith

variable {I : Type} [Fintype I] [DecidableEq I]

theorem unit_resolution : (∑ i : I, Matrix.single i i (1 : ℂ)) = (1 : Mat I) := by
  ext i j
  rw [Matrix.sum_apply,Finset.sum_eq_single i]
  · simp [Matrix.single,Matrix.one_apply]
  · intro b _ hb
    simp [Matrix.single,hb]
  · simp

theorem corner_weight (τ : Input (Mat I)) (cyc : Tracial τ) (i : I) :
    τ.read (Matrix.single i i 1) = weight I := by
  have same (j : I) : τ.read (Matrix.single j j 1) = τ.read (Matrix.single i i 1) := by
    simpa using cyc (Matrix.single j i 1) (Matrix.single i j 1)
  have sum : (∑ j, τ.read (Matrix.single j j 1)) = 1 := by rw [← map_sum,unit_resolution,τ.unit]
  simp only [same,Finset.sum_const,card_univ,nsmul_eq_mul] at sum
  letI : Nonempty I := ⟨i⟩
  exact eq_inv_of_mul_eq_one_right sum

theorem corner_real (τ : Input (Mat I)) (cyc : Tracial τ) (i : I) (z : ℂ) :
    τ.read (Matrix.single i i z) = weight I * z.re := by
  have hs := τ.realStar (Matrix.single i i z)
  change τ.read ((Matrix.single i i z)ᴴ) = _ at hs
  rw [Matrix.conjTranspose_single] at hs
  have eq : z+star z = (2*z.re : ℝ) • (1 : ℂ) := by
    apply Complex.ext <;> simp [Complex.real_smul]
    ring
  have he := congrArg (fun w => τ.read (Matrix.single i i w)) eq
  dsimp only at he
  rw [Matrix.single_add,← Matrix.smul_single,map_add,map_smul,smul_eq_mul,hs,
    corner_weight τ cyc] at he
  linarith

theorem unique_trace (τ : Input (Mat I)) (cyc : Tracial τ) (X : Mat I) :
    τ.read X = reading (mixed I) X := by
  have corner (i : I) : τ.read (Matrix.single i i 1 * X) = weight I * (X i i).re := by
    let e : Mat I := Matrix.single i i 1
    have h : τ.read (e*X*e) = τ.read (e*X) := by
      rw [cyc (e*X) e,← mul_assoc,show e*e=e by simp [e]]
    change τ.read (e*X) = _
    rw [← h]
    unfold e
    rw [Matrix.single_mul_mul_single,one_mul,mul_one,corner_real τ cyc]
  calc
    _ = τ.read ((∑ i : I, Matrix.single i i 1)*X) := by rw [unit_resolution,one_mul]
    _ = _ := by
      rw [Finset.sum_mul,map_sum,white_reading,Matrix.trace,Complex.re_sum,Finset.mul_sum]
      exact Finset.sum_congr rfl fun i _ => corner i

theorem mixed_cyclic [Nonempty I] : Tracial (matrixInput (white_state I)) := by
  intro X Y
  change reading (mixed I) (X*Y) = reading (mixed I) (Y*X)
  rw [white_reading,white_reading,trace_mul_comm]

end Unified.Cosmos
