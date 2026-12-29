import LineField

/-!
# How a single local current measurement closes the history

A spatial integration constant is eliminated by timelikeness. No
falloff of the matter current or velocity field is assumed. A count
comparison at one fixed rod closes the evolution on the entire line.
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


structure Carriers {A : Type*} [CStarAlgebra A] (L : LineField A) where
  j : ℝ → ℝ → ℝ
  slow : ∀ t x, |j t x| < L.r t x * L.n t x
  transport : ∀ t x, HasDerivAt (j t) (-deriv (fun s => L.n s x) t) x

namespace Carriers
variable {L : LineField A} (K : Carriers L)

theorem trace (t x : ℝ) :
    deriv (fun s => L.n s x) t = slope (x-L.a t) * -deriv L.a t := by
  rw [show (fun s => L.n s x) = fun s => peak (x-L.a s)
    from funext (fun s => L.count s x)]
  exact ((mark (x-L.a t)).comp t ((L.time_deriv t).hasDerivAt.const_sub x)).deriv

theorem parallel (t x y : ℝ) :
    K.j t x - deriv L.a t * L.n t x = K.j t y - deriv L.a t * L.n t y := by
  refine constant (f := fun z => K.j t z - deriv L.a t * L.n t z) ?_ x y
  intro z
  have e : HasDerivAt (L.n t) (slope (z-L.a t)) z := by
    rw [show L.n t = _ from funext (L.count t)]
    simpa only [Function.comp_def,mul_one] using
      (mark (z-L.a t)).comp z ((hasDerivAt_id' z).sub_const (L.a t))
  convert (K.transport t z).sub (e.const_mul (deriv L.a t)) using 1
  rw [trace]
  ring

theorem outside (t : ℝ) :
    Tendsto (L.r t) atTop atTop ∧ Tendsto (L.n t) atTop (𝓝 0) ∧
      Tendsto (fun x => L.r t x * L.n t x) atTop (𝓝 0) := by
  have a : Tendsto (L.r t) atTop atTop := by
    refine tendsto_atTop_mono (f := fun x => x+ -L.a t) ?_
      (tendsto_atTop_add_const_right _ _ tendsto_id)
    intro x
    rw [L.lapse,sub_eq_add_neg]
    exact Cylinder.size _
  have d : L.n t = fun x => (L.r t x ^ 4)⁻¹ := by
    funext x
    rw [L.count,id_peak,L.lapse,transverse (Cylinder.pos _)]
  have u : (fun x => L.r t x * L.n t x) = fun x => (L.r t x ^ 3)⁻¹ := by
    funext x
    rw [d]
    have v := L.positive t x
    field_simp
  rw [u,d]
  exact ⟨a,tendsto_inv_atTop_zero.comp
      ((tendsto_pow_atTop (by decide : (4:ℕ) ≠ 0)).comp a),
    tendsto_inv_atTop_zero.comp ((tendsto_pow_atTop (by decide : (3:ℕ) ≠ 0)).comp a)⟩

theorem transport_far (t : ℝ) : Tendsto (K.j t) atTop (𝓝 0) := by
  have d := (outside (L := L) t).2.2
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le
    (by simpa only [neg_zero] using d.neg) d
    (fun x => (abs_le.mp (K.slow t x).le).1)
    (fun x => (abs_le.mp (K.slow t x).le).2)

theorem velocity (t x : ℝ) : K.j t x = deriv L.a t * L.n t x := by
  have p : Tendsto (fun y => K.j t y - deriv L.a t * L.n t y) atTop (𝓝 0) := by
    simpa only [mul_zero,sub_zero] using
      (K.transport_far t).sub (((outside (L := L) t).2.1).const_mul (deriv L.a t))
  have h : (fun y => K.j t y - deriv L.a t * L.n t y) =
      fun _ => K.j t x - deriv L.a t * L.n t x := funext fun y => K.parallel t y x
  rw [h] at p
  exact sub_eq_zero.mp (tendsto_nhds_unique tendsto_const_nhds p)

include K in
theorem speed (t : ℝ) : |deriv L.a t| < 1 := by
  have e := K.slow t (L.a t)
  rw [K.velocity,L.lapse,L.count,sub_self] at e
  simpa [N,peak] using e

def path : Path := ⟨L.a,deriv L.a,fun t => (L.time_deriv t).hasDerivAt,K.speed⟩

def station (D : Drive) (x : ℝ) :=
  ∀ t, K.j t x = L.n t x * D.v t (L.phase t x)

theorem identifies {D : Drive} {x : ℝ} (h : K.station D x) :
    D.operates K.path := by
  apply (D.equation _).mpr
  intro t
  have a := h t
  rw [K.velocity,L.local_phase,mul_comm] at a
  have d : 0 < L.n t x := by rw [L.count];exact mark_pos _
  exact mul_left_cancel₀ d.ne' a

theorem same (t x : ℝ) :
    (L.r t x,L.n t x,K.j t x,deriv (L.n t) x) = K.path.record t x := by
  rw [K.velocity,Path.record,Path.current,Path.spatial,L.grad,L.lapse,L.count]
  rfl

theorem no_entry (a b x : ℝ) :
    ∃ lo hi : ℝ, ∀ s t, a ≤ s → s ≤ t → t ≤ b →
      ∀ y, K.path.signal s t x y ∨ K.path.signal s t y x → y ∈ Icc lo hi :=
  K.path.closed a b x

theorem ends (t : ℝ) :
    Tendsto (K.j t) atTop (𝓝 0) ∧ Tendsto (K.j t) atBot (𝓝 0) := by
  have f : K.j t = K.path.current t := funext fun x => by
    rw [K.velocity,L.count];rfl
  rw [f]
  exact K.path.diminishes t

theorem sensitivity {M : LineField A} (H : Carriers M) {D : Drive}
    {x y : ℝ} (h : K.station D x) (k : H.station D y) (t s z : ℝ) :
    dist (L.phase t z) (M.phase t z) ≤ dist (L.phase s z) (M.phase s z) * exp |t-s| := by
  simp only [LineField.local_phase]
  exact Drive.later (K.identifies h) (H.identifies k) _ _

theorem all_times {M : LineField A} (H : Carriers M) {D : Drive}
    {x y : ℝ} (h : K.station D x) (k : H.station D y) {s z : ℝ}
    (e : L.phase s z = M.phase s z) :
    L.r = M.r ∧ L.v = M.v ∧ L.z = M.z ∧ L.n = M.n ∧ K.j = H.j := by
  rw [L.local_phase,M.local_phase] at e
  have w : K.path = H.path := Drive.same (K.identifies h) (H.identifies k) (s := s) e
  have r : L.r = M.r := by
    funext t b
    have m : L.a t = M.a t := congrArg (fun p => p.a t) w
    rw [L.lapse,M.lapse,m]
  have v : L.v = M.v := by
    funext t b
    rw [← (L.first t b).deriv,← (M.first t b).deriv,r]
  refine ⟨r,v,?_,?_,?_⟩
  · funext t b
    rw [← (L.second t b).deriv,← (M.second t b).deriv,v]
  · funext t b
    have m : L.a t = M.a t := congrArg (fun p => p.a t) w
    rw [L.count,M.count,m]
  · funext t b
    have m := K.same t b
    rw [w,← H.same] at m
    exact congrArg (fun a => a.2.2.1) m

end Carriers

end Moving
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Moving.Carriers.trace
#print axioms SymmetryOrder.Controller.Moving.Carriers.parallel
#print axioms SymmetryOrder.Controller.Moving.Carriers.outside
#print axioms SymmetryOrder.Controller.Moving.Carriers.transport_far
#print axioms SymmetryOrder.Controller.Moving.Carriers.velocity
#print axioms SymmetryOrder.Controller.Moving.Carriers.speed
#print axioms SymmetryOrder.Controller.Moving.Carriers.identifies
#print axioms SymmetryOrder.Controller.Moving.Carriers.same
#print axioms SymmetryOrder.Controller.Moving.Carriers.no_entry
#print axioms SymmetryOrder.Controller.Moving.Carriers.ends
#print axioms SymmetryOrder.Controller.Moving.Carriers.sensitivity
#print axioms SymmetryOrder.Controller.Moving.Carriers.all_times
