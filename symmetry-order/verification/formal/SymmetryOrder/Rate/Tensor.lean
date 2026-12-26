import SymmetryOrder.Rate.Chart

noncomputable section

open Real

namespace SymmetryOrder.Rate.Shape

variable {P : Type} [Motion P]

open Radial.Frame Radial.Frame.Axis

/-!
# Differentiating the actual connection

The four-index curvature is computed from the unapproximated scale
factors before contraction. The off-diagonal Einstein component is
not discarded.
-/

def change (ε : P) (t x θ : ℝ) := Warp.direction (jet ε t x θ) (-2*s ε t x) (s ε t x)

variable {ε : P} {t x θ : ℝ} (ha : 0 < scale ε t) (hw : 0 < W ε t x) (hx : 0 < sin x)
    (hs : sin θ ≠ 0)

include ha hw hx

theorem diff_a (i : Axis) :
    diff ε t x θ (fun r y z => (jet ε r y z).a) i = (change ε t x θ i).a := by
  have hp := (regular ha hw hx).1
  cases i <;> simp [diff,jet,change,Warp.direction,Evolving.direction,
    (acceleration ha hw).1.deriv,(gradients ha hw).1.deriv]
  field_simp

theorem diff_b (i : Axis) :
    diff ε t x θ (fun r y z => (jet ε r y z).b) i = (change ε t x θ i).b := by
  have hp := (regular ha hw hx).1
  cases i <;> simp [diff,jet,change,Warp.direction,Evolving.direction,
    (acceleration ha hw).2.deriv,(gradients ha hw).2.deriv,hp.ne']

theorem diff_h (i : Axis) :
    diff ε t x θ (fun r y z => (jet ε r y z).h) i = (change ε t x θ i).h := by
  have hp := (regular ha hw hx).1
  cases i <;> simp [diff,jet,change,Warp.direction,Evolving.direction,
    (mixed ha hw hx).1.deriv,(mixed ha hw hx).2.deriv,hp.ne']

include hs

theorem diff_c (i : Axis) :
    diff ε t x θ (fun r y z => (jet ε r y z).c) i = (change ε t x θ i).c := by
  obtain ⟨hX,hR⟩ := regular ha hw hx
  have e : HasDerivAt (R ε t) (Q ε t x*X ε t x) x := by
    apply (Rx ε t x).congr_deriv
    unfold Q X
    field_simp
  have h₁ := ((hasDerivAt_const t (cos θ/sin θ)).div (first ha hw).2 hR.ne').deriv
  have h₂ := ((hasDerivAt_const x (cos θ/sin θ)).div e hR.ne').deriv
  have h₃ := (((hasDerivAt_cos θ).div (hasDerivAt_sin θ) hs).div_const (R ε t x)).deriv
  cases i <;> simp only [diff,jet,change,Warp.direction,Evolving.direction]
  · erw [h₁]
    field_simp
    ring
  · erw [h₂]
    field_simp
    ring
  · erw [h₃]
    field_simp

theorem diff_connection (i j k l : Axis) :
    diff ε t x θ (fun r y z => (jet ε r y z).gamma j k l) i =
      (change ε t x θ i).gamma j k l := by
  cases j <;> cases k <;> cases l <;>
    simp only [Evolving.gamma,diff_zero,diff_neg,diff_a ha hw hx,diff_b ha hw hx,
      diff_h ha hw hx,diff_c ha hw hx hs]

def curvature (ε : P) (t x θ : ℝ) (i j k l : Axis) :=
  let Γ := (jet ε t x θ).gamma
  diff ε t x θ (fun r y z => (jet ε r y z).gamma j k l) i -
    diff ε t x θ (fun r y z => (jet ε r y z).gamma i k l) j +
    sum4 (fun b => Γ j k b * Γ i b l - Γ i k b * Γ j b l -
      bracket ε t x θ i j b * Γ b k l)
def ricci (ε : P) (t x θ : ℝ) (i j : Axis) := sum4 (fun k => curvature ε t x θ k i j k)
def ein (ε : P) (t x θ : ℝ) (i j : Axis) :=
  ricci ε t x θ i j - if i=j then
    sign i*sum4 (fun k => sign k*ricci ε t x θ k k)/2 else 0

theorem curvature_eq (i j k l : Axis) : curvature ε t x θ i j k l =
    Warp.curvature (jet ε t x θ) (-2*s ε t x) (s ε t x) i j k l := by
  simp only [curvature,diff_connection ha hw hx hs,commutators ha hw hx hs,
    change,Warp.curvature]

theorem components :
    let J := jet ε t x θ
    ein ε t x θ = Warp.field (Warp.ρ J) (j ε t x) (Warp.radial J) (Warp.lateral J) := by
  dsimp only
  rw [← momentum ha hw hx θ,← Warp.einstein _ (-2*s ε t x)]
  funext i k
  simp only [ein,ricci,curvature_eq ha hw hx hs,Warp.tensor,Warp.ricci,Warp.scalar]

theorem sectional {G : ℝ} :
    R ε t x^3/(2*G) * curvature ε t x θ pol azi azi pol = mass G ε t x := by
  have hR := (regular ha hw hx).2
  have e := (Rt ε t x).unique (first ha hw).2
  rw [curvature_eq ha hw hx hs,Warp.angular,mass,e]
  change R ε t x^3/(2*G) * (1/R ε t x^2-(Q ε t x/R ε t x)^2+β ε t x^2) = _
  by_cases hg : G = 0
  · simp [hg]
  field_simp
  ring

end SymmetryOrder.Rate.Shape
