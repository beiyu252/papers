import SymmetryOrder.Rate.Caps
import SymmetryOrder.Rate.GeometryBounds

noncomputable section

open Real Set
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape

/-!
# A scalar expansion can still miss shear

Identical intrinsic data, pointwise volume history repeated after π,
equal positive expansion of the volume scale, different total energies.
The next module verifies the Einstein source, including the flux.
-/

def energy (G ε t : ℝ) := total (mass G ε t) (Icc 0 π)
def finiteValue (G ε t : ℝ) := (energy G ε t).toReal

variable {G ε : ℝ} (hg : 0 < G) (h : small ε)

include h in
theorem all_volumes (t x : ℝ) :
    scale ε (t+π) = scale ε t ∧ X ε (t+π) x * R ε (t+π) x^2 = X ε t x * R ε t x^2 := by
  have e : scale ε (t+π) = scale ε t := by
    change 1+ε*sin (2*(t+π)) = 1+ε*sin (2*t)
    rw [mul_add,Real.sin_add_two_pi]
  rw [volume h,volume h,e]
  exact ⟨rfl,rfl⟩

include hg h

theorem readings :
    energy G ε 0 = ENNReal.ofReal ((1+9*ε^2)/G) ∧
    energy G ε π = ENNReal.ofReal ((1+ε^2)/G) ∧
    mass G ε 0 (π/2) - mass G ε π (π/2) = 4*ε^2/G := by
  obtain ⟨p,q⟩ := profiles G ε
  have hb : ε ≤ 1/100 := by linarith [h.2]
  unfold energy
  rw [p,q,shape_budget hg h.1 hb (by norm_num),shape_budget hg h.1 hb (by norm_num)]
  refine ⟨congrArg ENNReal.ofReal ?_,congrArg ENNReal.ofReal ?_,?_⟩
  all_goals simp only [Real.sin_pi_div_two,cap]
  all_goals field_simp
  all_goals ring

theorem gap : finiteValue G ε 0 - finiteValue G ε π = 8*ε^2/G := by
  unfold finiteValue
  rw [(readings hg h).1,(readings hg h).2.1,ENNReal.toReal_ofReal (by positivity),
    ENNReal.toReal_ofReal (by positivity)]
  ring

theorem no_rule {Z : Type*} {tag : ℝ → Z} (hc : ∀ t u, tag t = tag u) :
    ¬ ∃ F : Z → (ℝ → ℝ) → (ℝ → ℝ) → ℝ → ℝ → ℝ, ∀ t,
      finiteValue G ε t = F (tag t) (X ε t) (R ε t) (scale ε t) (speed ε t) := by
  rintro ⟨F,hF⟩
  have he := gap hg h
  have hv := indistinguishable hc ε F
  dsimp only at hv
  rw [hF,hF,hv,sub_self] at he
  have e := h.1
  exact (by positivity : 0 < 8*ε^2/G).ne he

theorem error_bound {Z : Type*} {tag : ℝ → Z} (hc : ∀ t u, tag t = tag u)
    (F : Z → (ℝ → ℝ) → (ℝ → ℝ) → ℝ → ℝ → ℝ) :
    let b := fun t => F (tag t) (X ε t) (R ε t) (scale ε t) (speed ε t)
    4*ε^2/G ≤ max |finiteValue G ε 0-b 0| |finiteValue G ε π-b π| := by
  dsimp only
  have hv := indistinguishable hc ε F
  dsimp only at hv
  rw [hv,max_comm]
  have l := (Radial.ScalarCycle.pair_bound (finiteValue G ε π) (finiteValue G ε 0)
    (F (tag π) (X ε π) (R ε π) (scale ε π) (speed ε π))).1
  rw [gap hg h,show 8*ε^2/G/2=4*ε^2/G by ring] at l
  exact l

omit hg h in
theorem repair {A B D : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup D]
    [Module ℝ A] [Module ℝ B] [Module ℝ D]
    {P : Experiment A} {Q₀ : Experiment B} {V : Experiment D} {z : ℝ}
    (L : Link P Q₀ V) (hp : 0 < reference Q₀ z) (G ε t : ℝ) :
    (fun x => recover G (R ε t x) Q₀ z V (U ε t x) (Q ε t x)) = mass G ε t ∧
    total (fun x => recover G (R ε t x) Q₀ z V (U ε t x) (Q ε t x)) (Icc 0 π) =
      energy G ε t := by
  have e : (fun x => recover G (R ε t x) Q₀ z V (U ε t x) (Q ε t x)) = mass G ε t :=
    funext fun _ => recover_eq L hp _ _
  exact ⟨e,congrArg (fun m => total m (Icc 0 π)) e⟩

end SymmetryOrder.Rate.Shape
