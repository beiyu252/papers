import SymmetryOrder.Reaction.Energy
import Mathlib.Analysis.SpecialFunctions.Sqrt

noncomputable section

open Filter Real Topology

namespace SymmetryOrder.Reaction.Cell

/-!
# Time derivatives with three distinct principal rates
-/

def products (h : Tri) : Tri := (h.2.1*h.2.2,h.2.2*h.1,h.1*h.2.1)
def drift (h d : Tri) : Tri :=
  (d.2.1*h.2.2+h.2.1*d.2.2,d.2.2*h.1+h.2.2*d.1,d.1*h.2.1+h.1*d.2.1)

def change (h d : Tri) (q : ℝ) := (6/5)*(2*inner3 (products h) (drift h d) - 2*pair h*q/3)

theorem dispersion (h : Tri) : excess h = (6/5)*(norm2 (products h)-(pair h)^2/3) := by
  rw [unequal,sq_components]
  simp only [products,pair]
  ring

variable {x : ℝ → Phase} {t : ℝ} {D : Coupling}

theorem productsD {h : ℝ → Tri} {d : Tri} (m : HasDerivAt h d t) :
    HasDerivAt (fun s => products (h s)) (drift (h t) d) t := by
  have a := fstD m
  have b := fstD (sndD m)
  have c := sndD (sndD m)
  exact (b.mul c).prodMk ((c.mul a).prodMk (a.mul b))

theorem dispersionD {h : ℝ → Tri} {d : Tri} {q : ℝ} (m : HasDerivAt h d t)
    (p : HasDerivAt (fun s => pair (h s)) q t) :
    HasDerivAt (fun s => excess (h s)) (change (h t) d q) t := by
  simp only [dispersion]
  convert ((lengthD (productsD m)).sub ((p.pow 2).div_const 3)).const_mul (6/5) using 1
  norm_num [change]

theorem physicalD (m : HasDerivAt x (field D (x t)) t) (v : valid D (x t)) :
    HasDerivAt (fun s => volume (x s).1) (theta (x t).2.1 * volume (x t).1) t := by
  have n := npos v.1
  convert (volumeD (h := (x t).2.1) (fstD m)).inv n.ne' using 1
  unfold volume
  field_simp

def power (h p : Tri) := -theta h*pair h - inner3 h p

theorem pairD (m : HasDerivAt x (field D (x t)) t) (v : valid D (x t)) :
    HasDerivAt (fun s => pair (x s).2.1)
      (power (x t).2.1 (pressure D (x t).1 (x t).2.2)) t := by
  convert squareD (fstD (sndD m)) using 1
  simp only [field,velocity,power,v.2.2]
  ring

end SymmetryOrder.Reaction.Cell
