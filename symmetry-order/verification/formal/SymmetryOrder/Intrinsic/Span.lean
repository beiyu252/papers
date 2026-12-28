import SymmetryOrder.Intrinsic.Triaxial

noncomputable section

open Real Set

namespace SymmetryOrder.Intrinsic.Torus.Closure

open Kasner

/-!
# All amplitudes are attained

Folding the parameter to [0,1] adds two genuine vacuum metrics.
The flat and equal-axis ends are included for exact worst-case
error statements. The open interval gives the old marked family.
-/

def first (x : ℝ) := x*(x+1)/den x
def second (x : ℝ) := -x/den x
def third (x : ℝ) := (x+1)/den x

theorem powers (x : ℝ) :
    first x + second x + third x = 1 ∧ first x^2 + second x^2 + third x^2 = 1 := by
  have := den_pos x
  unfold first second third
  constructor <;> field_simp <;> unfold den <;> ring

theorem interior {x : ℝ} (a : 0 < x) (b : x < 1) :
    let P := family (1/x) ((one_lt_div a).mpr b)
    (first x,second x,third x) = (P.p,P.q,P.r) := by
  have m := den_pos x
  have n := den_pos (1/x)
  simp only [family,first,second,third,Prod.mk.injEq]
  refine ⟨?_,?_,?_⟩ <;> field_simp <;> unfold den <;> field_simp <;> ring

theorem vacuum (x : ℝ) {t : ℝ} (ht : 0 < t) :
    Frame.tensor (rate (first x) t) (rate (second x) t) (rate (third x) t)
      (deriv (rate (first x)) t) (deriv (rate (second x)) t) (deriv (rate (third x)) t) = 0 := by
  obtain ⟨a,b⟩ := powers x
  rw [(drate _ ht).deriv,(drate _ ht).deriv,(drate _ ht).deriv,Frame.contract]
  have e : rate (first x) t + rate (second x) t + rate (third x) t = 1/t := by
    unfold rate
    rw [← add_div,← add_div,a]
  have f : -first x/t^2 + -second x/t^2 + -third x/t^2 + rate (first x) t^2 +
      rate (second x) t^2 + rate (third x) t^2 = 0 := by
    unfold rate
    field_simp
    linarith only [a,b]
  have g (z : ℝ) : -z/t^2 + 1/t * rate z t = 0 := by
    unfold rate
    field_simp
    ring
  rw [e,f,g,g,g,neg_zero]
  funext i j
  cases i <;> cases j <;> rfl

def strength (x : ℝ) := (12/5)*(x*(x+1))^2/den x^3
def cap : ℝ := 16/45

theorem product (x : ℝ) : strength x = -12*(first x*second x*third x)/5 := by
  unfold strength first second third
  ring

theorem endpoints : strength 0 = 0 ∧ strength 1 = cap := by
  norm_num [strength,den,cap]

theorem range {x : ℝ} (h : x ∈ Icc (0:ℝ) 1) : strength x ∈ Icc 0 cap := by
  have a := den_pos x
  have b := h.1
  have c : 0 ≤ (x*(x+1)-2)^2 * (4*(x*(x+1))+1) := by positivity
  rw [strength,cap]
  refine ⟨by positivity,?_⟩
  rw [div_le_iff₀ (by positivity)]
  unfold den
  linarith only [c]

theorem attained {D : ℝ} (h : D ∈ Icc 0 cap) : ∃ x ∈ Icc (0:ℝ) 1, strength x = D := by
  have c : Continuous strength := by
    unfold strength
    exact Continuous.div (by fun_prop) (by unfold den; fun_prop)
      (fun x => pow_ne_zero _ (den_pos x).ne')
  exact intermediate_value_Icc zero_le_one c.continuousOn (by rwa [endpoints.1,endpoints.2])

end SymmetryOrder.Intrinsic.Torus.Closure
