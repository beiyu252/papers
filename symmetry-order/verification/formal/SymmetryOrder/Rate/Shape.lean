import SymmetryOrder.Gravity.ProperRound

noncomputable section

open Real

namespace SymmetryOrder.Rate.Shape

/-!
# A volume-preserving redistribution of the directional rates

The parameter ε is positive and small for the physical application.
There is no expansion in powers of ε in any identity.
-/

def scale (ε t : ℝ) := 1+ε*sin (2*t)
def drift (ε t : ℝ) := ε*(2*cos (2*t))
def second (ε t : ℝ) := ε*(-4*sin (2*t))
def f (ε t : ℝ) := ε*sin t
def fp (ε t : ℝ) := ε*cos t
def fpp (ε t : ℝ) := -ε*sin t
def W (ε t x : ℝ) := 1+f ε t*sin x^2
def X (ε t x : ℝ) := scale ε t/(W ε t x)^2
def R (ε t x : ℝ) := scale ε t*W ε t x*sin x
def U (ε t x : ℝ) := (drift ε t*W ε t x+scale ε t*(fp ε t*sin x^2))*sin x
def Q (ε t x : ℝ) := W ε t x^2*(1+3*(f ε t*sin x^2))*cos x
def mass (G ε t x : ℝ) := R ε t x/(2*G)*(1+U ε t x^2-Q ε t x^2)
def speed (ε t : ℝ) := deriv (scale ε) t

theorem derivatives (ε t : ℝ) :
    HasDerivAt (scale ε) (drift ε t) t ∧ HasDerivAt (drift ε) (second ε t) t ∧
    HasDerivAt (f ε) (fp ε t) t ∧ HasDerivAt (fp ε) (fpp ε t) t := by
  have h := (hasDerivAt_id' t).const_mul (2:ℝ)
  unfold scale drift second f fp fpp
  refine ⟨?_,?_,(hasDerivAt_sin t).const_mul ε,?_⟩
  · apply ((h.sin.const_mul ε).const_add 1).congr_deriv
    ring
  · apply ((h.cos.const_mul 2).const_mul ε).congr_deriv
    ring
  · apply ((hasDerivAt_cos t).const_mul ε).congr_deriv
    ring

theorem Wt (ε t x : ℝ) :
    HasDerivAt (fun u => W ε u x) (fp ε t*sin x^2) t :=
  ((derivatives ε t).2.2.1.mul_const _).const_add _

theorem Wx (ε t x : ℝ) :
    HasDerivAt (W ε t) (f ε t*(2*sin x*cos x)) x := by
  apply ((((hasDerivAt_sin x).pow 2).const_mul (f ε t)).const_add 1).congr_deriv
  norm_num

theorem Rt (ε t x : ℝ) :
    HasDerivAt (fun u => R ε u x) (U ε t x) t :=
  (((derivatives ε t).1.mul (Wt ε t x)).mul_const _)

theorem Rx (ε t x : ℝ) :
    HasDerivAt (R ε t) (scale ε t*(1+3*(f ε t*sin x^2))*cos x) x := by
  apply (((Wx ε t x).const_mul (scale ε t)).mul (hasDerivAt_sin x)).congr_deriv
  simp only [W]
  ring

theorem grad {ε t x : ℝ} (ha : 0 < scale ε t) (hw : 0 < W ε t x) :
    deriv (R ε t) x / X ε t x = Q ε t x := by
  rw [(Rx ε t x).deriv,X,Q]
  field_simp

theorem determinant {ε t x : ℝ} (hw : 0 < W ε t x) :
    X ε t x * R ε t x^2 = scale ε t^3 * sin x^2 := by
  unfold X R
  field_simp

theorem events (ε : ℝ) :
    scale ε 0 = 1 ∧ scale ε π = 1 ∧ speed ε 0 = 2*ε ∧ speed ε π = 2*ε ∧
    X ε 0 = X ε π ∧ R ε 0 = R ε π ∧ Q ε 0 = Q ε π ∧
    U ε 0 (π/2) = 3*ε ∧ U ε π (π/2) = ε := by
  have wx (t : ℝ) (h : sin t = 0) (x : ℝ) : W ε t x = 1 := by simp [W,f,h]
  have he (t : ℝ) : speed ε t = drift ε t := (derivatives ε t).1.deriv
  simp [scale,he,drift,funext_iff,X,R,Q,wx 0 sin_zero,wx π sin_pi,f,U,fp]
  repeat' apply And.intro
  all_goals first | trivial | ring

theorem indistinguishable {Z Y : Type*} {tag : ℝ → Z} (h : ∀ t u, tag t = tag u)
    (ε : ℝ) (read : Z → (ℝ → ℝ) → (ℝ → ℝ) → ℝ → ℝ → Y) :
    let view := fun t => read (tag t) (X ε t) (R ε t) (scale ε t) (speed ε t)
    view 0 = view π := by
  obtain ⟨a,b,c,d,e,g,_⟩ := events ε
  dsimp only
  rw [h 0 π,a,b,c,d,e,g]

end SymmetryOrder.Rate.Shape
