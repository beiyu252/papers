import SymmetryOrder.Directional.ScalarJet

noncomputable section

open Real Set Filter Topology

namespace SymmetryOrder.Directional.Berger.Trace

open Hopf

/-!
# Even contributions and the first odd coefficient on a round slice

T denotes mean rate, b the squared shear parameter and x the
inverse squared radius. No sign enters the bias polynomial.
-/

def first (T b : ℝ) := -(T*(2*T^2+44/5*b))
def t1 (T b : ℝ) := -T^2-2*b
def b1 (T b : ℝ) := -6*T*b
def t2 (T b : ℝ) := -2*T*t1 T b-2*b1 T b
def b2 (T b x : ℝ) := -16*b*x-6*(t1 T b*b+T*b1 T b)
def t3 (T b x : ℝ) := -2*(t1 T b^2+T*t2 T b)-2*b2 T b x
def even3 (T b x : ℝ) := 208*T*b*x-6*(t2 T b*b+2*t1 T b*b1 T b+T*b2 T b x)
def second (T b x : ℝ) := 2*(t1 T b^2+T*t2 T b)+4/5*b2 T b x
def bias (T b x : ℝ) := 6*t1 T b*t2 T b+2*T*t3 T b x+4/5*even3 T b x

variable {v : Orbit} {s : ℝ}

theorem at_round (e : Y₂ v s = X v s) :
    m v s = 0 ∧ m₁ v s = -6*w v s*X v s ∧
    m₂ v s = 78*h v s*w v s*X v s + 60*w v s*z v s*X v s := by
  simp only [m₂,m₁,w₁,B₁,m,A,B,e,sub_self,mul_zero,zero_mul]
  refine ⟨trivial,?_,?_⟩ <;> ring

theorem coefficients (e : Y₂ v s = X v s) :
    Q₁ v s = first (h v s) (w v s) ∧
    Q₂ v s = second (h v s) (w v s) (X v s) ∧
    Q₃ v s = bias (h v s) (w v s) (X v s) + 128*X v s*w v s*z v s := by
  obtain ⟨m0,m1,m2⟩ := at_round e
  have a : h₁ v s = t1 (h v s) (w v s) := rfl
  have b : w₁ v s = b1 (h v s) (w v s) := by rw [w₁,m0,b1]; ring
  have c : h₂ v s = t2 (h v s) (w v s) := by rw [h₂,a,b];rfl
  have d : w₂ v s = b2 (h v s) (w v s) (X v s) := by rw [w₂,m1,a,b,b2];ring
  have f : h₃ v s = t3 (h v s) (w v s) (X v s) := by rw [h₃,a,c,d];rfl
  refine ⟨?_,?_,?_⟩
  · rw [Q₁,a,b,first,t1,b1]
    ring
  · rw [Q₂,a,c,d]
    rfl
  rw [Q₃,w₃,m2,a,b,c,d,f,bias,even3]
  ring

end SymmetryOrder.Directional.Berger.Trace
