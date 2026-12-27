import SymmetryOrder.Directional.Taub
import SymmetryOrder.Directional.Einstein

noncomputable section

open Real Set

namespace SymmetryOrder.Directional.Taub

open Berger Hopf

/-!
# Vacuum tests on the entire positive-lapse region

The residuals are checked before any choice of initial slice.
-/

variable {L μ s : ℝ}

theorem twist_eq (hl : 0 < L) (μ s : ℝ) :
    Y (a L) (b L μ) s = 2*q μ s/(L*g s) := by
  have hg := positive s
  rw [Y,twist,a,b,mul_pow,sq_sqrt hg.le]
  field_simp

theorem square_eq (L s : ℝ) : (1/a L s)^2 = 1/(L^2*g s) := by
  rw [a,div_pow,one_pow,mul_pow,sq_sqrt (positive s).le]

theorem reduction (hf : 0 < f μ s) :
    s*g s*df μ s - (1-s^2)*(q μ s)^2 + g s = 0 ∧
    g s*ddf μ s = -2-2*(q μ s)^2-4*s*df μ s := by
  have h := positive s
  rw [show q μ s ^ 2 = f μ s by rw [q,sq_sqrt hf.le]]
  exact ⟨constraint μ s,by rw [ddf,mul_div_cancel₀ _ h.ne']⟩

variable (hl : 0 < L) (hf : 0 < f μ s)

include hl hf

theorem temporal :
    residual (1/a L s) (Y (a L) (b L μ) s) (U L μ s) (V L μ s) 0 = 0 := by
  have hg := positive s
  have hp : 0 < q μ s := sqrt_pos.mpr hf
  rw [Berger.residual,twist_eq hl,square_eq,U,V]
  field_simp
  have h := (reduction hf).1
  unfold g at h ⊢
  linarith only [h]

theorem du :
    HasDerivAt (U L μ) (N L μ s *
      dU (1/a L s) (Y (a L) (b L μ) s) (U L μ s) (V L μ s) 0) s := by
  have hg := positive s
  have hp : 0 < q μ s := sqrt_pos.mpr hf
  have he := (((dq hf).const_mul 2).mul (hasDerivAt_id' s)).div
    ((dg s).const_mul L) (mul_pos hl hg).ne'
  convert he using 1
  rw [dU,square_eq,twist_eq hl,U,V,N,Pi.mul_apply]
  field_simp
  have h := (reduction hf).1
  unfold g at h ⊢
  linarith only [h]

theorem dv :
    HasDerivAt (V L μ) (N L μ s *
      dV (Y (a L) (b L μ) s) (U L μ s) (V L μ s) 0) s := by
  have hg := positive s
  have hp : 0 < q μ s := sqrt_pos.mpr hf
  have he := (next μ s).div ((dq hf).const_mul L) (mul_pos hl hp).ne'
  convert he using 1
  rw [dV,twist_eq hl,U,V,N]
  field_simp
  obtain ⟨h,k⟩ := reduction hf
  have h₁ := congrArg (fun y => y*g s*q μ s^2) k
  have h₂ := congrArg (fun y => y*q μ s^2) h
  unfold g at h₂ h₁ ⊢
  linarith only [h₂,h₁]

theorem vacuum : At (a L) (b L μ) (U L μ) (V L μ) (N L μ s) 0 s := by
  obtain ⟨hn,ha,hb⟩ := lapse hf hl
  exact ⟨hn,ha,hb,horizontal hl hf,vertical hl hf,temporal hl hf,du hl hf,dv hl hf⟩

end SymmetryOrder.Directional.Taub
