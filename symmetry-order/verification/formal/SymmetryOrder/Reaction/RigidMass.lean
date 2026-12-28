import SymmetryOrder.Reaction.Rigid
import SymmetryOrder.Reaction.NoEdge
import SymmetryOrder.Reaction.Bridge
import SymmetryOrder.Reaction.Closed

noncomputable section

open Real Set

namespace SymmetryOrder.Reaction.Pulse

open Intrinsic Material

/-!
# Independent total and prediction from an earlier reference

The pressure multiplier enters the enthalpy readout. Even on a
rigid slice that single setting can change with time.
-/

def gamma := 1/(8*π)

def vessel (a : ℝ) := ∫ x in (0:ℝ)..π, 4*π*a^3*sin x^2

theorem volume (a : ℝ) : vessel a = Closed.V*a^3 := by
  have h : ∀ x : ℝ, HasDerivAt (fun t => t/2 - sin (2*t)/4) (sin x^2) x := by
    intro x
    convert ((hasDerivAt_id' x).div_const 2).sub
      ((((hasDerivAt_id' x).const_mul 2).sin).div_const 4) using 1
    rw [cos_two_mul']
    linear_combination (sin_sq_add_cos_sq x)/2
  have i : (∫ x in (0:ℝ)..π, sin x^2) = π/2 := by
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => h x)
      ((continuous_sin.pow 2).intervalIntegrable _ _)]
    simp
  rw [vessel,intervalIntegral.integral_const_mul,i,Closed.V]
  ring

variable (D : Medium)

def enthalpy (p : ℝ) := axis (2*D.n*D.μ+p) (D.n*D.μ)

def assay (a t x j : ℝ) :=
  Tail.site (patch a t x j) (enthalpy D (load a t x)) (D.live (clock t x)) (D.allowed _)

def measure (a t x j k b i : ℝ) :=
  vessel a * (send (D.test (clock t x)) (assay D a t x j) k b).read i gamma k

theorem response {a x : ℝ} (p : 0 < a) (q : x ∈ Ioo 0 π)
    (d : D.density = 3/a^2) (t j : ℝ) :
    let A := assay D a t x j
    A.trace = D.density ∧ A.shearCost = 0 ∧
    A.stress = 2/(a^2*lapse t x) ∧
    A.arm.dispersion A.r = (D.n*D.μ)^2*(1-D.z^2) := by
  have y := (equations p q t j).2.2.2.2
  refine ⟨y.1.trans d.symm,y.2,?_,spin_noise _ _ _ _ _⟩
  change (enthalpy D (load a t x)).mean (D.live (clock t x)) = _
  rw [enthalpy,Medium.live,spin_mean]
  unfold Medium.density at d
  unfold load
  linear_combination d

theorem prediction {a x k : ℝ} (p : 0 < a) (q : x ∈ Ioo 0 π) (hk : 0 ≤ k)
    (d : D.density = 3/a^2) (u : D.u ≠ 0)
    (t j b τ l w z : ℝ) (s : Sample) :
    let i := D.info τ s l w z
    let E := measure D a t x j k b i
    0 < E ∧ E = 3*Closed.V*a ∧
    E = vessel a * Medium.predict D.n D.μ D.z (norm2 (D.live τ)) i := by
  have h : 0 < (D.test τ).I := by rw [D.index]; positivity
  let A := assay D a t x j
  have e : total (D.test τ) s l w z = total (D.test (clock t x)) A k 1 b :=
    D.kept _ _ _ _ _ _ _ _ _ _
  have f := (transport s A l w z k 1 b h hk (show 0 < gamma by unfold gamma; positivity) e).1
  have r := response D p q d t j
  have g : Intrinsic.density gamma k A.B = D.density := by
    change charge gamma k A.trace A.shearCost = _
    rw [r.1,r.2.1,charge,isotropic _ hk,abs_of_pos D.positive,gamma]
    have := Real.pi_pos
    field_simp
  dsimp only
  rw [measure,D.recovered,Medium.info,f,g]
  have a' := Closed.vol
  rw [volume]
  refine ⟨mul_pos (by positivity) D.positive,?_,rfl⟩
  rw [d]
  field_simp

end SymmetryOrder.Reaction.Pulse
