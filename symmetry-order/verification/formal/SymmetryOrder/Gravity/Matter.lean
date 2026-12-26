import SymmetryOrder.Gravity.Closed

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-!
# Identity-map matter on spheres and the homogeneous cylinder

The identity map is written in extrinsic coordinates. Its second derivative
along each unit great circle is normal to the target. Taking the trace
over 3 (respectively 2) directions gives its harmonic-map equation.
-/

namespace SphereMatter

def path (a y u t : ℝ) := cos (t/a)*y + sin (t/a)*u
def speed (a y u t : ℝ) := (-sin (t/a)*y + cos (t/a)*u)/a

theorem first (a y u t : ℝ) : HasDerivAt (path a y u) (speed a y u t) t := by
  have h := (hasDerivAt_id' t).div_const a
  apply ((h.cos.mul_const y).add (h.sin.mul_const u)).congr_deriv
  unfold speed
  ring

theorem second (a y u t : ℝ) : HasDerivAt (speed a y u) (-path a y u t / a^2) t := by
  have h := (hasDerivAt_id' t).div_const a
  apply ((((h.sin.neg).mul_const y).add (h.cos.mul_const u)).div_const a).congr_deriv
  unfold path
  ring

variable {I : Type*} [Fintype I]

theorem unit_path (Y U : I → ℝ) (hy : ∑ i, Y i^2 = 1) (hu : ∑ i, U i^2 = 1)
    (ho : ∑ i, Y i * U i = 0) (a t : ℝ) :
    ∑ i, (path a (Y i) (U i) t)^2 = 1 := by
  have e (i : I) : path a (Y i) (U i) t ^ 2 =
      cos (t/a)^2 * Y i^2 + sin (t/a)^2 * U i^2 +
      2*cos (t/a)*sin (t/a)*(Y i*U i) := by unfold path;ring
  simp_rw [e,Finset.sum_add_distrib,← Finset.mul_sum,hy,hu,ho]
  simp [add_comm]

theorem pullback (U V : I → ℝ) (Y : I → ℝ) (a : ℝ) :
    ∑ i, speed a (Y i) (U i) 0 * speed a (Y i) (V i) 0 = (∑ i, U i*V i)/a^2 := by
  simp only [speed,zero_div,sin_zero,neg_zero,zero_mul,cos_zero,one_mul,zero_add]
  rw [Finset.sum_div]
  exact Finset.sum_congr rfl fun _ _ => by ring

theorem harmonic {d : ℕ} (a y : ℝ) (u : Fin d → ℝ) :
    (∑ j, deriv (speed a y (u j)) 0) = -(d:ℝ)*y/a^2 := by
  simp [fun v => (second a y v 0).deriv,path]
  ring

theorem tangent_projection (Y : I → ℝ) (hy : ∑ i, Y i^2 = 1) (b : ℝ) (j : I) :
    b*Y j - (∑ i, Y i*(b*Y i))*Y j = 0 := by
  simp_rw [show ∀ i, Y i*(b*Y i) = b*Y i^2 from fun _ => by ring,← Finset.mul_sum,hy]
  ring

end SphereMatter

namespace Closed.World
variable (W : World)
def multiplier (t χ : ℝ) := 2*W.C/W.lapse t χ

/-- With h orthonormal, the angular and radial entries of the pullback
are 1/a², from SphereMatter.pullback. The first two equalities are the
constraint and the weighted harmonic-equation prefactor. -/
theorem internal_matter (t χ : ℝ) :
    3 - W.a^2 * (3/W.a^2) = 0 ∧ W.lapse t χ* W.multiplier t χ = 2*W.C ∧
    W.a^2*W.multiplier t χ * 0 - 3*W.C*(-1) = W.density ∧
    W.a^2*W.multiplier t χ * (1/W.a^2) - 3*W.C = W.pressure t χ := by
  have := W.size
  have := W.lapse_pos t χ
  unfold multiplier density pressure
  refine ⟨?_,?_,?_,?_⟩ <;> field_simp <;> ring

end Closed.World

namespace Cylinder
open Frame Frame.Axis

def jet (a c : ℝ) : Jet := ⟨0,0,c,0,0,0,1/a^2⟩

theorem field_equations (a c : ℝ) :
    let J := jet a c
    J.kt = 1/a^2 ∧ J.kr = 0 ∧
    J.ein time time = 1/a^2 ∧ J.ein ray ray = -(1/a^2) ∧
    J.ein azi azi = 0 ∧ J.ein pol pol = 0 ∧ J.ein time ray = 0 := by
  simp [jet,Jet.einstein,Jet.kt,Jet.kr]

theorem intensities {a : ℝ} (ha : 0 < a) (c : ℝ) :
    let J := jet a c
    let A := (J.kt+2*J.kr)/3
    A = 1/(3*a^2) ∧ √(((J.kt-A)^2+2*(J.kr-A)^2)/3) = √2/(3*a^2) := by
  obtain ⟨h1,h2,_⟩ := field_equations a c
  simp only [h1,h2,mul_zero,add_zero]
  constructor
  · ring
  · apply (sq_eq_sq₀ (Real.sqrt_nonneg _) (by positivity)).mp
    rw [Real.sq_sqrt (by positivity),div_pow,Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)]
    ring

theorem matter {a G : ℝ} (ha : 0 < a) (hg : 0 < G) :
    let C := 1/(8*π*G*a^2)
    let L := -a^2*C*(2/a^2)/2
    0 < C ∧ |-C| = C ∧ 8*π*G*C = 1/a^2 ∧ -L = C ∧ L = -C ∧
    a^2*C*(1/a^2)+L = 0 := by
  dsimp only
  have h : 0 < 1/(8*π*G*a^2) := by positivity
  rw [abs_neg,abs_of_pos h]
  refine ⟨h,rfl,?_,?_,?_,?_⟩ <;> field_simp
  ring

/-- Countable additivity already suffices for integer translations.
There is no assumption of a finite measure, a density or σ-finiteness. -/
theorem no_finite_nonzero {X : Type*} [MeasurableSpace X]
    (μ : Measure X) {z : X → ℝ} (hz : Measurable z) (shift : ℤ → X → X)
    (move : ∀ n x, z (shift n x) = z x + n) (preserve : ∀ n, MeasurePreserving (shift n) μ μ) :
    μ univ = 0 ∨ μ univ = ∞ := by
  let block := fun n : ℤ => z ⁻¹' Ico (n:ℝ) (n+1)
  have hm (n : ℤ) : MeasurableSet (block n) := hz measurableSet_Ico
  have mem (n : ℤ) (x : X) : x ∈ block n ↔ ⌊z x⌋ = n := Int.floor_eq_iff.symm
  have he : (⋃ n, block n) = univ := eq_univ_of_forall
    fun x => mem_iUnion.mpr ⟨⌊z x⌋,(mem _ _).mpr rfl⟩
  have hd : Pairwise (fun m n => Disjoint (block m) (block n)) := by
    intro m n hmn
    exact disjoint_left.mpr fun x hx hy =>
      hmn (((mem m x).mp hx).symm.trans ((mem n x).mp hy))
  have hs (n : ℤ) : μ (block n) = μ (block 0) := by
    have eqn : (shift n) ⁻¹' block n = block 0 := by
      ext x
      simp [block,move]
      intro _
      constructor <;> intro h <;> linarith
    exact eqn ▸ ((preserve n).measure_preimage (hm n).nullMeasurableSet).symm
  rw [← he,measure_iUnion hd hm]
  simp_rw [hs]
  by_cases h : μ (block 0) = 0
  · left; simp [h]
  · right; exact ENNReal.tsum_const_eq_top_of_ne_zero h

end Cylinder

end SymmetryOrder.Radial

end
