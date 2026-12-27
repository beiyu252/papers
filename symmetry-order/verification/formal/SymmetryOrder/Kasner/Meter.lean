import SymmetryOrder.Kasner.Plane
import SymmetryOrder.Kasner.Shape

noncomputable section

open Real Set
open scoped ENNReal

namespace SymmetryOrder.Kasner

/-!
# From independent local calibrations to the whole-slice variation

Each point can use a different rule passing the same tests. The
transverse graph curvature d can vary with both labels.
-/

open Rate Rate.Directions
open Surface Leaf

def measured (P : Powers) (t a b c : ℝ) (d : ℝ → ℝ → ℝ) (L : ℝ → ℝ → Rule) (v : ℝ) :=
  let y := levelAt a c v
  avg (fun x => W y x * evaluate P t (radius a b y) (tilt a c v x) (d v x) (L v x)) / F y

def Tested (G a b c : ℝ) (L : ℝ → ℝ → Rule) : Prop :=
  ∀ v x, Tests G (radius a b (levelAt a c v)) (L v x)

theorem available (G a b c : ℝ) : ∃ L, Tested G a b c L :=
  ⟨fun v _ => answer G (radius a b (levelAt a c v)),fun _ _ => tests _ _⟩

def unitFactor (G t a b : ℝ) := (√(π*a*b))^3/(2*G*t^2)

variable (P : Powers) {t G a b c : ℝ} (d : ℝ → ℝ → ℝ) {L : ℝ → ℝ → Rule}

theorem normalize (G t a b y : ℝ) (hy : 0 ≤ y) :
    (radius a b y)^3/(2*G) * ((P.q/t^2) * (P.p*F y + ((P.r-P.p)*y)*J y)) / F y =
      unitFactor G t a b * P.q * weight P y := by
  rw [radius,mul_pow,pow_succ (√(F y)) 2,sq_sqrt (fpos hy).le,unitFactor,weight]
  have h := fpos hy
  field_simp

theorem entire (t : ℝ) (test : Tested G a b c L) :
    measured P t a b c d L = profile P (unitFactor G t a b) (amp a c) := by
  funext v
  dsimp only [measured]
  have e : (fun x => W (levelAt a c v) x *
      evaluate P t (radius a b (levelAt a c v)) (tilt a c v x) (d v x) (L v x)) =
      (fun x => (radius a b (levelAt a c v))^3/(2*G) *
        ((P.q/t^2) * (P.p*W (levelAt a c v) x +
          ((P.r-P.p)*levelAt a c v)*D (levelAt a c v) x))) := by
    funext x
    rw [calibrated (test v x),mul_left_comm,local_weight]
  rw [e,mult,mult,combine (wc _) (dc (ynn _ _ _))]
  exact normalize P G t a b _ (ynn a c v)

def law (G t a b c : ℝ) := 2*unitFactor G t a b * (-P.q) * change P (amp a c)

theorem reading (ht : 0 < t) (hg : 0 < G) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (test : Tested G a b c L) :
    total (measured P t a b c d L) (Icc 0 (2*π)) = ENNReal.ofReal (law P G t a b c) ∧
    0 < law P G t a b c := by
  have h : 0 < unitFactor G t a b := by unfold unitFactor; positivity
  have e : 0 < amp a c := by unfold amp; positivity
  rw [entire P d t test]
  exact ⟨variation P h e.le,mul_pos (mul_pos (mul_pos two_pos h)
    (neg_pos.mpr P.neg)) (gain_pos P e)⟩

end SymmetryOrder.Kasner
