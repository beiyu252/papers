import SymmetryOrder.Rate.WeakField
import Mathlib.Analysis.InnerProductSpace.LinearMap

noncomputable section

open scoped RealInnerProductSpace

namespace SymmetryOrder.Rate

/-!
# Polarization of a scalar standard

This is an explicit extension principle to Hilbert-valued normal
responses at fixed classical area. It is not part of the time-slice
postulate. The symmetric bilinear form is tested only on equal
arguments. No assumption of simultaneous diagonalization is made.
-/

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {G R : ℝ} {F : ℝ → ℝ → ℝ}

structure Extension (d : E) (F : ℝ → ℝ → ℝ) where
  mixed : E →ₗ[ℝ] E →ₗ[ℝ] ℝ
  exchange : ∀ u v, mixed u v = mixed v u
  diagonal : ∀ w, F 0 0 + mixed w w = F (‖w‖/‖d‖) (‖w‖/‖d‖)

namespace Extension

variable {d : E} (K : Extension d F)

def evaluate (u v : E) := F 0 0+K.mixed u v

theorem scale (p q : E) (k : ℝ) (hk : k ≠ 0) :
    K.evaluate (k • p) (k⁻¹ • q) = K.evaluate p q := by
  simp only [evaluate,map_smul,LinearMap.smul_apply,smul_smul,inv_mul_cancel₀ hk,one_smul]

theorem square (h : Standard G R F) (x : E) :
    K.mixed x x = R/(2*G)*(‖x‖^2/‖d‖^2) := by
  have e := K.diagonal x
  rw [h.unique 0 0,h.unique,← pow_two (‖x‖/‖d‖),div_pow] at e
  linarith

theorem on_normals (h : Standard G R F) (x y : E) :
    K.evaluate (x+y) (x-y) = R/(2*G)*(1+(‖x‖^2-‖y‖^2)/‖d‖^2) := by
  rw [evaluate,map_add,LinearMap.add_apply,map_sub,map_sub,K.exchange y x,
    K.square h x,K.square h y,h.unique]
  ring

theorem unique (h : Standard G R F) (p q : E) :
    K.evaluate p q = R/(2*G)*(1+inner ℝ p q/‖d‖^2) := by
  have t := K.square h (p+q)
  rw [map_add K.mixed,LinearMap.add_apply,map_add,map_add,K.exchange q p,K.square h p,K.square h q,
    norm_add_sq_real] at t
  rw [evaluate,h.unique]
  simp only [div_eq_mul_inv] at t ⊢
  linarith

def canonical (d : E) (h : Standard G R F) : Extension d F where
  mixed := (R/(2*G)/‖d‖^2) • (innerₗ E)
  exchange p q := by
    change R/(2*G)/‖d‖^2*inner ℝ p q = R/(2*G)/‖d‖^2*inner ℝ q p
    rw [real_inner_comm]
  diagonal x := by
    change F 0 0 + R/(2*G)/‖d‖^2*inner ℝ x x = _
    rw [real_inner_self_eq_norm_sq,h.unique 0 0,h.unique,← pow_two (‖x‖/‖d‖),div_pow]
    ring

end Extension

end SymmetryOrder.Rate
