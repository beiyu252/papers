import SymmetryOrder.Kasner.Metric
import SymmetryOrder.Kasner.Foliation
import SymmetryOrder.Kasner.Average
import SymmetryOrder.Directional.Cofactor

noncomputable section

open Real Set

namespace SymmetryOrder.Kasner.Surface

/-!
# Curvature and the independent rule on a periodic graph

A y-circle is a flat factor. Thus k = 0 and the spatial second form Z
has only one possible nonzero component d, of either sign.
-/

open Directional.Berger Index Rate.Directions
open Leaf (W F)

def tilt (a c v x : ℝ) := (c/a)*Graph.slope x v
def amp (a c : ℝ) := (c/a)^2
def levelAt (a c v : ℝ) := Graph.level (amp a c) v

theorem tilt_sq (a c v x : ℝ) : tilt a c v x ^ 2 = levelAt a c v * cos x^2 := by
  unfold tilt Graph.slope levelAt Graph.level amp
  ring

theorem ynn (a c v : ℝ) : 0 ≤ levelAt a c v := Graph.nonneg (sq_nonneg _) _

theorem metric {a : ℝ} (ha : 0 < a) (c v x : ℝ) :
    a^2 + (c * Graph.slope x v)^2 = (a*W (levelAt a c v) x)^2 := by
  rw [mul_pow a,Leaf.square (ynn a c v),← tilt_sq,tilt]
  field_simp

def radius (a b y : ℝ) := √(π*a*b)*√(F y)

theorem measure {a b y : ℝ} (ha : 0 < a) (hb : 0 < b) (hy : 0 ≤ y) :
    (2*π) * (∫ x in (0:ℝ)..2*π, a*b*W y x) = 4*π * (radius a b y)^2 := by
  rw [intervalIntegral.integral_const_mul,radius,mul_pow,sq_sqrt (by positivity),
    sq_sqrt (Leaf.fpos hy).le]
  unfold F Leaf.avg
  have := pi_pos
  field_simp
  ring

def H (P : Powers) (t s : ℝ) := (rate P.p t + s^2 * rate P.r t)/(1+s^2)
def curv (P : Powers) (t s : ℝ) := H P t s * rate P.q t

theorem spatial (P : Powers) (t s f g k : ℝ) :
    let R := Frame.R (rate P.p t) (rate P.q t) (rate P.r t) f g k
    (R X Index.Y Index.Y X + s * (R X Index.Y Index.Y Z + R Z Index.Y Index.Y X) +
      s^2 * R Z Index.Y Index.Y Z) / (1+s^2) = curv P t s := by
  dsimp only
  rw [Frame.sections,curv,H]
  ring

def evaluate (P : Powers) (t R s d : ℝ) (L : Rule) :=
  let A := R • form (H P t s) (rate P.q t) 0
  let B := R • form d 0 0
  L 0 (A+B) (A-B)

theorem calibrated {G R : ℝ} {L : Rule} (h : Tests G R L) (P : Powers) (t s d : ℝ) :
    evaluate P t R s d L = R^3/(2*G) * curv P t s := by
  rw [evaluate,h.resolve,determinant,determinant,curv]
  ring

theorem local_weight (P : Powers) (t a c v x : ℝ) :
    W (levelAt a c v) x * curv P t (tilt a c v x) =
      (P.q/t^2) * (P.p * W (levelAt a c v) x +
        ((P.r-P.p)*levelAt a c v)*Leaf.D (levelAt a c v) x) := by
  set y := levelAt a c v
  have hy : 0 ≤ y := ynn a c v
  have eq : W y x ^ 2 = 1 + y*cos x^2 := Leaf.square hy x
  have hw := Leaf.wpos hy x
  rw [curv,H,tilt_sq,← eq,rate,rate,rate,Leaf.D]
  by_cases e : t = 0
  · simp [e]
  field_simp
  linear_combination -P.p*P.q*eq

end SymmetryOrder.Kasner.Surface
