import Unified.Resonance
import Unified.PhasePeak

/-!
The peak polynomial and all its powers belong to the finite Fourier
algebra. The argument uses both signs of each coordinate frequency.
-/
noncomputable section
namespace Unified.Phases

open Finset
open scoped ComplexConjugate

variable {J : Type} [Fintype J]

theorem signed_mem (ω : J → ℝ) (k : J → ℤ) (i : J) (m : ℤ) :
    wave ((m : ℝ) * ω i) ((m : ℝ) * (k i : ℝ)) ∈ poly ω k := by
  classical
  simpa [harmonic,ite_smul,zsmul_eq_mul] using
    harmonic_mem ω k (fun j => if j = i then m else 0)

theorem coord_mem (ω : J → ℝ) (k : J → ℤ) (i : J) :
    (fun t s => (((orbit ω t * direction k s) i).re : ℂ)) ∈ poly ω k := by
  have p : wave (ω i) (k i) ∈ poly ω k := by simpa using signed_mem ω k i 1
  have m : wave (-ω i) (-(k i : ℝ)) ∈ poly ω k := by simpa using signed_mem ω k i (-1)
  have u := (poly ω k).smul_mem (2 : ℂ)⁻¹ (add_mem p m)
  convert u using 1
  funext t s
  have h := Complex.add_conj (angle (ω i*t+(k i:ℝ)*s))
  rw [angle_conj] at h
  simp only [Pi.smul_apply,Pi.add_apply,smul_eq_mul,wave,neg_mul,← neg_add,Pi.mul_apply,
    orbit,direction,← angle_add,h,Complex.ofReal_mul,Complex.ofReal_ofNat]
  ring

theorem peak_mem (ω : J → ℝ) (k : J → ℤ) :
    (fun t s => (peak (orbit ω t * direction k s) : ℂ)) ∈ poly ω k := by
  let b (i : J) (t s : ℝ) := (((orbit ω t * direction k s) i).re : ℂ)
  have hb (i) : b i ∈ poly ω k := by simpa only [b] using coord_mem ω k i
  have hm : (1 + ∑ i, (1 + b i)) ∈ poly ω k :=
    add_mem (poly_one _ _) (sum_mem fun i _ => add_mem (poly_one _ _) (hb i))
  convert hm using 1
  funext t s
  simp only [peak,Complex.ofReal_add,Complex.ofReal_one,Complex.ofReal_sum,Pi.add_apply,
    Pi.one_apply,Finset.sum_apply,b]

end Unified.Phases
