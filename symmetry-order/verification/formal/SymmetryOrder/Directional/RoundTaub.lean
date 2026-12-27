import SymmetryOrder.Directional.TaubJet

noncomputable section

open Real Set

namespace SymmetryOrder.Directional.Taub

open Berger Hopf

/-!
# Two explicit round events in regular vacuum regions
-/

def Event (L μ s u v : ℝ) :=
  At (a L) (b L μ) (U L μ) (V L μ) (N L μ s) 0 s ∧
  a L s = 1 ∧ b L μ s = 1 ∧ U L μ s = u ∧ V L μ s = v

theorem unit {L μ s : ℝ} (hl : 0 < L) (hg : L^2 * g s = 1)
    (hf : f μ s = g s/4) :
    Event L μ s s (2*df μ s) := by
  have hs := positive s
  have hq : 0 < f μ s := hf.symm ▸ (by positivity : 0 < g s/4)
  have ha : a L s = 1 := by
    apply (sq_eq_sq₀ (lapse hq hl).2.1.le zero_le_one).mp
    rw [a,mul_pow,sq_sqrt hs.le,hg,one_pow]
  have hb : b L μ s = 1 := by
    apply (sq_eq_sq₀ (lapse hq hl).2.2.le zero_le_one).mp
    rw [b,q,mul_pow,sq_sqrt hq.le,hf,mul_pow,one_pow]
    linarith only [hg]
  have e : 2*L*q μ s = 1 := hb
  refine ⟨vacuum hl hq,ha,hb,?_,?_⟩
  · rw [U,div_eq_iff (mul_pos hl hs).ne']
    apply mul_left_cancel₀ hl.ne'
    linear_combination s*e - s*hg
  · rw [V,div_eq_iff (mul_pos hl (show 0 < q μ s from sqrt_pos.mpr hq)).ne']
    linear_combination -df μ s * e

def firstL := 1/√5
def secondL := 2/√5
def firstM := (37:ℝ)/16
def secondM := (23:ℝ)/64

theorem alpha : Event firstL firstM 2 2 (-7/4) := by
  have hg : firstL^2 * g 2 = 1 := by
    rw [firstL,div_pow,sq_sqrt (by norm_num : (0:ℝ) ≤ 5)]
    norm_num [g]
  have hf : f firstM 2 = g 2 / 4 := by norm_num [f,firstM,g]
  have e : 2 * df firstM 2 = -7/4 := by norm_num [df,firstM,f,g]
  rw [← e]
  exact unit (by unfold firstL; positivity) hg hf

theorem beta : Event secondL secondM (-1/2) (-1/2) (13/4) := by
  have hg : secondL^2 * g (-1/2) = 1 := by
    rw [secondL,div_pow,sq_sqrt (by norm_num : (0:ℝ) ≤ 5)]
    norm_num [g]
  have hf : f secondM (-1/2) = g (-1/2) / 4 := by norm_num [f,secondM,g]
  have e : 2 * df secondM (-1/2) = 13/4 := by norm_num [df,secondM,f,g]
  rw [← e]
  exact unit (by unfold secondL; positivity) hg hf

end SymmetryOrder.Directional.Taub
