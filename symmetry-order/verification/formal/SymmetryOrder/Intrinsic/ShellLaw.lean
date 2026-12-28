import SymmetryOrder.Intrinsic.BallRead
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

noncomputable section

open Set Real MeasureTheory

namespace SymmetryOrder.Intrinsic.Spherical

open Prediction Rate
open Directional.Berger.Index

/-!
# A volume experiment and an angular experiment agree

The radial variable is proper distance at a fixed time. No angular
or radial energy reading is an input. The radius, angular rate
and radial log derivative are geometric measurements. The central
normal frame may be singular.
-/

structure Curve where
  R : ℝ → ℝ
  u : ℝ → ℝ
  b : ℝ → ℝ
  jet : ℝ → Jet

namespace Curve
variable (P : Curve)

def fit (s : ℝ) :=
  0 < P.R s ∧ (P.jet s).l = 1/P.R s^2 ∧
    P.u s = (P.jet s).u ∧ P.b s = (P.jet s).b

def radial (s : ℝ) :=
  P.fit s ∧ HasDerivAt P.R ((P.jet s).b*P.R s) s ∧
    HasDerivAt P.u (P.jet s).Xu s ∧ HasDerivAt P.b (P.jet s).Xb s

def temporal (s : ℝ) :=
  P.fit s ∧ HasDerivAt P.R ((P.jet s).u*P.R s) s ∧
    HasDerivAt P.u (P.jet s).Tu s ∧ HasDerivAt P.b (P.jet s).Tb s

def mass (G : ℝ) := Jet.read G P.R P.u P.b

variable {V : Type*} [AddCommGroup V] [Module ℝ V] (A : ℝ → Experiment V)
    {i G : ℝ} (hi : 0 < i) (law : ∀ s H c, gain (A s) H c = i)

def volumeReading (G i s : ℝ) := P.R s^3*(P.jet s).b*signed (A s) i (P.jet s)/(2*G)
def angularReading (f : ℝ → ℝ → ℝ) (i s : ℝ) :=
  f (P.R s) (message (A s) i (P.jet s))

include hi law

theorem derivative (G : ℝ) {s : ℝ} (h : P.radial s) (z : (P.jet s).momentum = 0) :
    HasDerivAt (P.mass G) (P.volumeReading A G i s) s := by
  obtain ⟨⟨p,l,a,b⟩,r,x,y⟩ := h
  have d := (P.jet s).radial_deriv p l a b r x y G
  rw [← Jet.radial_eq,shell_signal (A s) hi (law s) _ z,← mul_assoc] at d
  exact d

theorem agreement (hg : 0 < G) {L : ℝ} (pl : 0 < L)
    (h : ∀ s ∈ Ioo (0:ℝ) L, P.radial s)
    (z : ∀ s ∈ Ioo (0:ℝ) L, (P.jet s).momentum = 0)
    (c : P.R 0 = 0) (m : ContinuousOn (P.mass G) (Icc 0 L))
    (b : IntervalIntegrable (P.volumeReading A G i) MeasureTheory.volume 0 L)
    (endpt : P.fit L) (f : ℝ → ℝ → ℝ) (test : Tests G (P.R L) (f (P.R L))) :
    (∫ r in (0:ℝ)..L, P.volumeReading A G i r) = P.angularReading A f i L := by
  have e := intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le pl.le m
    (fun s hs => P.derivative A hi law G (h s hs) (z s hs)) b
  have g : P.mass G 0 = 0 := by simp [mass,Jet.read,Jet.mass,c]
  obtain ⟨p,l,a,w⟩ := endpt
  rw [e,g,sub_zero,angularReading,sphere _ hi (law L) hg p _ l test,mass,Jet.read,a,w]

theorem moving (hg : 0 < G) {J : Set ℝ} (o : IsOpen J)
    (h : ∀ s ∈ J, P.temporal s) (f : ℝ → ℝ → ℝ)
    (test : ∀ s ∈ J, Tests G (P.R s) (f (P.R s))) {s : ℝ} (hs : s ∈ J) :
    HasDerivAt (P.angularReading A f i)
      (P.R s^3*((P.jet s).b*(P.jet s).einstein T X-
        (P.jet s).u*(P.jet s).einstein X X)/(2*G)) s := by
  obtain ⟨⟨p,l,a,b⟩,r,x,y⟩ := h s hs
  apply ((P.jet s).temporal_deriv p l a b r x y G).congr_of_eventuallyEq
  filter_upwards [o.mem_nhds hs] with t ht
  obtain ⟨q,v,d,e⟩ := (h t ht).1
  rw [angularReading,sphere _ hi (law t) hg q _ v (test t ht),Jet.read,d,e]

theorem constant (hg : 0 < G) {J : Set ℝ} (o : IsOpen J) (g : IsPreconnected J)
    (h : ∀ s ∈ J, P.temporal s) (f : ℝ → ℝ → ℝ)
    (test : ∀ s ∈ J, Tests G (P.R s) (f (P.R s)))
    (fixed : ∀ s ∈ J, (P.jet s).u = 0 ∧ (P.jet s).Tb = 0)
    {s t : ℝ} (hs : s ∈ J) (ht : t ∈ J) :
    P.angularReading A f i s = P.angularReading A f i t := by
  have p (x : ℝ) (hx : x ∈ J) : HasDerivAt (P.angularReading A f i) 0 x := by
    have e := P.moving A hi law hg o h f test hx
    rw [← Jet.time] at e
    obtain ⟨u,b⟩ := fixed x hx
    simpa only [Jet.dT,u,b,mul_zero,zero_mul,neg_zero,add_zero,sub_zero,zero_div] using e
  exact o.is_const_of_deriv_eq_zero g (fun x hx => (p x hx).differentiableAt.differentiableWithinAt)
    (fun x hx => (p x hx).deriv) hs ht

end Curve
end SymmetryOrder.Intrinsic.Spherical
