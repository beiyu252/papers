import ClockNetwork

/-!
# A closed qubit at a blind endpoint

A single cell suffices. Its measured normal source and the qubit
reflection are fixed, and every finite calibration separates the
two arms. Their statistics coalesce only at the limiting tick.
The readout has no terminal pointwise limit.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Pointer.Endpoint

open Intrinsic.Exchange Real Sharp
open scoped InnerProductSpace ComplexConjugate

abbrev H := Space (Fin 2)
abbrev Q := Op H

def bit : Equiv.Perm (Fin 2) := Equiv.swap 0 1

theorem zero : bit 0 = 1 := Equiv.swap_apply_left _ _
theorem one : bit 1 = 0 := Equiv.swap_apply_right _ _

theorem undo (i : Fin 2) : bit (bit i) = i := by
  fin_cases i <;> simp only [Fin.zero_eta,Fin.mk_one,zero,one]

def swap : H ≃ₗᵢ[ℂ] H where
  toFun x := WithLp.toLp 2 (fun i => x (bit i))
  invFun x := WithLp.toLp 2 (fun i => x (bit i))
  left_inv x := PiLp.ext (fun i => congrArg (fun j => x j) (undo i))
  right_inv x := PiLp.ext (fun i => congrArg (fun j => x j) (undo i))
  map_add' x y := by apply PiLp.ext;intro i;rfl
  map_smul' r x := by apply PiLp.ext;intro i;rfl
  norm_map' x := by
    rw [PiLp.norm_eq_of_L2,PiLp.norm_eq_of_L2]
    exact congrArg Real.sqrt (Equiv.sum_comp bit (fun i => ‖x i‖^2))
def X : Q := swap.toContinuousLinearEquiv.toContinuousLinearMap

theorem component (x : H) (i : Fin 2) : X x i = x (bit i) := rfl

theorem twice (x : H) : X (X x) = x := by
  apply PiLp.ext
  intro i
  rw [component,component,undo]

theorem self : star X = X := by
  apply ContinuousLinearMap.ext
  intro x
  apply ext_inner_left ℂ
  intro y
  rw [move]
  have h := swap.inner_map_map y (X x)
  change ⟪X y,X (X x)⟫_ℂ = _ at h
  rwa [twice] at h

theorem invol : X * X = 1 := ContinuousLinearMap.ext twice

/-- Parameter on the entire line, clipped to keep valid probabilities. -/
def alpha (t : ℝ) := min 1 (max 0 (1/2 - t/π))

theorem bounds (t : ℝ) : 0 ≤ alpha t ∧ alpha t ≤ 1 :=
  ⟨le_min zero_le_one (le_max_left ..),min_le_left ..⟩

def contrast (t : ℝ) := √(alpha t * (2-alpha t))

theorem radius (t : ℝ) : contrast t ^2 = alpha t * (2-alpha t) := by
  have h := bounds t
  exact Real.sq_sqrt (mul_nonneg h.1 (by linarith [h.2]))

theorem within (t : ℝ) : 0 ≤ contrast t ∧ contrast t ≤ 1 :=
  ⟨sqrt_nonneg _,by nlinarith [radius t,sq_nonneg (1-alpha t)]⟩

def ctl (t : ℝ) : Law (Fin 2) where
  p i := if i = 0 then (1+contrast t)/2 else (1-contrast t)/2
  nn i := by split <;> linarith [(within t).1,(within t).2]
  total := by rw [Fin.sum_univ_two];norm_num;ring

def clk (t : ℝ) : Law (Fin 2) where
  p i := (ctl t).p (bit i)
  nn _ := (ctl t).nn _
  total := by rw [Fin.sum_univ_two,zero,one,add_comm,← Fin.sum_univ_two]; exact (ctl t).total

theorem product (t : ℝ) :
    √((ctl t).p 0)*√((ctl t).p 1) = (1-alpha t)/2 := by
  rw [← sqrt_mul ((ctl t).nn _)]
  have e : (ctl t).p 0 * (ctl t).p 1 = ((1-alpha t)/2)^2 := by
    simp only [ctl,Fin.isValue,↓reduceIte,one_ne_zero]
    nlinarith [radius t]
  rw [e,Real.sqrt_sq (by linarith [(bounds t).2])]

theorem distance (t : ℝ) : (ctl t).gap (clk t) = alpha t := by
  rw [Law.gap,Law.affinity,Fin.sum_univ_two]
  change 1 - (√((ctl t).p 0)*√((ctl t).p (bit 0)) + √((ctl t).p 1)*√((ctl t).p (bit 1))) = _
  rw [zero,one,mul_comm √((ctl t).p 1),product]
  ring

theorem continuous_ctl (i : Fin 2) : Continuous (fun t => (ctl t).p i) := by
  have a : Continuous alpha := by unfold alpha;fun_prop
  have b : Continuous contrast := by unfold contrast;fun_prop
  by_cases h : i = 0
  · simp only [ctl,if_pos h]
    fun_prop
  · simp only [ctl,if_neg h]
    fun_prop

