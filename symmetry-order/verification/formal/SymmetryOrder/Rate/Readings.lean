import SymmetryOrder.Rate.Balanced

noncomputable section

namespace SymmetryOrder.Rate

/-!
# Signed rates and the circle test

One fixed subspace is insensitive to the sign. A second, turned by
45 degrees, recovers it. The reference contrast may be obtained from
an entirely different Cauchy slice.
-/

def signed (i s d : ℝ) := (2*d - i)/(2*s)
def squared (i s : ℝ) := i/s-1
def disk (i s d : ℝ) : Prop := (2*s-i)^2 + (2*d-i)^2 = i^2

namespace Experiment

variable {A : Type*} [AddCommGroup A] [Module ℝ A] (P : Experiment A)

def even (x : ℝ) := P.S 1 x
def odd (x : ℝ) := P.O 1 x
def turned (x : ℝ) := P.S (1+x) (x-1)

theorem readings (x : ℝ) :
    P.even x = P.I/(1+x^2) ∧ P.odd x = x^2*P.I/(1+x^2) ∧
    P.turned x = (1+x)^2*P.I/(2*(1+x^2)) := by
  have h : 0 < 1^2+x^2 := by positivity
  have k : 0 < (1+x)^2+(x-1)^2 := by nlinarith [sq_nonneg x]
  rw [even,odd,turned,P.symmetric h,(P.residual h).1,P.symmetric k,one_pow,
    show (1+x)^2+(x-1)^2 = 2*(1+x^2) by ring]
  constructor
  · ring
  constructor <;> ring

theorem tilt (x : ℝ) : 2*P.turned x-P.I = 2*x*P.even x := by
  obtain ⟨e,_,d⟩ := P.readings x
  rw [e,d]
  field_simp
  ring

theorem passive (x : ℝ) :
    P.even (-x) = P.even x ∧ P.odd (-x) = P.odd x ∧
    P.turned x + P.turned (-x) = P.I := by
  have he : P.even (-x) = P.even x := by
    rw [(P.readings _).1,(P.readings _).1,neg_sq]
  refine ⟨he,?_,?_⟩
  · rw [(P.readings _).2.1,(P.readings _).2.1,neg_sq]
  · have h := P.tilt (-x)
    rw [he] at h
    linarith [P.tilt x]

theorem circle (x : ℝ) : disk P.I (P.even x) (P.turned x) := by
  rw [disk,P.tilt,(P.readings x).1]
  field_simp
  ring

theorem above (hi : 0 < P.I) (x : ℝ) : 0 < P.even x := by
  rw [(P.readings x).1]
  positivity

theorem inverse (hi : 0 < P.I) (x : ℝ) :
    signed P.I (P.even x) (P.turned x) = x ∧ squared P.I (P.even x) = x^2 ∧
    P.odd x / P.even x = x^2 := by
  have hp := P.above hi x
  rw [signed,P.tilt,squared]
  refine ⟨by field_simp,?_,?_⟩
  · rw [(P.readings x).1]
    field_simp
    ring
  · rw [(P.readings x).1,(P.readings x).2.1]
    field_simp

theorem characterize (hi : 0 < P.I) (s d : ℝ) :
    (∃! x, s = P.even x ∧ d = P.turned x) ↔ 0 < s ∧ disk P.I s d := by
  constructor
  · rintro ⟨x,⟨rfl,rfl⟩,_⟩
    exact ⟨P.above hi x,P.circle x⟩
  · rintro ⟨hs,h⟩
    let x := signed P.I s d
    have h₁ : 2*d-P.I = 2*x*s := by dsimp [x,signed]; field_simp
    have h₂ : s = P.even x := by
      rw [(P.readings x).1,eq_div_iff (by positivity : 1+x^2 ≠ 0)]
      apply mul_left_cancel₀ (show 4*s ≠ 0 by positivity)
      unfold disk at h
      rw [h₁] at h
      linarith
    refine ⟨x,⟨h₂,?_⟩,?_⟩
    · rw [h₂] at h₁
      linarith [P.tilt x]
    · rintro y ⟨rfl,rfl⟩
      exact (P.inverse hi y).1.symm

theorem dark (hi : P.I = 0) (x : ℝ) :
    P.even x = 0 ∧ P.odd x = 0 ∧ P.turned x = 0 := by
  obtain ⟨e,o,d⟩ := P.readings x
  simp [e,o,d,hi]

theorem panel (x : ℝ) : P.even x + P.odd x = P.I := P.sum 1 x

theorem zoom (hi : 0 < P.I) (x : ℝ) :
    P.I/2 ≤ P.even x ↔ |x| ≤ 1 := by
  rw [(P.readings x).1,div_le_div_iff₀ (by norm_num) (by positivity)]
  rw [← sq_le_sq₀ (abs_nonneg _) (by norm_num : (0:ℝ) ≤ 1),sq_abs]
  constructor
  · intro h
    apply le_of_mul_le_mul_left _ hi
    linarith
  · intro h
    nlinarith

end Experiment

end SymmetryOrder.Rate
