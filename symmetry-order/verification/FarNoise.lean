import CylinderArray

/-!
# Normal means, large fluctuations and a vanishing symmetry score

The energy of the individual cell stays fixed. The second moment
of the centered two-output load is unbounded on a family of
spacelike positions running to infinity. This is an actual sequence
of settings on the powered array, with both preparation laws fixed.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Lattice
open SpatialLimit.Shift
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M


open Real Pointer
open Cylinder (T rate openAt)
open scoped Classical

open Network Route
open Directional

def unitOp := Filtered.idOp M
def spot (j : ℕ) : selfAdjoint M := ⟨P j,hermitian j⟩

theorem unity : sq (1:M) = unitOp := by
  apply Subtype.ext
  change star (1:M)*1 = 1
  simp

theorem projector (j : ℕ) : sq (P j) = spot j := by
  apply Subtype.ext
  change star (P j)*P j = P j
  rw [hermitian,idempotent]

theorem resolved_load (j : ℕ) (k d : ℝ) :
    ((probe j k d).arms 0).all = d^2 • unitOp + (4/5*k^2) • spot j := by
  simp only [Arms.all,Arms.load,Source.arms,probe,one_smul,transmitted,sq_scaled,unity,projector]
  module

theorem dark_load : (dark.arms 0).all = (4*π) • unitOp := by
  have a : mix (0:M) 0 = 0 := Subtype.ext (by simp [mix])
  have b : sq (0:M) = 0 := Subtype.ext (by simp [sq])
  simp only [Arms.all,Arms.load,Source.arms,dark,one_smul,mul_zero,a,b,smul_zero,add_zero,
    sq_scaled,unity,sq_sqrt (show 0 ≤ 4*π by positivity)]

def scale (n j : ℕ) := 4/5*(amp n j)^2

theorem price_factor {n j : ℕ} (h : openAt n j) :
    scale n j * share j = 2/5 * drive n j := by
  rw [scale,← count h]
  ring

def center (n j : ℕ) := ((power n j).arms 0).all + (-(4*π)) • unitOp

theorem centered {n j : ℕ} (h : openAt n j) :
    center n j = scale n j • (spot j - share j • unitOp) := by
  have a : power n j = probe j (amp n j) (base n j) := if_pos h
  simp only [center,a,resolved_load,rest h,← price_factor h]
  unfold scale
  module

theorem standby {n j : ℕ} (h : ¬openAt n j) : center n j = 0 := by
  have a : power n j = dark := if_neg h
  rw [center,a,dark_load,neg_smul,add_neg_cancel]

theorem algebra (j : ℕ) (b : ℝ) :
    sq (P j - b • (1:M)) = (1-2*b) • spot j + b^2 • unitOp := by
  apply Subtype.ext
  change star (P j - b • (1:M))*(P j - b • (1:M)) = (1-2*b) • P j + b^2 • (1:M)
  simp only [star_sub,star_smul,star_trivial,star_one,hermitian,sub_mul,mul_sub,
    smul_mul_assoc,mul_smul_comm,one_mul,mul_one,idempotent]
  module

theorem price_def (ω : State M) (Y : selfAdjoint M) :
    moment ω 1 Y = ave ω (sq (Y:M)) := by
  simp [moment,Rate.weight,ave,sq,ω.unit]

def noise (i : Fin 2) (n j : ℕ) := moment (read (prep i)) 1 (center n j)

theorem variance (i : Fin 2) {n j : ℕ} (h : openAt n j) :
    noise i n j = scale n j^2 * (share j*(1-share j)) := by
  rw [noise,price_def,centered h]
  change ave _ (sq (scale n j • (P j-share j • (1:M)))) = _
  rw [sq_scaled,ave_mul,algebra,ave_add,ave_mul,ave_mul]
  have a : ave (read (prep i)) (spot j) = share j := portion i h.1
  have b : ave (read (prep i)) unitOp = 1 := (read (prep i)).unit
  rw [a,b]
  ring

theorem balance (i : Fin 2) {n j : ℕ} (h : openAt n j) :
    noise i n j * share j = (2/5*drive n j)^2 * (1-share j) := by
  rw [variance i h,← price_factor h]
  ring

theorem off (i : Fin 2) {n j : ℕ} (h : ¬openAt n j) : noise i n j = 0 := by
  rw [noise,standby h]
  simp [moment]

/-- A sequence of different cells. No unbounded record is needed at
any fixed cell, which is the reason the local theorem still applies. -/
def stage (m : ℕ) := 2*m+2
def site (m : ℕ) := 2 ^ stage m