theorem continuous_clk (i : Fin 2) : Continuous (fun t => (clk t).p i) :=
  continuous_ctl (bit i)

theorem sends (t : ℝ) : X (vector (ctl t)) = vector (clk t) := by
  apply PiLp.ext
  intro i
  rw [component]
  rfl

theorem mean (t : ℝ) : (ray (input (ctl t))).ev X = 1-alpha t := by
  change (⟪vector (ctl t),X (vector (ctl t))⟫_ℂ).re = _
  rw [sends,pairing,Complex.ofReal_re]
  have h := distance t
  rw [Law.gap] at h
  linarith

def rem (i : ℕ) := (1/2:ℝ)^i

theorem pos (i : ℕ) : 0 < rem i := by unfold rem;positivity
theorem small (i : ℕ) : rem i ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
theorem next (i : ℕ) : rem (i+1) = rem i / 2 := by rw [rem,pow_succ,rem];ring

def ticks : Ticks where
  stamp i := π/2*(1-rem i)
  mono := monotone_nat_of_le_succ (fun i => by
    rw [next]
    exact mul_le_mul_of_nonneg_left (by linarith [pos i]) (by positivity))
  stop := π/2
  before i := mul_le_of_le_one_right (by positivity) (sub_le_self _ (pos i).le)

theorem increment (i : ℕ) : ticks.step i = π/4*rem i := by
  rw [Ticks.step]
  dsimp only [ticks]
  rw [next]
  ring

theorem finite : Tendsto ticks.stamp atTop (𝓝 ticks.stop) := by
  have h : Tendsto rem atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  simpa only [ticks,sub_zero,mul_one] using
    (tendsto_const_nhds (x := π/2)).mul ((tendsto_const_nhds (x := (1:ℝ))).sub h)

theorem law (i : ℕ) : alpha (ticks.stamp i) = rem i/2 := by
  change min 1 (max 0 (1/2 - π/2*(1-rem i)/π)) = _
  rw [show 1/2 - π/2*(1-rem i)/π = rem i/2 by field_simp;ring,
    max_eq_right (by linarith [pos i]),min_eq_right (by linarith [small i])]

theorem present {t : ℝ} (ht : t < ticks.stop) : (ctl t).p ≠ (clk t).p := by
  apply ((ctl t).positive _).mp
  rw [distance,alpha]
  apply lt_min one_pos
  apply lt_max_of_lt_right
  rw [sub_pos,div_lt_iff₀ pi_pos]
  exact ht.trans_eq (by change π/2 = _;ring)

theorem blind : (ctl ticks.stop).p = (clk ticks.stop).p := by
  rw [← Law.zero,distance,alpha]
  change min 1 (max 0 (1/2-π/2/π)) = (0:ℝ)
  rw [show (1/2-π/2/π) = 0 by field_simp;ring,max_self,min_eq_right zero_le_one]

def clock (i : ℕ) := √((rem i)⁻¹)

def source (i : ℕ) := Source.basic X self invol 0 (-(clock i)) (clock i)

def joint (i : ℕ) := ray (input (ctl (ticks.stamp i)))

