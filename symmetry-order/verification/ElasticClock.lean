import PointerMeter

/-!
# A second physical route to local control

An engineering shear changes controller and clock amplitudes in
opposite directions. Its force is measured by virtual work on the
joint source. A transverse plane wave is tested in the local
orthonormal frame. A causal characteristic cone bounds the phase
rate even with no standby reserve and coincident pointer statistics.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Elastic
open Real

def shear (S : Source A) (r : ℝ) : Source A :=
  { S with c := (1+r) • S.c, k := (1-r) • S.k }

theorem reflect (a b : A) : mix a b = mix b a := Subtype.ext (add_comm _ _)

theorem cross (a b : A) (r s : ℝ) :
    mix (r • a) (s • b) = (s*r) • mix a b := by
  rw [mix_scaled,reflect,mix_scaled,reflect,smul_smul]

def base (S : Source A) (ω : State A) := ave ω (sq S.c)
def clock (S : Source A) (ω : State A) (u : ℝ) := (1+u)^2 * ave ω (sq S.k)
def coupling (S : Source A) (ω : State A) := ave ω (mix S.c (S.B*S.k))
def linear (S : Source A) (ω : State A) (u : ℝ) := 2*(base S ω-clock S ω u)
def modulus (S : Source A) (ω : State A) (u : ℝ) :=
  2*(base S ω + clock S ω u - coupling S ω)

variable (S : Source A) (ω : State A) (u : ℝ)
def load (r : ℝ) := (shear S r).actual ω u

theorem normal :
    S.actual ω u = ave ω (sq S.d) + base S ω + clock S ω u + coupling S ω :=
  S.expand _ _

theorem series (r : ℝ) :
    load S ω u r = S.actual ω u + linear S ω u*r + modulus S ω u*r^2/2 := by
  rw [load,Source.expand,Source.expand]
  simp only [shear,sq_scaled,ave_mul,mul_smul_comm,cross,linear,modulus,base,clock,coupling]
  ring

theorem reverse :
    (shear S 0).actual ω u = S.actual ω u ∧
      modulus S ω u = 2*(shear {S with k := -S.k} 0).actual ω u - 2*ave ω (sq S.d) := by
  have a : mix S.c (S.B * -S.k) = -(mix S.c (S.B*S.k)) := by
    rw [mul_neg,← neg_one_smul ℝ (S.B*S.k),mix_scaled,neg_one_smul]
  have b : sq (-S.k) = sq S.k := Subtype.ext (by simp [sq])
  constructor
  · simpa [load] using series S ω u 0
  · rw [Source.expand]
    simp only [shear,add_zero,sub_zero,one_smul,a,b,modulus,base,clock,coupling]
    simp [ave]
    ring

theorem positive (h : 0 ≤ u) : 0 ≤ modulus S ω u := by
  have a := mix_bound ω S.c (S.B*S.k) (1+u)
  rw [S.norm_clock] at a
  unfold modulus base clock coupling
  linarith only [a,le_abs_self (ave ω (mix S.c (S.B*S.k))),
    mul_nonneg h (abs_nonneg (ave ω (mix S.c (S.B*S.k))))]

theorem rate :
    ave ω (sq S.d) + 2*(1+u)*|S.split ω u| ≤ S.actual ω u + modulus S ω u/2 := by
  rw [Source.measured,abs_neg,Source.expand]
  unfold modulus base clock coupling
  linarith only [mix_bound ω S.c S.k (1+u)]

