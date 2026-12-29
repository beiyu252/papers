import MirrorSignal

/-!
# Realizing the material on a two-sided moving geometry

For each motion over the clock slab put the stations to the right
of a location fixed from the initial phase and the duration. Identical
quantum load settings are used for all histories. Proper tick lengths
will differ because they are read from the actual metric.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Moving
open Real Intrinsic Intrinsic.Spherical
open Cylinder (N)


namespace Instrument
open SpatialLimit.Shift
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M

open Lattice
open Cylinder (T openAt)
open scoped Classical

variable (R : Path)

def home := |R.a 0| + 2*π

theorem stamp : T.stamp 0 = 0 := by simp [Cylinder.T,Pointer.Endpoint.rem]

theorem bound {t : ℝ} (h : t ∈ T.span) : R.a t ≤ home R := by
  have a := h.1
  rw [stamp] at a
  have b := norm_image_sub_le_of_norm_deriv_le_segment'
    (f := R.a) (f' := R.u) (a := 0) (b := t) (C := 1)
    (fun x _ => (R.motion x).hasDerivWithinAt)
    (fun x _ => by rw [norm_eq_abs];exact (R.slow x).le) t ⟨a,le_rfl⟩
  rw [norm_eq_abs,sub_zero,one_mul] at b
  have d : t ≤ 2*π := h.2
  unfold home
  linarith only [le_abs_self (R.a 0), (abs_le.mp b).2,d]

def lab (i : Fin 2) (t x : ℝ) := Tube.piece i t (x-home R)

theorem assay (i : Fin 2) (t x : ℝ) :
    let D := lab R i t x
    Elastic.assay D.s D.ω D.u (Elastic.transverse D 4 (R.lapse t x)) := by
  intro D
  rw [Elastic.pressure]
  let j := ⌊x-home R⌋₊
  let n := Tube.indexAt t j
  change Elastic.assay (power n j) (read (prep i)) 0
    (Material.transverse 4 _*((power n j).actual (read (prep i)) 0))
  rw [(normal i _ _).1]
  exact sonic _ _ _ _

def field (i : Fin 2) : LineField M where
  r := R.lapse
  v t x := (x-R.a t)/R.lapse t x
  z t x := 1/(R.lapse t x)^3
  lower _ _ := Cylinder.minimum _
  reaches t := ⟨R.a t,by simp [Path.lapse,N]⟩
  first t x := (R.derivs t x).1
  second t x := (R.derivs t x).2.1
  time x t := (Cylinder.derivative _).differentiableAt.comp t
    ((R.motion t).differentiableAt.const_sub x)
  g t x := -R.u t * Cylinder.bend (x-R.a t)/R.lapse t x
  c _ _ := 0
  load := lab R i
  tensor t x := by
    apply (Elastic.Response.equivalence _ _ _ _ _ _ _).mpr
    refine ⟨(Material.reduction _ _ _ _ _ _ _ (Cylinder.pos _)).mpr ?_,(assay R i t x).1⟩
    have a : 0 < R.lapse t x := Cylinder.pos _
    refine ⟨Tube.distributed _ _ _,?_⟩
    change 1/R.lapse t x^3 = Material.transverse 4 (R.lapse t x)*R.lapse t x
    rw [transverse a]
    field_simp
  cone t x := by
    have d := assay R i t x
    simpa only [Elastic.Response.physical,Elastic.Response.general,d.1,zero_div,mul_zero,
      sub_zero,Elastic.transverse] using d.2.2.2

theorem realize (i : Fin 2) : (field R i).a = R.a := by
  funext t
  change (1+N (0-R.a t)^2-N (1-R.a t)^2)/2 = R.a t
  rw [Cylinder.square,Cylinder.square]
  ring

theorem agree (i : Fin 2) : (field R i).n = R.density := by
  funext t x
  rw [LineField.count,realize]
  rfl

def supply (i : Fin 2) : Carriers (field R i) where
  j := R.current
  slow t x := by rw [agree];exact (R.causal t x).2.2
  transport t x := by
    rw [agree]
    have a : HasDerivAt (R.density t) (slope (x-R.a t)) x := by
      simpa only [Function.comp_def,Path.density,mul_one] using
        (mark (x-R.a t)).comp x ((hasDerivAt_id' x).sub_const (R.a t))
    have w : HasDerivAt (R.current t) (R.u t*slope (x-R.a t)) x := a.const_mul _
    rw [← eq_neg_of_add_eq_zero_right (R.clock t x),w.deriv]
    exact w

theorem actual (i : Fin 2) : (supply R i).path = R := by
  have d : deriv (field R i).a = R.u :=
    (congrArg deriv (realize R i)).trans (funext fun t => (R.motion t).deriv)
  have k := realize R i
  have ext : ∀ P Q : Path, P.a = Q.a → P.u = Q.u → P = Q := by
    rintro ⟨_,_,_,_⟩ ⟨_,_,_,_⟩ e f
    congr
  exact ext _ _ k d

end Instrument

end Moving
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Moving.Instrument.stamp
#print axioms SymmetryOrder.Controller.Moving.Instrument.bound
#print axioms SymmetryOrder.Controller.Moving.Instrument.assay
#print axioms SymmetryOrder.Controller.Moving.Instrument.realize
#print axioms SymmetryOrder.Controller.Moving.Instrument.agree
#print axioms SymmetryOrder.Controller.Moving.Instrument.actual
