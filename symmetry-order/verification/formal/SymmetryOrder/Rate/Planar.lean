import SymmetryOrder.Rate.Directions

noncomputable section

namespace SymmetryOrder.Rate.Directions

/-!
# Existence, invariances and the tangent component of ambient curvature
-/

def answer (G R : ℝ) : Rule := fun k P Q => R/(2*G)*(k+pair P Q)

theorem tests (G R : ℝ) : Tests G R (answer G R) := by
  constructor
  · intro k Y X Z t _ _
    simp [answer,pair]
    ring
  · intro k X Y
    unfold answer pair
    ring
  · intro k X Y
    simp only [answer,pair,Prod.smul_fst,Prod.smul_snd,smul_eq_mul]
    ring
  · intro k X Y
    simp [answer,pair]
    ring
  · intro Z
    simp only [answer,pair,det,Prod.fst_neg,Prod.snd_neg]
    ring
  · have e : round (answer G R) = model G R := by
      funext p q
      simp [model,round,answer,unit,pair]
    rw [e]
    exact (standard G R).weakOrbit

def rotate (c s : ℝ) (U : Form) : Form :=
  (U.1,c*U.2.1 - s*U.2.2,s*U.2.1 + c*U.2.2)

def reflect (U : Form) : Form := (U.1,U.2.1,-U.2.2)

variable {F : Rule} {G R : ℝ} (h : Tests G R F)

include h in
theorem invariant (k : ℝ) (X Y : Form) (v c s : ℝ) (hv : v ≠ 0) (he : c^2+s^2=1) :
    F k (v • X) (v⁻¹ • Y) = F k X Y ∧
    F k (rotate c s X) (rotate c s Y) = F k X Y ∧
    F k (reflect X) (reflect Y) = F k X Y := by
  simp only [h.unique]
  constructor
  · have e : pair (v • X) (v⁻¹ • Y) = pair X Y := by
      simp [pair]
      field_simp
    rw [e]
  have e : pair (rotate c s X) (rotate c s Y) = pair X Y := by
    unfold rotate pair
    dsimp only
    linear_combination -(X.2.1*Y.2.1+X.2.2*Y.2.2)*he
  rw [e]
  simp [reflect,pair]

include h in
/-- A non-umbilic static vertex with curvatures 2 and 0. -/
theorem cylinder (hg : 0 < G) (hr : 0 < R) :
    F 0 (unit+saddle) (-(unit+saddle)) = 0 ∧ F 0 unit (-unit) < 0 := by
  rw [h.unique,h.unique]
  norm_num [pair,unit,saddle]
  positivity

def form (a b c : ℝ) : Form := ((a+b)/2,(a-b)/2,c)

theorem determinant (R a b c : ℝ) :
    det (R • form a b c) = R^2*(a*b-c^2) := by
  simp [det,form]
  ring

/-- In a tangent orthonormal frame L is the intrinsic curvature
entry, including its bracket term. The extra normal contributions
to the two iterated derivatives use the timelike and spacelike
signs respectively. -/
def ambient (L t₁ t₂ t₃ r₁ r₂ r₃ : ℝ) :=
  (L + (t₂*t₁+(-r₂)*r₁)) - (t₃*t₃+(-r₃)*r₃)

include h in
theorem gauss (L t₁ t₂ t₃ r₁ r₂ r₃ : ℝ) :
    let A := R • form t₁ t₂ t₃
    let B := R • form r₁ r₂ r₃
    F (R^2*L) (A+B) (A-B) = R^3/(2*G)*ambient L t₁ t₂ t₃ r₁ r₂ r₃ := by
  dsimp only
  rw [h.resolve,determinant,determinant]
  unfold ambient
  ring

end SymmetryOrder.Rate.Directions
