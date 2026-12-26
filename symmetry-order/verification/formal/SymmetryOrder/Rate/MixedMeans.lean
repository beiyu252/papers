import SymmetryOrder.Rate.PolarMoment

noncomputable section

open Real Set MeasureTheory Filter Topology
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# Uniform control of mixed moments for a square-root perturbation

The recursion couples adjacent orders in both indices. Taking one
supremum avoids a power-series expansion or a limiting interchange.
-/

variable {X : Type*} [MeasurableSpace X] {μ : Measure X} [IsProbabilityMeasure μ]

structure Mixed (μ : Measure X) where
  f : X → ℝ
  z : X → ℝ
  u : X → ℝ
  hf : UnitTest f
  hz : UnitTest z
  hu : UnitTest u

namespace Mixed

variable (m : Mixed μ)

def test (i j : ℕ) (x : X) := m.f x * (m.z x)^i * (m.u x)^j
def entry (i j : ℕ) := ∫ x, m.test i j x ∂μ

omit [IsProbabilityMeasure μ] in
theorem unit (i j : ℕ) : UnitTest (m.test i j) :=
  (m.hf.mul (m.hz.pow i)).mul (m.hu.pow j)

theorem shift (a b c d : ℝ)
    (rule : ∀ x, m.u x = a*m.z x + b*m.z x^2 + c*m.z x^3 + d*m.z x^4 -
      (1/8)*m.u x^2) (i j : ℕ) :
    m.entry i (j+1) = a*m.entry (i+1) j + b*m.entry (i+2) j +
      c*m.entry (i+3) j + d*m.entry (i+4) j + (-(1/8))*m.entry i (j+2) := by
  have ia := ((m.unit (i+1) j).int μ).const_mul a
  have ib := ((m.unit (i+2) j).int μ).const_mul b
  have ic := ((m.unit (i+3) j).int μ).const_mul c
  have id := ((m.unit (i+4) j).int μ).const_mul d
  have ie := ((m.unit i (j+2)).int μ).const_mul (-(1/8):ℝ)
  unfold entry
  rw [← integral_const_mul,← integral_const_mul,← integral_const_mul,
    ← integral_const_mul,← integral_const_mul,
    ← integral_add' ia ib,← integral_add' (ia.add ib) ic,← integral_add' ((ia.add ib).add ic) id,
    ← integral_add' (((ia.add ib).add ic).add id) ie]
  apply integral_congr_ae
  refine ae_of_all _ fun x => ?_
  simp only [Pi.add_apply,test,pow_add,pow_one]
  linear_combination (m.f x*m.z x^i*m.u x^j) * rule x

theorem control {a b c d r : ℝ} (hr : 0 ≤ r)
    (rule : ∀ x, m.u x = a*m.z x + b*m.z x^2 + c*m.z x^3 + d*m.z x^4 -
      (1/8)*m.u x^2)
    (size : |a|+|b|+|c|+|d| ≤ 1/4)
    (row : ∀ i, |m.entry i 0| ≤ r) :
    ∀ i j, |m.entry i j| ≤ r := by
  let V := Set.range (fun i : ℕ × ℕ => |m.entry i.1 i.2|)
  let M := sSup V
  have bdd : BddAbove V := by
    refine ⟨1,?_⟩
    rintro _ ⟨i,rfl⟩
    exact (m.unit i.1 i.2).mean μ
  have le (i j : ℕ) : |m.entry i j| ≤ M := le_csSup bdd ⟨(i,j),rfl⟩
  have pos := (abs_nonneg _).trans (le 0 0)
  have piece (k : ℝ) (i j : ℕ) : |k*m.entry i j| ≤ |k| * M := by
    rw [abs_mul]
    exact mul_le_mul_of_nonneg_left (le i j) (abs_nonneg _)
  have h : M ≤ max r (M/2) := by
    have ne : V.Nonempty := ⟨_,⟨(0,0),rfl⟩⟩
    apply csSup_le ne
    rintro _ ⟨⟨i,j⟩,rfl⟩
    change |m.entry i j| ≤ _
    cases j with
    | zero => exact (row i).trans (le_max_left _ _)
    | succ j =>
      rw [m.shift a b c d rule]
      apply le_trans _ (le_max_right _ _)
      have step (x y A B : ℝ) (hx : |x| ≤ A) (hy : |y| ≤ B) :
          |x+y| ≤ A+B := (abs_add_le _ _).trans (add_le_add hx hy)
      refine (step _ _ _ _ (step _ _ _ _ (step _ _ _ _ (step _ _ _ _
        (piece a _ _) (piece b _ _)) (piece c _ _)) (piece d _ _)) (piece _ _ _)).trans ?_
      rw [abs_neg,abs_of_nonneg (by norm_num : (0:ℝ) ≤ 1/8)]
      linarith [mul_le_mul_of_nonneg_right size pos]
  have top : M ≤ r := by rcases le_max_iff.mp h with hx | hx <;> linarith
  exact fun i j => (le i j).trans top

end Mixed

end SymmetryOrder.Rate.Shape.Sharp
