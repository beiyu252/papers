import SymmetryOrder.Rate.Cut
import SymmetryOrder.Rate.Inversion

noncomputable section

open MeasureTheory

namespace SymmetryOrder.Rate

/-!
# From the conserved reference contrast to a moving surface

The decoder uses the early sum but only the two *symmetric* readings
on the late cut. It has no mass argument and sees no later total.
-/

variable {A B D X : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup D]
    [Module ℝ A] [Module ℝ B] [Module ℝ D] [MeasurableSpace X]
    {P : Experiment A} {Q : Experiment B} {U : Experiment D}
    {z G R : ℝ} {F : ℝ → ℝ → ℝ}

def decoder (G R i s c : ℝ) := R/(2*G)*(1+i*(1/s-1/c))

def recover (G R : ℝ) (Q : Experiment B) (z : ℝ) (U : Experiment D) (u q : ℝ) :=
  decoder G R (reference Q z) (U.even u) (U.even q)

theorem recover_eq (L : Link P Q U) (hp : 0 < reference Q z) (u q : ℝ) :
    recover G R Q z U u q = R/(2*G)*(1+u^2-q^2) := by
  rw [recover,decoder,L.between hp]
  ring

theorem calibrate (L : Link P Q U) (hp : 0 < reference Q z)
    (h : Standard G R F) (u q : ℝ) :
    recover G R Q z U u q = F (u+q) (u-q) := by
  rw [recover_eq L hp,h.unique]
  ring

namespace Cut

variable (C : Cut X)

def measure (G : ℝ) (Q : Experiment B) (z : ℝ) (U : Experiment D) :=
  C.average fun x => recover G C.R Q z U (C.u x) (C.q x)

theorem both (L : Link P Q U) (hp : 0 < reference Q z)
    (h : Standard G C.R F) :
    C.measure G Q z U = C.physical F ∧
    C.measure G Q z U = Radial.Surface.hawking G C.area C.moment := by
  have e : C.measure G Q z U = C.physical F :=
    congrArg C.average (funext fun x => calibrate L hp h (C.u x) (C.q x))
  exact ⟨e,e.trans (C.identify h)⟩

theorem surface (G : ℝ) (L : Link P Q U) (hp : 0 < reference Q z) :
    C.measure G Q z U = Radial.Surface.hawking G C.area C.moment :=
  (C.both L hp (standard G C.R)).2

theorem growth (W : Cut X) (G : ℝ) {U' : Experiment D}
    (h : Link P Q U) (k : Link P Q U') (hp : 0 < reference Q z) :
    C.measure G Q z U - C.R/W.R * W.measure G Q z U' =
      C.R/(32*Real.pi*G)*(C.moment-W.moment) := by
  rw [C.surface G h hp,W.surface G k hp]
  change C.R/(2*G)*(1+C.moment/(16*Real.pi)) -
    C.R/W.R*(W.R/(2*G)*(1+W.moment/(16*Real.pi))) = _
  have hr := W.radius_pos
  by_cases hg : G = 0
  · simp [hg]
  field_simp
  ring

theorem stationary (W : Cut X) (G : ℝ) {U' : Experiment D}
    (h : Link P Q U) (k : Link P Q U') (hp : 0 < reference Q z)
    (ha : C.area = W.area) (hc : C.moment = W.moment) :
    C.measure G Q z U = W.measure G Q z U' := by
  rw [C.surface G h hp,W.surface G k hp,ha,hc]

end Cut

end SymmetryOrder.Rate
