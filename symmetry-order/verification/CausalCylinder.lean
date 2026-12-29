import NetworkEnergy

/-!
# An optically complete static cylinder with unbounded lapse

The stations occupy x ≥ 0 on the complete spatial line. The equations
are checked in the static product ansatz. The clock assigned to a link is
the cell average of the lapse. The causal path is exhibited separately.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Cylinder
open Real Intrinsic Intrinsic.Spherical Network

def N (x : ℝ) := √(1+x^2)

theorem pos (x : ℝ) : 0 < N x := by unfold N;positivity

theorem size (x : ℝ) : x ≤ N x := by
  rw [N]
  exact le_sqrt_of_sq_le (by linarith)

theorem square (x : ℝ) : (N x)^2 = 1+x^2 := Real.sq_sqrt (by positivity)

theorem minimum (x : ℝ) : 1 ≤ N x := by
  nlinarith [square x,pos x,sq_nonneg x]

theorem derivative (x : ℝ) : HasDerivAt N (x/N x) x := by
  have t := ((((hasDerivAt_id' x).pow 2).const_add 1).sqrt
    (by dsimp;positivity))
  convert t using 1
  simp only [N, Pi.pow_apply, Nat.cast_ofNat, Nat.reduceSub, pow_one, mul_one]
  ring

def arc (x : ℝ) := log (x+N x)

theorem exposed (x : ℝ) : 0 < x+N x := by nlinarith [square x,pos x]

theorem reflected (x : ℝ) : arc (-x) = -arc x := by
  rw [arc,arc,eq_neg_iff_add_eq_zero,← log_mul (exposed _).ne' (exposed _).ne',
    show N (-x) = N x by simp [N],show (-x + N x)*(x+N x) = 1 by nlinarith [square x],log_one]

theorem slope (x : ℝ) : HasDerivAt arc (1/N x) x := by
  have a := pos x
  have b := exposed x
  convert ((hasDerivAt_id' x).add (derivative x)).log b.ne' using 1
  simp only [Pi.add_apply]
  field_simp
  ring

def metric : Cone.EndChart where
  lapse _ := N
  ruler _ _ := 1
  optical := arc
  future _ := pos
  oriented _ _ := one_pos
  slope _ := slope

theorem far : Tendsto arc atTop atTop :=
  Real.tendsto_log_atTop.comp (tendsto_atTop_mono (fun x => le_add_of_nonneg_right
    (a := x) (pos x).le) tendsto_id)

theorem captures : metric.capture := metric.cauchy far

theorem both : Tendsto arc atTop atTop ∧ Tendsto arc atBot atBot := by
  refine ⟨far,?_⟩
  have u := tendsto_neg_atTop_atBot.comp (far.comp tendsto_neg_atBot_atTop)
  simpa only [Function.comp_def,reflected,neg_neg] using u

def slopeN (x : ℝ) := x/(1+x^2)
def bend (x : ℝ) := (1-x^2)/(1+x^2)^2

theorem gradients (x : ℝ) :
    HasDerivAt (fun y => log (N y)) (slopeN x) x ∧ HasDerivAt slopeN (bend x) x := by
  have p : 0 < 1+x^2 := by positivity
  constructor
  · have q := (derivative x).log (pos x).ne'
    rw [div_div,← pow_two,square] at q
    exact q
  · convert (hasDerivAt_id' x).div (((hasDerivAt_id' x).pow 2).const_add 1) p.ne' using 1
    simp only [bend,Pi.pow_apply]
    ring

def jet (x c : ℝ) : Jet := ⟨⟨slopeN x,0,0,0,c⟩,1,0,0,0,0,bend x,0,0,0⟩

/-- In the orthonormal frame the radial pressure is -1 and the
two transverse pressures are equal to 1/(1+x²)² in curvature units. -/
theorem tensor (x c : ℝ) :
    (jet x c).einstein = Jet.block 1 0 0 (-1) (1/(1+x^2)^2) ∧
    (jet x c).speeds = 0 ∧
    gauss (jet x c).spatial (jet x c).speeds = Intrinsic.diagonal 1 0 0 := by
  rw [Jet.tensor,Jet.gauss_eq]
  simp [jet,Jet.speeds,Jet.timeSphere,Jet.round,Jet.radial,Jet.cross,Jet.momentum,Jet.transport]
  constructor
  · congr 1
    simp only [slopeN,bend,div_pow]
    ring
  · funext i
    fin_cases i <;> simp [Intrinsic.diagonal]

def cell : CellData where
  C := Intrinsic.diagonal 1 0 0
  H := 0
  volume := 4*π
  size := by positivity
  gamma := 1
  gravity := one_pos
  vacuum := 0

theorem mass : cell.mass = 4*π := by
  simp [CellData.mass,cell,trace3,gauss,Intrinsic.diagonal,Directional.Axes.cof,Directional.Axes.pack]

def ends (e : ℕ) : Set ℕ := {e,e+1}

theorem belongs (v e : ℕ) : v ∈ ends e ↔ v = e ∨ v = e+1 :=
  Iff.rfl

def layout : Layout where
  foot := ends
  small e := (finite_singleton _).insert e
  localLinks v := by
    refine (finite_lt_nat (v+1)).subset ?_
    intro e he
    obtain h|h := (belongs v e).mp he <;> exact show e < v+1 by omega
  delay e := arc (e+1) - arc e
  pos e := sub_pos.mpr (metric.increasing (show (e:ℝ) < e+1 by linarith))

theorem priced :
    layout.witness (fun i => arc (i:ℝ)) := by
  constructor
  · intro b
    have t : Tendsto (fun i : ℕ => arc i) atTop atTop :=
      far.comp tendsto_natCast_atTop_atTop
    obtain ⟨n,hn⟩ := eventually_atTop.1 (t.eventually (eventually_gt_atTop b))
    exact (finite_lt_nat n).subset (fun i hi => lt_of_not_ge (fun a => (hn _ a).not_ge hi))
  · intro e v hv w hw
    have p : arc (e:ℝ) < arc (e+1) := sub_pos.mp (layout.pos e)
    rcases (belongs v e).mp hv with l|l <;>
      rcases (belongs w e).mp hw with r|r <;> rw [l,r] <;>
      simp only [layout,Nat.cast_add,Nat.cast_one] <;> linarith

theorem covered : layout.covered := layout.test priced

/-- The clock rate assigned to a unit axial cell is the average
over the cell. This definition only uses the metric. -/
def rate (e : ℕ) := ∫ x in (e:ℝ)..e+1, N x

theorem lower_rate (e : ℕ) (b : ℝ) (h : ∀ x ∈ Icc (e:ℝ) (e+1), b ≤ N x) :
    b ≤ rate e := by
  have a : Continuous N := by unfold N;fun_prop
  have k := intervalIntegral.integral_mono_on (μ := MeasureTheory.volume) (show (e:ℝ) ≤ e+1 by linarith)
    (intervalIntegrable_const (c := b)) (a.intervalIntegrable _ _) h
  simpa only [intervalIntegral.integral_const,add_sub_cancel_left,one_smul] using k

theorem lower (e : ℕ) : (e:ℝ) ≤ rate e :=
  lower_rate _ _ (fun x h => h.1.trans (size x))

theorem future (e : ℕ) : 0 < rate e :=
  one_pos.trans_le (lower_rate _ _ (fun x _ => minimum x))

theorem redshift : Tendsto rate atTop atTop :=
  tendsto_atTop_mono lower tendsto_natCast_atTop_atTop

open Pointer.Endpoint (rem)

def T : Ticks where
  stamp i := 2*π*(1-rem i)
  mono := monotone_nat_of_le_succ (fun i => by
    rw [Pointer.Endpoint.next]
    exact mul_le_mul_of_nonneg_left (by linarith [Pointer.Endpoint.pos i]) (by positivity))
  stop := 2*π
  before i := mul_le_of_le_one_right (by positivity) (sub_le_self _ (Pointer.Endpoint.pos i).le)

theorem step (n : ℕ) : T.step n = π*rem n := by
  rw [Ticks.step]
  dsimp only [T]
  rw [Pointer.Endpoint.next]
  ring

theorem length :
    T.length = 2*π ∧ Tendsto T.stamp atTop (𝓝 T.stop) := by
  refine ⟨by simp [T,Ticks.length,Pointer.Endpoint.rem],?_⟩
  have h : Tendsto rem atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  simpa only [T,sub_zero,mul_one] using
    (tendsto_const_nhds (x := 2*π)).mul ((tendsto_const_nhds (x := (1:ℝ))).sub h)

def openAt (n e : ℕ) := 2 ≤ e ∧ n % 2 = e % 2 ∧ 2^n ≤ e

instance (n e : ℕ) : Decidable (openAt n e) := by unfold openAt;infer_instance

theorem many (n m : ℕ) : ∃ e ≥ m, openAt n e := by
  have helper (l : ℕ) : ∃ e ≥ m, 2 ≤ e ∧ n % 2 = e % 2 ∧ l ≤ e :=
    ⟨2*(m+l+1)+n%2,by omega,by omega⟩
  exact helper (2^n)

theorem apart {n e j : ℕ} (h : openAt n e) (a : openAt n j) (w : e ≠ j) :
    Disjoint (ends e) (ends j) := by
  apply Set.disjoint_left.mpr
  intro v p q
  rw [belongs] at p q
  have := h.2.1.symm.trans a.2.1
  omega

theorem period {n e : ℕ} (h : openAt n e) : π ≤ (e:ℝ)*T.step n := by
  rw [step,Pointer.Endpoint.rem,one_div,inv_pow,← mul_assoc,← div_eq_mul_inv,
    le_div_iff₀ (by positivity)]
  have z : (2:ℝ)^n ≤ e := by exact_mod_cast h.2.2
  rw [mul_comm _ π]
  exact mul_le_mul_of_nonneg_left z pi_pos.le

theorem proper {n e : ℕ} (h : openAt n e) : π ≤ rate e*T.step n :=
  (period h).trans (mul_le_mul_of_nonneg_right (lower _) (T.step_nn _))

def path (n e : ℕ) (t : ℝ) := (e:ℝ) + (t-T.stamp n)/T.step n

theorem step_pos (n : ℕ) : 0 < T.step n := by
  rw [step]
  exact mul_pos pi_pos (Pointer.Endpoint.pos n)

theorem speed {n e : ℕ} (h : openAt n e) {t : ℝ} (ht : T.stamp n ≤ t) :
    (T.step n)⁻¹ < N (path n e t) := by
  have r := step_pos n
  have d : (T.step n)⁻¹ < e := by
    rw [inv_eq_one_div,div_lt_iff₀ r]
    exact (show (1:ℝ) < π by linarith [Real.pi_gt_three]).trans_le (period h)
  have v : (e:ℝ) ≤ path n e t := le_add_of_nonneg_right
    (div_nonneg (sub_nonneg.mpr ht) r.le)
  exact d.trans_le (v.trans (size _))

/-- Explicit timelike flight from one endpoint to the other.
Its speed comparison is strict even on the first active bond. -/
theorem flight {n e : ℕ} (h : openAt n e) :
    metric.flight T n e (e+1) := by
  refine ⟨path n e,fun _ => (T.step n)⁻¹,?_,?_,?_⟩
  · simp [path]
  · rw [path,show T.stamp (n+1)-T.stamp n = T.step n from rfl,
      div_self (step_pos n).ne']
  · intro t ht
    constructor
    · simpa only [one_div] using ((((hasDerivAt_id' t).sub_const (T.stamp n)).div_const
        (T.step n)).const_add (e:ℝ)).hasDerivWithinAt (s := Icc _ _)
    · change -(N (path n e t))^2 + 1^2 * (T.step n)⁻¹^2 ≤ 0
      have a := pow_le_pow_left₀ (inv_nonneg.mpr (T.step_nn _)) (speed h ht.1).le 2
      linarith

theorem travel {n e : ℕ} (h : openAt n e) : layout.delay e ≤ T.step n := by
  have a := Cone.time (metric.projected (flight h))
  rw [Real.dist_eq,abs_sub_comm] at a
  exact (le_abs_self _).trans a

theorem vanishing : Tendsto layout.delay atTop (𝓝 0) := by
  have lim : Tendsto (fun i : ℕ => (i:ℝ)⁻¹) atTop (𝓝 0) :=
    tendsto_inv_atTop_zero.comp tendsto_natCast_atTop_atTop
  apply squeeze_zero' (Eventually.of_forall (fun i => (layout.pos i).le)) _ lim
  filter_upwards [eventually_gt_atTop (0:ℕ)] with i hi
  have p : 0 < (i:ℝ) := by exact_mod_cast hi
  have z (x : ℝ) (h : x ∈ Ico (i:ℝ) (i+1)) : ‖1/N x‖ ≤ (i:ℝ)⁻¹ := by
    rw [one_div,Real.norm_of_nonneg (inv_nonneg.mpr (pos x).le)]
    simpa only [one_div] using one_div_le_one_div_of_le p (h.1.trans (size _))
  have a := norm_image_sub_le_of_norm_deriv_le_segment'
    (fun x (_ : x ∈ Icc (i:ℝ) (i+1)) => (slope x).hasDerivWithinAt) z _
      (right_mem_Icc.mpr (show (i:ℝ) ≤ i+1 by linarith))
  rw [add_sub_cancel_left,mul_one,Real.norm_eq_abs] at a
  exact (le_abs_self _).trans a

theorem line {G k : ℝ} (hg : 0 < G) :
    0 < charge G k 1 (spread (Intrinsic.diagonal 1 0 0)) := by
  have a := Intrinsic.lower k 1 (spread_nn (Intrinsic.diagonal 1 0 0))
  exact div_pos ((show 0 < |(1:ℝ)| by norm_num).trans_le a) (by positivity)

open MeasureTheory
open scoped ENNReal

theorem infinite {G : ℝ} (k : ℝ) (hg : 0 < G) :
    bulk (volume : Measure ℝ)
      (fun _ => ENNReal.ofReal (4*π*charge G k 1 (spread (Intrinsic.diagonal 1 0 0)))) = ⊤ := by
  rw [total_const,Real.volume_univ,ENNReal.mul_top]
  exact ENNReal.ofReal_ne_zero_iff.mpr (mul_pos (by positivity) (line hg))

end Cylinder
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Cylinder.pos
#print axioms SymmetryOrder.Controller.Cylinder.size
#print axioms SymmetryOrder.Controller.Cylinder.square
#print axioms SymmetryOrder.Controller.Cylinder.minimum
#print axioms SymmetryOrder.Controller.Cylinder.derivative
#print axioms SymmetryOrder.Controller.Cylinder.exposed
#print axioms SymmetryOrder.Controller.Cylinder.reflected
#print axioms SymmetryOrder.Controller.Cylinder.slope
#print axioms SymmetryOrder.Controller.Cylinder.far
#print axioms SymmetryOrder.Controller.Cylinder.captures
#print axioms SymmetryOrder.Controller.Cylinder.both
#print axioms SymmetryOrder.Controller.Cylinder.gradients
#print axioms SymmetryOrder.Controller.Cylinder.tensor
#print axioms SymmetryOrder.Controller.Cylinder.mass
#print axioms SymmetryOrder.Controller.Cylinder.belongs
#print axioms SymmetryOrder.Controller.Cylinder.priced
#print axioms SymmetryOrder.Controller.Cylinder.covered
#print axioms SymmetryOrder.Controller.Cylinder.lower_rate
#print axioms SymmetryOrder.Controller.Cylinder.lower
#print axioms SymmetryOrder.Controller.Cylinder.future
#print axioms SymmetryOrder.Controller.Cylinder.redshift
#print axioms SymmetryOrder.Controller.Cylinder.step
#print axioms SymmetryOrder.Controller.Cylinder.length
#print axioms SymmetryOrder.Controller.Cylinder.many
#print axioms SymmetryOrder.Controller.Cylinder.apart
#print axioms SymmetryOrder.Controller.Cylinder.period
#print axioms SymmetryOrder.Controller.Cylinder.proper
#print axioms SymmetryOrder.Controller.Cylinder.step_pos
#print axioms SymmetryOrder.Controller.Cylinder.speed
#print axioms SymmetryOrder.Controller.Cylinder.flight
#print axioms SymmetryOrder.Controller.Cylinder.travel
#print axioms SymmetryOrder.Controller.Cylinder.vanishing
#print axioms SymmetryOrder.Controller.Cylinder.line
#print axioms SymmetryOrder.Controller.Cylinder.infinite