theorem calibration (i : ℕ) :
    (source i).actual (joint i) 0 = 1 ∧
    (source i).split (joint i) 0 = 2/(rem i) := by
  have r := pos i
  have e : clock i ^2 = (rem i)⁻¹ := sq_sqrt (inv_nonneg.mpr r.le)
  have a := Source.eval_basic (joint i) self invol 0 (-(clock i)) (clock i) 0
  have b : (joint i).ev X = 1-rem i/2 := (mean _).trans (by rw [law])
  unfold source
  rw [a.1,a.2,b]
  constructor
  · calc
      _ = clock i ^2 * rem i := by ring
      _ = 1 := by rw [e,inv_mul_cancel₀ r.ne']
  · rw [show -(2 * -clock i * clock i) = 2 * clock i ^ 2 by ring,e,div_eq_mul_inv]

def cell := CellData.atRest (one_pos : 0 < (1:ℝ))

def pulse (i : ℕ) : Contact Q 0 where
  source := source i
  state := joint i
  cell := cell
  normal := (calibration i).1.trans (CellData.atRest_mass _).symm
  port := 0
  h := ticks.step i
  duration := ticks.step_nn _

def log (i : ℕ) : Trials (pulse i).source (pulse i).state
    (ctl (ticks.stamp i)) (clk (ticks.stamp i)) where
  read := counter
  left j := by
    let c := -clock i
    change ave (joint i) (sq (counter.z j * (c • (1:Q)))) =
      ave _ (sq (c • (1:Q))) * (ctl (ticks.stamp i)).p j
    rw [Source.sq_scalar,← one_mul (c • (1:Q)),Sharp.extract,joint,ray_sq]
    exact congrArg (fun r => c^2 * r) (reads _ j)
  right j := by
    change ave (joint i) (sq (counter.z j * (X * (clock i • (1:Q))))) =
      ave _ (sq (clock i • (1:Q))) * (clk (ticks.stamp i)).p j
    rw [Source.sq_scalar,Sharp.extract,joint,ray_sq,ContinuousLinearMap.mul_apply]
    change _ * ‖counter.z j (X (vector (ctl (ticks.stamp i))))‖^2 = _
    rw [sends,reads]

theorem rate (i : ℕ) : (pulse i).frequency = 2/rem i :=
  ((pulse i).zero_input rfl).trans (calibration i).2

theorem unbounded : Tendsto (fun i => (pulse i).frequency) atTop atTop := by
  have a : Tendsto rem atTop (𝓝[>] 0) :=
    tendsto_nhdsWithin_iff.mpr ⟨tendsto_pow_atTop_nhds_zero_of_lt_one
      (by norm_num) (by norm_num),Eventually.of_forall pos⟩
  simp_rw [rate,div_eq_mul_inv]
  exact (tendsto_inv_nhdsGT_zero.comp a).const_mul_atTop (by norm_num)

theorem angle (i : ℕ) : (pulse i).frequency * (pulse i).h = π/2 := by
  rw [rate]
  change 2/rem i * ticks.step i = _
  rw [increment]
  have := pos i
  field_simp
  ring

def gate (i : ℕ) := (pulse i).turn.act

theorem actual (i : ℕ) (x : Q) :
    star (pulse i).pulse * x * (pulse i).pulse = gate i x := by
  rw [Contact.read_pulse,gate,Turn.compute]

theorem exchange (i : ℕ) (x : Q) : gate i x = X * x * X := by
  rw [gate,Turn.compute,Turn.read,Contact.signed,angle]
  change star (ClosedChannel.Pulse.gate X (π/2)) * x *
    ClosedChannel.Pulse.gate X (π/2) = _
  simp [ClosedChannel.Pulse.gate,self,star_smul,smul_smul]

def mark : Q := rank (point (0:Fin 2))

theorem different : X * mark * X ≠ mark := by
  intro a
  have b : X * mark = mark * X := by
    exact (show X*mark = X*mark*X*X by rw [mul_assoc _ X X,invol,mul_one]).trans
      (congrArg (fun y => y * X) a)
  let v := EuclideanSpace.single (0:Fin 2) (1:ℂ)
  have h : X (mark v) 1 = mark (X v) 1 := congrArg (fun T : Q => T v 1) b
  simp only [mark,coordinate,component,one,PiLp.smul_apply,EuclideanSpace.single_apply] at h
  norm_num [v,EuclideanSpace.single_apply] at h

def accumulated (n : ℕ) := Route.run gate (steps n)

theorem jump (n : ℕ) :
    dist (accumulated (n+1) mark) (accumulated n mark) = dist (X * mark * X) mark := by
  unfold accumulated
  rw [Route.next,(StarAlgEquiv.isometry _).dist_eq,exchange]

theorem unsettled : ¬CauchySeq (fun n => accumulated n mark) := by
  intro h
  obtain ⟨N,k⟩ := Metric.cauchySeq_iff.mp h _ (dist_pos.mpr different)
  exact (k (N+1) (Nat.le_succ _) N le_rfl).ne (jump N)

theorem no_terminal : ¬∃ F : Approx Q, ∀ n, F.model n = accumulated n := by
  rintro ⟨F,h⟩
  apply unsettled
  simpa only [h] using F.regular mark

/-- Continuous statistics and strict finite-time separation do not
give a terminal map if the controller loses contrast at the endpoint. -/
theorem failure :
    (∀ i, (pulse i).port = 0 ∧ (pulse i).cell.mass = 1 ∧
      (ctl (ticks.stamp i)).p ≠ (clk (ticks.stamp i)).p ∧
      Nonempty (Trials (pulse i).source (pulse i).state
        (ctl (ticks.stamp i)) (clk (ticks.stamp i)))) ∧
    Tendsto ticks.stamp atTop (𝓝 (π/2)) ∧
    Tendsto (fun i => (pulse i).frequency) atTop atTop ∧
    ¬∃ F : Approx Q, ∀ n, F.model n = accumulated n := by
  refine ⟨fun i => ⟨rfl,CellData.atRest_mass _,?_,⟨log i⟩⟩,finite,unbounded,no_terminal⟩
  rw [← Law.positive,distance,law]
  exact half_pos (pos _)

end Pointer.Endpoint
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Pointer.Endpoint.zero
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.one
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.undo
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.component
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.twice
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.self
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.invol
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.bounds
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.radius
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.within
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.product
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.distance
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.continuous_ctl
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.continuous_clk
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.sends
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.mean
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.pos
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.small
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.next
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.increment
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.finite
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.law
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.present
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.blind
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.calibration
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.rate
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.unbounded
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.angle
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.actual
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.exchange
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.different
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.jump
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.unsettled
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.no_terminal
#print axioms SymmetryOrder.Controller.Pointer.Endpoint.failure
