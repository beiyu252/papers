import SymmetryOrder.Directional.HopfMetric
import SymmetryOrder.Rate.ClosedTotal
import SymmetryOrder.Rate.Envelope

noncomputable section

open Real Filter Set Topology
open scoped ENNReal

namespace SymmetryOrder.Directional.Hopf

open Rate Rate.Directions

/-!
# A closed anisotropic expression with no artificial cap charges

The ordered coordinate is u = 2χ. The two limiting orbits are
circles. The limiting mass really is zero even though the spatial
trace need not be bounded there.
-/

def peak (a b : ℝ) := √(π*a*b/2)
def R (a b u : ℝ) := peak a b * √(sin u)

theorem area {a b x : ℝ} (ha : 0 < a) (hb : 0 < b) (hx : x ∈ Icc (0:ℝ) (π/2)) :
    R a b (2*x)^2 = π*a*b*sin x*cos x := by
  have h : 0 ≤ sin (2*x) := sin_nonneg_of_nonneg_of_le_pi (by linarith [hx.1]) (by linarith [hx.2])
  rw [R,peak,mul_pow,sq_sqrt (by positivity),sq_sqrt h,Real.sin_two_mul]
  ring

def curve (m u : ℝ) := m * (√(sin u))^3

theorem ends (m : ℝ) :
    Continuous (curve m) ∧ curve m 0 = 0 ∧ curve m π = 0 ∧ curve m (π/2) = m := by
  refine ⟨continuous_const.mul ((continuous_sqrt.comp continuous_sin).pow 3),?_⟩
  simp [curve]

theorem positive {m : ℝ} (h : 0 ≤ m) :
    total (curve m) (Icc 0 π) = ENNReal.ofReal (2*m) := by
  have e : 0 ≤ π/2 := by positivity
  have f : π/2 ≤ π := by linarith [pi_pos]
  have l : MonotoneOn (curve m) (Icc 0 (π/2)) := by
    intro x hx y hy hxy
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (sqrt_nonneg _)
      (sqrt_le_sqrt (sin_le_sin_of_le_of_le_pi_div_two (by linarith [hx.1,pi_pos]) hy.2 hxy)) _) h
  have r : AntitoneOn (curve m) (Icc (π/2) π) := by
    intro x hx y hy hxy
    have d : sin y ≤ sin x := by
      rw [← Real.sin_pi_sub y,← Real.sin_pi_sub x]
      exact sin_le_sin_of_le_of_le_pi_div_two (by linarith [hy.2,pi_pos])
        (by linarith [hx.1]) (by linarith)
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (sqrt_nonneg _) (sqrt_le_sqrt d) _) h
  obtain ⟨_,hl,hr,hc⟩ := ends m
  simpa only [hc] using two_sides e f l r hl hr

theorem absolute (m : ℝ) : total (curve m) (Icc 0 π) = ENNReal.ofReal (2*|m|) := by
  rcases le_total 0 m with h | h
  · rw [abs_of_nonneg h,positive h]
  · have e : (fun u => -curve m u) = curve (-m) := by funext u; simp [curve]
    rw [← invert (curve m),e,abs_of_nonpos h,positive (neg_nonneg.mpr h)]

def point (G a b U V : ℝ) := peak a b ^ 3/(2*G) * psi (twist a b) U V
def energy (G a b U V : ℝ) := peak a b ^ 3/G * |psi (twist a b) U V|

theorem energy_eq {G : ℝ} (hg : 0 < G) (a b U V : ℝ) :
    total (curve (point G a b U V)) (Icc 0 π) = ENNReal.ofReal (energy G a b U V) := by
  have h : 0 ≤ peak a b ^ 3/(2*G) := by unfold peak; positivity
  rw [absolute,point,abs_mul,abs_of_nonneg h,energy]
  congr 1
  ring

def profile {W : Type*} (F : W → ℝ → Rule) (d : W → ℝ → ℝ)
    (a b U V : ℝ) (w : W) (u : ℝ) :=
  let t := time (R a b u) U V
  let z := space (R a b u) (twist a b) (d w u)
  F w u 0 (t+z) (t-z)

theorem whole {W : Type*} [Nonempty W] {G a b : ℝ} (hg : 0 < G)
    (F : W → ℝ → Rule) (d : W → ℝ → ℝ) (h : ∀ w u, Tests G (R a b u) (F w u)) (U V : ℝ) :
    (∀ w, profile F d a b U V w = curve (point G a b U V)) ∧
      low (profile F d a b U V) (Icc 0 π) = ENNReal.ofReal (energy G a b U V) := by
  have e (w : W) : profile F d a b U V w = curve (point G a b U V) := by
    funext u
    unfold profile
    rw [mass (h w u),curve,point,R]
    ring
  refine ⟨e,?_⟩
  simp only [low,e,energy_eq hg,iInf_const]

end SymmetryOrder.Directional.Hopf
