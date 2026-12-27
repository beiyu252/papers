import SymmetryOrder.Directional.Ricci

noncomputable section

open Real Set
open scoped Interval

namespace SymmetryOrder.Directional.Berger.Matter

open Index

/-!
# Source-free electromagnetism on the biaxial geometry

Fields are normalized so that the stress tensor includes 8πG.
The left-invariant electromagnetic form has components E dt∧θ³
and B θ¹∧θ² in a proper orthonormal frame.
-/

def em (E B : ℝ) : Index → Index → ℝ
  | T, Z => E
  | Z, T => -E
  | X, Y => B
  | Y, X => -B
  | _, _ => 0

def change (e b : ℝ) : Index → Index → Index → ℝ
  | T, i, j => em e b i j
  | _, _, _ => 0

def term (U V y h E B e b : ℝ) (i j k : Index) :=
  change e b i j k - sum (fun l => bracket U V y h i j l * em E B l k)

def d (U V y h E B e b : ℝ) (i j k : Index) :=
  let f := term U V y h E B e b
  f i j k + f j k i + f k i j

def area (s : ℝ) : Index → Index → Index → ℝ
  | T, X, Y | X, Y, T | Y, T, X => s
  | X, T, Y | T, Y, X | Y, X, T => -s
  | _, _, _ => 0

def de (U y E B : ℝ) := 2*y*B-2*U*E
def db (U y E B : ℝ) := -2*y*E-2*U*B
def rho (E B : ℝ) := (E^2+B^2)/2

variable (U V y h E B e b : ℝ)

set_option maxHeartbeats 2000000 in
theorem exterior : d U V y h E B e b = area (b+2*U*B+2*y*E) := by
  funext i j k
  cases i <;> cases j <;> cases k <;> simp [d,term,change,bracket,sum,em,area] <;> ring

theorem area_zero (s : ℝ) : area s = 0 ↔ s = 0 := by
  refine ⟨fun f => congrFun (congrFun (congrFun f T) X) Y,?_⟩
  rintro rfl
  funext i j k
  cases i <;> cases j <;> cases k <;> simp [area]

theorem source_free :
    d U V y h E B e b = 0 ∧ d U V y h B (-E) b (-e) = 0 ↔
      e = de U y E B ∧ b = db U y E B := by
  rw [exterior,exterior,area_zero,area_zero,de,db]
  constructor <;> rintro ⟨a,c⟩ <;> constructor <;> linarith

def product (E B : ℝ) (i j : Index) := sum fun k => em E B i k * em E B j k * signature k
def trace (E B : ℝ) := sum fun i => signature i * product E B i i
def stress (E B : ℝ) (i j : Index) :=
  product E B i j - (if i = j then signature i else 0)*trace E B/4

theorem contraction : trace E B = 2*(B^2-E^2) := by
  simp [trace,product,sum,signature,em]
  ring

theorem components : stress E B = diagonal (rho E B) (rho E B) (-rho E B) := by
  funext i j
  cases i <;> cases j <;> simp [stress,contraction,product,em,sum,signature,diagonal,rho] <;> ring

theorem work : E * de U y E B + B * db U y E B = -4*U*rho E B := by
  unfold de db rho
  ring

end SymmetryOrder.Directional.Berger.Matter
