import SymmetryOrder.Directional.HigherRates

noncomputable section

open Real Set Filter Topology

namespace SymmetryOrder.Directional.Berger.Trace

open Hopf

/-!
# Actual proper-time derivatives of one scalar

The signal may be defined arbitrarily outside the observation
window. Only local equality to the calibrated second moment is used.
-/

def Q₁ (v : Orbit) (s : ℝ) := 2*h v s*h₁ v s+4/5*w₁ v s
def Q₂ (v : Orbit) (s : ℝ) := 2*(h₁ v s^2+h v s*h₂ v s)+4/5*w₂ v s
def Q₃ (v : Orbit) (s : ℝ) := 6*h₁ v s*h₂ v s+2*h v s*h₃ v s+4/5*w₃ v s

variable {v : Orbit} {s : ℝ}

theorem dq (e : Solution v s) : HasDerivAt (Q v) (Q₁ v s) s := by
  convert ((mean_rate e).fun_pow 2).fun_add ((dw e).const_mul (4/5)) using 1
  norm_num [Q₁]

theorem dq₁ (e : Solution v s) : HasDerivAt (Q₁ v) (Q₂ v s) s := by
  convert (((mean_rate e).const_mul 2).fun_mul (dh₁ e)).fun_add
    ((dw₁ e).const_mul (4/5)) using 1
  unfold Q₂
  ring

theorem dq₂ (e : Solution v s) : HasDerivAt (Q₂ v) (Q₃ v s) s := by
  convert ((((dh₁ e).fun_pow 2).fun_add ((mean_rate e).fun_mul (dh₂ e))).const_mul 2).fun_add
    ((dw₂ e).const_mul (4/5)) using 1
  norm_num [Q₃]
  ring

structure Samples (q : ℝ → ℝ) (t q₀ q₁ q₂ q₃ : ℝ) : Prop where
  base : q t = q₀
  one : HasDerivAt q q₁ t
  two : HasDerivAt (deriv q) q₂ t
  three : HasDerivAt (deriv (deriv q)) q₃ t

theorem reads {q : ℝ → ℝ} (law : ∀ᶠ t in 𝓝 s, Solution v t)
    (same : q =ᶠ[𝓝 s] Q v) :
    Samples q s (Q v s) (Q₁ v s) (Q₂ v s) (Q₃ v s) := by
  have e := law.self_of_nhds
  have d₁ : deriv q =ᶠ[𝓝 s] Q₁ v := by
    filter_upwards [law,same.deriv] with t ht he
    exact he.trans (dq ht).deriv
  have d₂ : deriv (deriv q) =ᶠ[𝓝 s] Q₂ v := by
    filter_upwards [law,d₁.deriv] with t ht he
    exact he.trans (dq₁ ht).deriv
  exact ⟨same.eq_of_nhds,(dq e).congr_of_eventuallyEq same,
    (dq₁ e).congr_of_eventuallyEq d₁,(dq₂ e).congr_of_eventuallyEq d₂⟩

end SymmetryOrder.Directional.Berger.Trace
