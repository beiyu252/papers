import SymmetryOrder.Kasner.Meter

noncomputable section

open Real Set
open scoped ENNReal

namespace SymmetryOrder.Kasner

/-!
# Proper-time scaling with three unequal scale factors

E(t) is defined by the formula already obtained for a prescribed
sweep. The comparison uses no time translation or energy postulate.
-/

open Rate Rate.Directions
open Surface (amp)

namespace Powers

variable (P : Powers)

def energy (G t : ℝ) := law P G t (scale P.p t) (scale P.q t) (scale P.r t)

def sweep (t : ℝ) (d : ℝ → ℝ → ℝ) (L : ℝ → ℝ → Rule) :=
  measured P t (scale P.p t) (scale P.q t) (scale P.r t) d L

def check (G t : ℝ) := Tested G (scale P.p t) (scale P.q t) (scale P.r t)

theorem measurement {G t : ℝ} (hg : 0 < G) (ht : 0 < t) (d : ℝ → ℝ → ℝ)
    {L : ℝ → ℝ → Rule} (test : P.check G t L) :
    total (P.sweep t d L) (Icc 0 (2*π)) = ENNReal.ofReal (P.energy G t) ∧
    0 < P.energy G t :=
  reading P d ht hg (dscale _ ht).1 (dscale _ ht).1 (dscale _ ht).1 test

theorem positive_energy {G t : ℝ} (hg : 0 < G) (ht : 0 < t) :
    0 < P.energy G t := by
  obtain ⟨L,h⟩ := available G (scale P.p t) (scale P.q t) (scale P.r t)
  exact (P.measurement hg ht 0 h).2

def exponent := (1+3*P.r)/2
def growth := 2*(P.r-P.p)
def decay := (1-P.r+4*P.p)/2
def tilt (t : ℝ) := t^P.growth

theorem growth_pos : 0 < P.growth := mul_pos two_pos (sub_pos.mpr P.order)
theorem decay_pos : 0 < P.decay := by unfold decay; linarith only [P.small,P.pos]
theorem balance : P.exponent = P.decay + P.growth := by
  unfold exponent decay growth
  ring

theorem normalized {t : ℝ} (ht : 0 < t) :
    amp (scale P.p t) (scale P.r t) = P.tilt t := by
  rw [amp,scale,scale,← rpow_sub ht,tilt,growth,mul_comm (2:ℝ),
    Real.rpow_mul ht.le,Real.rpow_two]

theorem scale_factor {t : ℝ} (ht : 0 < t) :
    (√(π*scale P.p t*scale P.q t))^3 * t^P.exponent = (√π)^3 * t^2 := by
  rw [scale,scale,mul_assoc,← rpow_add ht,Real.sqrt_mul pi_pos.le,mul_pow,
    Real.sqrt_eq_rpow (t^(P.p+P.q)),← rpow_mul ht.le,← rpow_mul_natCast ht.le,mul_assoc,
    ← rpow_add ht,show (P.p+P.q)*(1/2)*(↑(3:ℕ):ℝ)+P.exponent = 2 by
      norm_num; unfold exponent; linarith only [P.trace]]
  norm_num

def factor (G : ℝ) := (√π)^3/G * (-P.q)

theorem factor_pos {G : ℝ} (hg : 0 < G) : 0 < P.factor G :=
  mul_pos (by positivity) (neg_pos.mpr P.neg)

theorem formula (G : ℝ) {t : ℝ} (ht : 0 < t) :
    P.energy G t * t^P.exponent = P.factor G * change P (P.tilt t) := by
  rw [energy,law,normalized _ ht,factor,unitFactor]
  have e := P.scale_factor ht
  calc
    _ = ((√(π*scale P.p t*scale P.q t))^3 * t^P.exponent) /
        (G*t^2) * (-P.q) * change P (P.tilt t) := by ring
    _ = _ := by rw [e]; field_simp

end Powers

end SymmetryOrder.Kasner
