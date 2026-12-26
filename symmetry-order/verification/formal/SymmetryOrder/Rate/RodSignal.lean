import SymmetryOrder.Rate.TwoRates
import SymmetryOrder.Rate.Rates

noncomputable section

open Real Set
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# The instantaneous directional rates on a round section

A mark at polar angle x carries a unit rod. The fraction of its
squared length in the radial direction is r. We use proper time and
normalize all rates by the physical radius.
-/

open Lens

variable {P : Type} [Motion P] (p : P)

def anisotropy (t : ℝ) := scale p t * fp p t
def probe (t x r : ℝ) := scale p t * (r*α p t x + (1-r)*β p t x)
def volumeRate (t x : ℝ) := scale p t * ((α p t x+2*β p t x)/3)
def coefficient (x r : ℝ) := (1-3*r)*sin x^2

theorem coeff_range (x : ℝ) {r : ℝ} (hr : r ∈ Icc (0:ℝ) 1) :
    coefficient x r ∈ Icc (-2:ℝ) 1 := by
  have s : sin x ^ 2 ≤ 1 := by nlinarith [cos_sq' x,sq_nonneg (cos x)]
  have u := mul_nonneg hr.1 (sq_nonneg (sin x))
  have t := mul_le_of_le_one_left (sq_nonneg (sin x)) hr.2
  unfold coefficient
  constructor <;> linarith

theorem every_rod {L : ℝ} (h : L ∈ Icc (-2:ℝ) 1) :
    ∃ r ∈ Icc (0:ℝ) 1, coefficient (π/2) r = L := by
  refine ⟨(1-L)/3,⟨by linarith [h.2],by linarith [h.1]⟩,?_⟩
  rw [coefficient,sin_pi_div_two]
  ring

theorem volume_read {t : ℝ} (ha : 0 < scale p t) (x : ℝ) :
    volumeRate p t x = speed p t := by
  unfold volumeRate α β D speed
  rw [(derivatives p t).1.deriv]
  field_simp
  ring

theorem rod_read {t : ℝ} (ha : 0 < scale p t) (hf : f p t = 0) (x r : ℝ) :
    probe p t x r = speed p t + coefficient x r * anisotropy p t := by
  unfold probe α β D c W speed coefficient anisotropy
  rw [hf,(derivatives p t).1.deriv]
  simp only [zero_mul,add_zero,div_one]
  field_simp
  ring

def angularRate (t z : ℝ) := speed p t + anisotropy p t * (1-z)
def cutSignal (t : ℝ) (b : Frame) :=
  let v := angularRate p t (b.x^2)
  let s := 3*anisotropy p t
  1 + ((v-s*b.u^2)*(v-s*b.v^2)-(s*b.u*b.v)^2)

theorem polar (t : ℝ) (b : Frame) :
    cutSignal p t b = 1+angularRate p t (b.x^2) *
      (angularRate p t (b.x^2)-3*anisotropy p t*(b.u^2+b.v^2)) := by
  dsimp only [cutSignal]
  ring

theorem identified (w : Rates) {t k : ℝ} (hv : speed p t = w.v)
    (hs : anisotropy p t = k*w.s) : cutSignal p t = w.curvature k := by
  funext b
  rw [polar]
  unfold angularRate Rates.curvature Rates.angular
  rw [hv,hs]
  ring

end SymmetryOrder.Rate.Shape.Sharp