theorem stress (r : ℝ) :
    HasDerivAt (load S ω u) (linear S ω u + modulus S ω u*r) r := by
  rw [show load S ω u = fun t => S.actual ω u + linear S ω u*t + modulus S ω u*t^2/2 from
    funext (series S ω u)]
  convert (((hasDerivAt_id' r).const_mul (linear S ω u)).const_add (S.actual ω u)).add
    ((((hasDerivAt_id' r).pow 2).const_mul (modulus S ω u)).div_const 2) using 1
  norm_num
  ring

theorem modulus_read {E : Type*} [AddCommGroup E] [Module ℝ E]
    (b : Bench A) (P : Experiment E) {i r : ℝ} (hi : 0 < i) (a : i = P.I) (hr : r ≠ 0) :
    let f := fun t => b.mean ω P i (((shear S t).arms u).all)
    (f r + f (-r) - 2*f 0)/r^2 = modulus S ω u := by
  simp only [b.first ω P hi a]
  change (load S ω u r + load S ω u (-r) - 2*load S ω u 0)/_ = _
  rw [series,series,series]
  field_simp
  ring

/-- Local tangent experiment. The trial amplitude may be arbitrarily
small. The speed v is referred to the proper clock of the apparatus. -/
def wave (v a t z : ℝ) := a*cos (z-v*t)

theorem step (v a t z : ℝ) :
    HasDerivAt (fun y => wave v a y z) (a*v*sin (z-v*t)) t := by
  convert ((((hasDerivAt_id' t).const_mul v).const_sub z).cos.const_mul a) using 1
  ring

theorem acceleration (v a t z : ℝ) :
    deriv (deriv (fun y => wave v a y z)) t = -(v^2)*wave v a t z := by
  rw [show deriv (fun y => wave v a y z) = fun y => a*v*sin (z-v*y) from
    funext (fun y => (step v a y z).deriv)]
  rw [((((hasDerivAt_id' t).const_mul v).const_sub z).sin.const_mul (a*v)).deriv,wave]
  ring

theorem motion (v a t z : ℝ) : deriv (wave v a t) z = -a*sin (z-v*t) := by
  unfold wave
  rw [(((hasDerivAt_id' z).sub_const (v*t)).cos.const_mul a).deriv]
  ring

def change (v a t z : ℝ) := deriv (load S ω u) (deriv (wave v a t) z)

theorem gradient (v a t z : ℝ) :
    deriv (change S ω u v a t) z = -modulus S ω u*wave v a t z := by
  rw [show change S ω u v a t = fun x =>
    linear S ω u+modulus S ω u*(-a*sin (x-v*t)) from by
      funext x;rw [change,motion,(stress _ _ _ _).deriv]]
  rw [(((((hasDerivAt_id' z).sub_const (v*t)).sin.const_mul (-a)).const_mul
    (modulus S ω u)).const_add (linear S ω u)).deriv,wave]
  ring

variable (S : Source A) (ω : State A) (u : ℝ)

/-- P is transverse pressure times the proper volume. The independent
constitutive law is local transverse momentum balance in the rest frame. -/
def mode (P v : ℝ) :=
  ∀ a t z : ℝ, (S.actual ω u + P) * deriv (deriv (fun y => wave v a y z)) t =
    deriv (change S ω u v a t) z

def causal (P : ℝ) := ∀ v, mode S ω u P v → |v| ≤ 1

theorem dispersion (P v : ℝ) :
    mode S ω u P v ↔ (S.actual ω u + P)*v^2 = modulus S ω u := by
  constructor
  · intro h
    have e := h 1 0 0
    rw [acceleration,gradient] at e
    simp only [wave,mul_zero,sub_zero,cos_zero,mul_one,mul_neg,neg_inj] at e
    exact e
  · intro h a t z
    rw [acceleration,gradient,← h]
    ring

theorem exists_mode {P : ℝ} (a : 0 ≤ u) (h : 0 < S.actual ω u + P) :
    mode S ω u P (√(modulus S ω u/(S.actual ω u+P))) := by
  rw [dispersion,sq_sqrt (div_nonneg (positive S ω u a) h.le)]
  field_simp

theorem cone {P : ℝ} (a : 0 ≤ u) (h : 0 < S.actual ω u + P) :
    causal S ω u P ↔ modulus S ω u ≤ S.actual ω u + P := by
  constructor
  · intro p
    let v := √(modulus S ω u/(S.actual ω u+P))
    have d := exists_mode S ω u a h
    have e : v^2 ≤ 1 := by
      have w := pow_le_pow_left₀ (abs_nonneg v) (p v d) 2
      rwa [sq_abs,one_pow] at w
    rw [← (dispersion S ω u P v).mp d]
    exact mul_le_of_le_one_right h.le e
  · intro p v d
    have e := (dispersion S ω u P v).mp d
    have j : v^2 ≤ 1 := le_of_mul_le_mul_left
      (by rw [e,mul_one];exact p) h
    apply le_of_sq_le_sq _ zero_le_one
    rwa [sq_abs,one_pow]

/-- An equal transverse prestress, nondegenerate inertia, the upper
pressure condition and a causal elastic response. -/
def assay (P : ℝ) := linear S ω u = 0 ∧ 0 < S.actual ω u + P ∧
  P ≤ S.actual ω u ∧ causal S ω u P

theorem certificate {P : ℝ} (h : assay S ω u P) (a : 0 ≤ u) :
    ave ω (sq S.d)/2 + (1+u)*|S.split ω u| ≤ S.actual ω u := by
  linarith only [rate S ω u,h.2.2.1,(cone S ω u a h.2.1).mp h.2.2.2]

theorem local_rate {u : ℝ} (L : Contact A u) {P : ℝ}
    (h : assay L.source L.state u P) (a : 0 ≤ u) (e : L.port = 0) :
    |L.frequency| ≤ L.cell.mass/(1+u) := by
  rw [L.zero_input e,← L.normal,le_div_iff₀ (by positivity),mul_comm]
  have t : 0 ≤ ave L.state (sq L.source.d) := L.state.positive _
  exact (le_add_of_nonneg_left (div_nonneg t (by norm_num : (0:ℝ) ≤ 2))).trans
    (certificate _ _ _ h a)

end Elastic

namespace Pointer

/-- Independent tests. A causal shear assay needs no pointer
resolution. A pointer assay needs no elastic constitutive law. -/
inductive Certificate {u : ℝ} (T : Ticks) (U : ℕ → Contact A u)
  | pointer (log : Log T U)
  | elastic (proof : ∀ j, ∃ P, Elastic.assay (U j).source (U j).state u P)

namespace Certificate
variable {u : ℝ} {T : Ticks} {U : ℕ → Contact A u} (F : Certificate T U)

def n : ℕ := match F with
  | .pointer r => r.n
  | .elastic _ => 1

def meter (j : ℕ) : Meter A (Fin F.n) := match F with
  | .pointer r => (r.measured j).read
  | .elastic _ => ⟨fun _ => 1,by simp [n]⟩

def floor (a : 0 ≤ u) : ℝ := match F with
  | .pointer r => r.floor a
  | .elastic _ => 1+u

theorem positive (a : 0 ≤ u) : 0 < F.floor a := by
  cases F with
  | pointer r => exact r.positive a
  | elastic _ => exact add_pos_of_pos_of_nonneg one_pos a

theorem rate (a : 0 ≤ u) (j : ℕ) (h : (U j).port = 0) :
    |(U j).frequency| ≤ (U j).cell.mass/F.floor a := by
  cases F with
  | pointer r => exact r.rate a j h
  | elastic b =>
    obtain ⟨P,p⟩ := b j
    exact Elastic.local_rate _ p a h

end Certificate
end Pointer
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Elastic.reflect
#print axioms SymmetryOrder.Controller.Elastic.cross
#print axioms SymmetryOrder.Controller.Elastic.normal
#print axioms SymmetryOrder.Controller.Elastic.series
#print axioms SymmetryOrder.Controller.Elastic.reverse
#print axioms SymmetryOrder.Controller.Elastic.positive
#print axioms SymmetryOrder.Controller.Elastic.rate
#print axioms SymmetryOrder.Controller.Elastic.stress
#print axioms SymmetryOrder.Controller.Elastic.modulus_read
#print axioms SymmetryOrder.Controller.Elastic.step
#print axioms SymmetryOrder.Controller.Elastic.acceleration
#print axioms SymmetryOrder.Controller.Elastic.motion
#print axioms SymmetryOrder.Controller.Elastic.gradient
#print axioms SymmetryOrder.Controller.Elastic.dispersion
#print axioms SymmetryOrder.Controller.Elastic.exists_mode
#print axioms SymmetryOrder.Controller.Elastic.cone
#print axioms SymmetryOrder.Controller.Elastic.certificate
#print axioms SymmetryOrder.Controller.Elastic.local_rate
#print axioms SymmetryOrder.Controller.Pointer.Certificate.positive
#print axioms SymmetryOrder.Controller.Pointer.Certificate.rate