theorem flash (m : ℕ) : openAt (stage m) (site m) := by
  have a : site m = 2 * 2 ^ (2*m+1) := by unfold site stage; rw [pow_succ']
  have b : 0 < 2 ^ (2*m+1) := by positivity
  refine ⟨by omega,?_,le_rfl⟩
  rw [a,stage]
  omega

theorem later : Tendsto stage atTop atTop :=
  tendsto_atTop_mono (f := id) (fun m => show m ≤ 2*m+2 by omega) tendsto_id

theorem further : Tendsto site atTop atTop :=
  tendsto_atTop_mono (f := stage) (fun m => (Nat.lt_two_pow_self (n := stage m)).le) later

theorem upper (j : ℕ) : rate j ≤ (j:ℝ)+2 := by
  have a : Continuous Cylinder.N := by unfold Cylinder.N;fun_prop
  have k := intervalIntegral.integral_mono_on (μ := MeasureTheory.volume)
    (show (j:ℝ) ≤ j+1 by linarith) (a.intervalIntegrable _ _)
    (intervalIntegrable_const (c := (j:ℝ)+2)) (fun x h => by
      have v : 0 ≤ x := le_trans (Nat.cast_nonneg _) h.1
      have w : Cylinder.N x ≤ x+1 := by
        nlinarith [Cylinder.square x,Cylinder.pos x]
      linarith [h.2])
  simpa only [intervalIntegral.integral_const,add_sub_cancel_left,one_smul] using k

theorem intense (m : ℕ) : 1/4 ≤ drive (stage m) (site m) := by
  have h : (2:ℝ) ≤ site m := by exact_mod_cast (flash m).1
  have z := upper (site m)
  have b : drive (stage m) (site m)*rate (site m) = (site m:ℝ)/2 := by
    have b : freq (stage m) (site m) = drive (stage m) (site m) := if_pos (flash m)
    rw [← b,← frequency 0,redshift _ (flash m)]
    simp only [site,Nat.cast_pow,Nat.cast_ofNat]
  apply le_of_mul_le_mul_right _ (Cylinder.future (site m))
  linarith

theorem thinning : Tendsto (fun m => share (site m)) atTop (𝓝 0) := by
  have t : Tendsto (fun m => site m - 2) atTop atTop := by
    apply tendsto_atTop.2
    intro b
    filter_upwards [further.eventually (eventually_ge_atTop (b+2))] with m hm
    omega
  have s : Tendsto (fun m => (1/2:ℂ)^(site m-2)) atTop (𝓝 0) :=
    (tendsto_pow_atTop_nhds_zero_of_norm_lt_one (by norm_num : ‖(1/2:ℂ)‖ < 1)).comp t
  have u : Tendsto (fun m => ⟪e (site m),(Z:H)⟫_ℂ) atTop (𝓝 0) := by
    have g := s.const_mul (‖tail‖:ℂ)⁻¹
    rw [mul_zero] at g
    apply g.congr'
    apply Eventually.of_forall
    intro m
    exact ((congrArg (fun v => ⟪e v,(Z:H)⟫_ℂ) (Nat.sub_add_cancel (flash m).1)).symm.trans
      (local_value _)).symm
  simpa only [share,mul_zero,norm_zero,zero_pow (by decide : 2 ≠ 0)] using
    ((u.const_mul half).norm.pow 2)

theorem explosion (i : Fin 2) :
    Tendsto (fun m => noise i (stage m) (site m)) atTop atTop := by
  apply tendsto_atTop.2
  intro c
  have h := thinning.const_mul c
  rw [mul_zero] at h
  filter_upwards [h.eventually (gt_mem_nhds (show (0:ℝ) < 1/200 by norm_num)),
    thinning.eventually (gt_mem_nhds (show (0:ℝ) < 1/2 by norm_num))] with m hc hs
  apply le_of_mul_le_mul_right _ (funded (flash m).1)
  rw [balance i (flash m)]
  have d : (1/10:ℝ) ≤ 2/5*drive (stage m) (site m) := by linarith only [intense m]
  apply le_trans (le_of_lt hc)
  apply le_trans _ (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by norm_num) d 2)
    (by linarith only [hs] : 0 ≤ 1-share (site m)))
  linarith only [hs]

/-- The diagnostic uses the total two-output load and subtracts the
same 4π at each cell. It does not switch off an arm or use a divergent gain. -/
def detector (i : Fin 2) (n j : ℕ) := meter i n j (-(4*π)) 1
def incoming (i : Fin 2) := restrictState (read (prep i)) (limit i).pull

def trial (i : Fin 2) := ClosedChannel.experiment (limit i).pull (read (prep 0)) (read (prep 1))

def sym (i : Fin 2) (n j : ℕ) :=
  Joint.S (incoming i) (detector i n j).probe (trial i) (-(4*π)) 1

def ord (i : Fin 2) (n j : ℕ) :=
  Joint.O (incoming i) (detector i n j).probe (trial i) (-(4*π)) 1

theorem split (i : Fin 2) (n j : ℕ) :
    sym i n j + ord i n j = 3/8 := by
  have h : Function.Bijective (limit i).pull := (recovered i).1
  exact (ClosedChannel.value _ h (read (prep 0)) (read (prep 1)) (read (prep i))
    (detector i n j).probe (-(4*π)) 1).trans index

