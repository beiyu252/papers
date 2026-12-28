import SymmetryOrder.Intrinsic.Decay

noncomputable section

open Real

namespace SymmetryOrder.Intrinsic.Torus

/-!
# Differential response and the zero-bias limit
-/

variable {G k D t : ℝ}

theorem zero_bias (ht : 0 < t) (G D : ℝ) :
    mass G 0 t D = π^2 * √D / (G*t) := by
  rw [mass,zero_pow (by decide : 2 ≠ 0),zero_add,sub_zero,
    show t^4 = (t^2)^2 by ring,sqrt_div' _ (by positivity),sqrt_sq (by positivity)]
  by_cases h : G = 0
  · simp [h]
  field_simp

theorem slope (hg : 0 < G) (hd : 0 < D) (ht : 0 < t) (k : ℝ) :
    HasDerivAt (fun x => mass G k x D)
      (-(1+2*k/root k D t)*mass G k t D/t) t := by
  have p : 0 < k^2+D/t^4 := by positivity
  have a : 0 < root k D t := sqrt_pos.mpr p
  have x := hasDerivAt_id' t
  have j := (hasDerivAt_const t D).div (x.pow 4) (show t^4 ≠ 0 by positivity)
  have s := (((j.const_add (k^2)).sqrt p.ne').sub_const k)
  have f := ((x.const_mul (π^2)).div_const G).mul s
  convert f using 1
  simp only [Pi.div_apply,Pi.pow_apply,Nat.cast_ofNat,zero_mul,zero_sub,mul_one,
    show (4:ℕ)-1 = 3 by decide]
  rw [mass,← root]
  have e : root k D t ^ 2 = k^2+D/t^4 := sq_sqrt p.le
  field_simp at e
  field_simp
  generalize root k D t = R at e ⊢
  rw [show D = R^2*t^4-k^2*t^4 by linarith only [e]]
  ring

theorem elasticity (hg : 0 < G) (hd : 0 < D) (ht : 0 < t) (hk : 0 ≤ k) :
    let E := fun x => mass G k x D
    t*deriv E t/E t = -1-2*k/root k D t ∧
    -3 < t*deriv E t/E t ∧ t*deriv E t/E t ≤ -1 := by
  have a := above (k := k) hd ht
  have g := hk.trans_lt a
  have b := positive (k := k) hg hd ht
  have h : t * deriv (fun x => mass G k x D) t / mass G k t D =
      -1-2*k/root k D t := by
    rw [(slope hg hd ht k).deriv]
    field_simp
    ring
  dsimp only
  rw [h]
  have l : 2*k/root k D t < 2 := (div_lt_iff₀ g).mpr (by linarith)
  have u : 0 ≤ 2*k/root k D t := by positivity
  exact ⟨rfl,by linarith,by linarith⟩

end SymmetryOrder.Intrinsic.Torus