theorem recorded (i : Fin 2) (n j : ℕ) :
    (detector i n j).probe =
      (⟨0,((power n j).arms 0).all,0,le_rfl⟩ : Joint.Channel M) := by
  have a (Q : Meter M (Fin 2)) :
      Q.load (power n j) 0 (fun _ => 1) = ((power n j).arms 0).all := by
    simp only [Meter.load,one_smul,Meter.sum_channels]
  let Q := (trials (read (prep i)) n j).read
  exact congrArg (fun z => (⟨0,z,0,le_rfl⟩ : Joint.Channel M)) (a Q)

theorem cost (i : Fin 2) (n j : ℕ) :
    Joint.price (incoming i) (detector i n j).probe (-(4*π)) 1 = noise i n j := by
  rw [recorded,Joint.price]
  simp only [one_smul,zero_add,add_zero]
  change moment (incoming i) 1 (center n j) = _
  rw [noise,price_def,price_def]
  exact terminal i i _

theorem readout (i : Fin 2) (n j : ℕ) :
    sym i n j = (3/8)/(1+noise i n j) := by
  have p : (trial i).I = 3/8 :=
    (ClosedChannel.index _ (recovered i).1 (read (prep 0)) (read (prep 1))).trans index
  rw [sym,(Joint.formulas _ _ _ _ _).1,p,cost]

theorem quiet (i : Fin 2) {n j : ℕ} (h : ¬openAt n j) :
    sym i n j = 3/8 ∧ ord i n j = 0 := by
  have a := readout i n j
  rw [off i h,add_zero,div_one] at a
  exact ⟨a,by linarith only [split i n j,a]⟩

theorem each_cell (i : Fin 2) (j : ℕ) :
    ∀ᶠ n in atTop, sym i n j = 3/8 ∧ ord i n j = 0 := by
  filter_upwards [eventually_ge_atTop j] with n hn
  apply quiet
  intro h
  exact (Nat.lt_two_pow_self (n := n)).not_ge (h.2.2.trans hn)

theorem flash_limit (i : Fin 2) :
    Tendsto (fun m => sym i (stage m) (site m)) atTop (𝓝 0) ∧
    Tendsto (fun m => ord i (stage m) (site m)) atTop (𝓝 (3/8)) := by
  have a : Tendsto (fun m => sym i (stage m) (site m)) atTop (𝓝 0) := by
    have d : Tendsto (fun m => 1+noise i (stage m) (site m)) atTop atTop :=
      tendsto_atTop_mono (fun m => le_add_of_nonneg_left zero_le_one) (explosion i)
    simp_rw [readout,div_eq_mul_inv (3/8:ℝ)]
    simpa only [mul_zero] using (tendsto_inv_atTop_zero.comp d).const_mul (3/8:ℝ)
  refine ⟨a,?_⟩
  have d := tendsto_const_nhds (x := 3/8) |>.sub a
  rw [sub_zero] at d
  exact d.congr' (Eventually.of_forall fun m => sub_eq_of_eq_add
    (by rw [add_comm,split]))

theorem nonuniform (i : Fin 2) :
    ¬ ∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, ∀ j, |sym i n j - 3/8| < ε := by
  intro u
  obtain ⟨m,b,c⟩ := ((later.eventually (u (1/8) (by norm_num))).and
    ((flash_limit i).1.eventually (gt_mem_nhds (by norm_num : (0:ℝ) < 1/8)))).exists
  linarith only [(abs_lt.mp (b (site m))).1,c]

end Lattice
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Lattice.unity
#print axioms SymmetryOrder.Controller.Lattice.projector
#print axioms SymmetryOrder.Controller.Lattice.resolved_load
#print axioms SymmetryOrder.Controller.Lattice.dark_load
#print axioms SymmetryOrder.Controller.Lattice.price_factor
#print axioms SymmetryOrder.Controller.Lattice.centered
#print axioms SymmetryOrder.Controller.Lattice.standby
#print axioms SymmetryOrder.Controller.Lattice.algebra
#print axioms SymmetryOrder.Controller.Lattice.price_def
#print axioms SymmetryOrder.Controller.Lattice.variance
#print axioms SymmetryOrder.Controller.Lattice.balance
#print axioms SymmetryOrder.Controller.Lattice.off
#print axioms SymmetryOrder.Controller.Lattice.flash
#print axioms SymmetryOrder.Controller.Lattice.later
#print axioms SymmetryOrder.Controller.Lattice.further
#print axioms SymmetryOrder.Controller.Lattice.upper
#print axioms SymmetryOrder.Controller.Lattice.intense
#print axioms SymmetryOrder.Controller.Lattice.thinning
#print axioms SymmetryOrder.Controller.Lattice.explosion
#print axioms SymmetryOrder.Controller.Lattice.split
#print axioms SymmetryOrder.Controller.Lattice.recorded
#print axioms SymmetryOrder.Controller.Lattice.cost
#print axioms SymmetryOrder.Controller.Lattice.readout
#print axioms SymmetryOrder.Controller.Lattice.quiet
#print axioms SymmetryOrder.Controller.Lattice.each_cell
#print axioms SymmetryOrder.Controller.Lattice.flash_limit
#print axioms SymmetryOrder.Controller.Lattice.nonuniform
