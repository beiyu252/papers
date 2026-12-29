import LatticePair

/-!
# Powered parallel contacts on a curved cylinder

Both preparations feed exactly the same active and inactive cells.
The two pointer channels on each driven link resolve a sharp charge
at zero clock reserve. Dark alternatives are assigned the continuation
of the calibrated single-arm statistics.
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

def probe (j : ℕ) (k d : ℝ) : Source M :=
  ⟨d • (1:M),(-k) • P j,k • P j,B j,self j,invol j⟩

theorem projection_read (i : Fin 2) {j : ℕ} (h : 2 ≤ j) :
    ave (read (prep i)) (sq (P j)) = share j := by
  simp only [ave,sq,hermitian,idempotent,portion i h]

theorem projection_phase (j : ℕ) (k : ℝ) :
    mix ((-k) • P j) (k • P j) = (-2*k^2) • sq (P j) := by
  apply Subtype.ext
  change star ((-k) • P j) * (k • P j) + star (k • P j)*((-k) • P j) =
    (-2*k^2) • (star (P j) * P j)
  simp only [star_smul,star_trivial,hermitian,smul_mul_assoc,mul_smul_comm,smul_smul]
  module

theorem transmitted (j : ℕ) (k : ℝ) :
    mix ((-k) • P j) (B j * (k • P j)) = (-6/5*k^2) • sq (P j) := by
  apply Subtype.ext
  change star ((-k) • P j) * (B j * (k • P j)) + star (B j * (k • P j))*((-k) • P j) =
    (-6/5*k^2) • (star (P j)*P j)
  simp only [star_mul,star_smul,star_trivial,hermitian,self,smul_mul_assoc,mul_smul_comm,
    ← mul_assoc,idempotent,overlap,smul_smul]
  module

theorem evaluate (i : Fin 2) {j : ℕ} (h : 2 ≤ j) (k d : ℝ) :
    (probe j k d).actual (read (prep i)) 0 = d^2 + 4/5*k^2*share j ∧
    (probe j k d).split (read (prep i)) 0 = 2*k^2*share j := by
  rw [Source.expand,Source.measured]
  simp only [probe,Source.sq_scalar]
  simp only [sq_scaled,transmitted,projection_phase,ave_mul,
    projection_read i h]
  constructor <;> ring

def firstArm : Law (Fin 2) where
  p i := if i = 0 then 1 else 0
  nn _ := by split <;> norm_num
  total := by rw [Fin.sum_univ_two]; norm_num

def secondArm : Law (Fin 2) where
  p i := if i = 0 then 9/25 else 16/25
  nn _ := by split <;> norm_num
  total := by rw [Fin.sum_univ_two]; norm_num

theorem gap : firstArm.gap secondArm = 2/5 := by
  have a : √(9/25:ℝ) = 3/5 := by
    rw [show (9/25:ℝ) = (3/5:ℝ)^2 by norm_num,Real.sqrt_sq (by norm_num)]
  rw [Law.gap,Law.affinity,Fin.sum_univ_two]
  norm_num [firstArm,secondArm,a]

theorem live : firstArm.p ≠ secondArm.p :=
  (firstArm.positive _).mp (by rw [gap];norm_num)

def binary (j : ℕ) : Meter M (Fin 2) where
  z i := if i = 0 then P j else 1-P j
  complete := by
    rw [Fin.sum_univ_two]
    simp [hermitian,sub_mul,mul_sub,idempotent]

theorem binary_read (ω : State M) (j : ℕ) (x : M) (p : Law (Fin 2))
    (h : ave ω (sq (P j*x)) = ave ω (sq x)*p.p 0) (i : Fin 2) :
    ave ω (sq ((binary j).z i*x)) = ave ω (sq x)*p.p i := by
  have a := congrArg (ave ω) ((binary j).totals x)
  have b := p.total
  rw [sum_ave,Fin.sum_univ_two] at a
  rw [Fin.sum_univ_two] at b
  change ave ω (sq (P j*x)) + _ = _ at a
  fin_cases i
  · exact h
  · rw [h] at a
    change ave ω (sq ((binary j).z 1*x)) = ave ω (sq x)*p.p 1
    rw [show p.p (1:Fin 2) = 1 - p.p 0 by linarith]
    linarith

def measured (ω : State M) (j : ℕ) (k d : ℝ) :
    Trials (probe j k d) ω firstArm secondArm where
  read := binary j
  left := binary_read ω j _ _ (by
    change ave ω (sq (P j*((-k) • P j))) = _ * 1
    rw [mul_smul_comm,idempotent,mul_one]
    rfl)
  right i := by
    rw [← (probe j k d).norm_clock]
    apply binary_read
    change ave ω (sq (P j*(B j*(k • P j)))) =
      ave ω (sq (B j*(k • P j)))*(9/25)
    have a : sq (B j*(k • P j)) = sq (k • P j) := (probe j k d).norm_clock
    rw [a,mul_smul_comm,mul_smul_comm,← mul_assoc,overlap,smul_comm k,
      sq_scaled,ave_mul]
    ring

def duration (n j : ℕ) := rate j*T.step n
def drive (n j : ℕ) := π/(2*duration n j)

theorem duration_pos (n j : ℕ) : 0 < duration n j :=
  mul_pos (Cylinder.future _) (Cylinder.step_pos _)

theorem drive_pos (n j : ℕ) : 0 < drive n j := by
  unfold drive
  have := duration_pos n j
  positivity

theorem drive_le {n j : ℕ} (h : openAt n j) : drive n j ≤ 1/2 := by
  have b := duration_pos n j
  rw [drive,div_le_iff₀ (by positivity)]
  exact (Cylinder.proper h).trans_eq (by unfold duration;ring)

def amp (n j : ℕ) := √(drive n j/(2*share j))
def base (n j : ℕ) := √(4*π - 2/5*drive n j)

theorem count {n j : ℕ} (h : openAt n j) :
    2*(amp n j)^2*share j = drive n j := by
  have s := funded h.1
  have d := drive_pos n j
  rw [amp,sq_sqrt (by positivity)]
  field_simp

theorem rest {n j : ℕ} (h : openAt n j) :
    (base n j)^2 = 4*π-2/5*drive n j := by
  rw [base,sq_sqrt (by linarith [drive_le h,pi_gt_three])]

def dark : Source M :=
  ⟨√(4*π) • (1:M),0,0,1,star_one _,one_mul _⟩

theorem no_light (ω : State M) :
    dark.actual ω 0 = 4*π ∧ dark.split ω 0 = 0 := by
  rw [Source.contact,Source.measured]
  have a : mix (0:M) 0 = 0 := Subtype.ext (by simp [mix])
  have b : sq (0:M) = 0 := Subtype.ext (by simp [sq])
  simp only [dark,mul_zero,add_zero,a,b,smul_zero,Source.sq_scalar]
  rw [sq_sqrt (show 0 ≤ 4*π by positivity)]
  simp [ave]

def active (n j : ℕ) := probe j (amp n j) (base n j)
def power (n j : ℕ) := if openAt n j then active n j else dark
def freq (n j : ℕ) := if openAt n j then drive n j else 0

theorem normal (i : Fin 2) (n j : ℕ) :
    (power n j).actual (read (prep i)) 0 = 4*π ∧
    (power n j).split (read (prep i)) 0 = freq n j := by
  unfold power freq
  split
  next h =>
    unfold active
    rw [(evaluate i h.1 _ _).1,(evaluate i h.1 _ _).2,rest h,count h]
    exact ⟨by linarith [count h],rfl⟩
  next => exact no_light _

def pulse (i : Fin 2) (n j : ℕ) : Contact M 0 where
  source := power n j
  state := read (prep i)
  cell := Cylinder.cell
  normal := (normal i n j).1.trans Cylinder.mass.symm
  port := 0
  h := duration n j
  duration := (duration_pos n j).le

def trials (ω : State M) (n j : ℕ) : Trials (power n j) ω firstArm secondArm := by
  unfold power
  split
  · exact measured _ _ _ _
  · have a : sq (0:M) = 0 := Subtype.ext (by simp [sq])
    refine ⟨binary j,?_,?_⟩ <;> intro r <;> simp only [dark,mul_zero,a] <;> simp [ave]

def log (i : Fin 2) (j : ℕ) : Log T (fun n => pulse i n j) where
  n := 2
  left _ := firstArm
  right _ := secondArm
  measured n := trials (read (prep i)) n j
  first _ := continuousOn_const
  second _ := continuousOn_const
  live _ _ _ := live

theorem frequency (i : Fin 2) (n j : ℕ) :
    (pulse i n j).frequency = freq n j :=
  ((pulse i n j).zero_input rfl).trans (normal i n j).2

theorem saturated (i : Fin 2) (n j : ℕ) :
    ave (read (prep i)) (sq (power n j).d) +
      firstArm.gap secondArm * |(pulse i n j).frequency| = Cylinder.cell.mass := by
  rw [frequency,Cylinder.mass,gap]
  unfold power freq
  split
  next h =>
    change ave _ (sq (base n j • (1:M))) + _ = _
    rw [Source.sq_scalar,rest h,abs_of_pos (drive_pos n j)]
    ring
  next =>
    change ave _ (sq (√(4*π) • (1:M))) + _ = _
    rw [Source.sq_scalar,sq_sqrt (by positivity),abs_zero,mul_zero,add_zero]

theorem idle (i : Fin 2) {n j : ℕ} (h : ¬openAt n j) (x : M) :
    star (pulse i n j).pulse * x * (pulse i n j).pulse = x := by
  rw [Contact.read_pulse,Turn.read,Contact.signed,frequency,freq,if_neg h,zero_mul]
  simp [ClosedChannel.Pulse.gate]

theorem exact_angle (i : Fin 2) {n j : ℕ} (h : openAt n j) :
    (pulse i n j).frequency * (pulse i n j).h = π/2 := by
  rw [frequency,freq,if_pos h]
  change π/(2*duration n j)*duration n j = _
  have := duration_pos n j
  field_simp

theorem gate (i : Fin 2) {n j : ℕ} (h : openAt n j) (x : M) :
    star (pulse i n j).pulse * x * (pulse i n j).pulse = B j*x*B j := by
  rw [Contact.read_pulse,Turn.read,Contact.signed,exact_angle i h]
  have s : (pulse i n j).source.B = B j := by
    change (power n j).B = _
    rw [power,if_pos h]
    rfl
  rw [s]
  simp [ClosedChannel.Pulse.gate,self,star_smul,smul_smul]

theorem moved {j : ℕ} (h : 2 ≤ j) :
    B j * P j * B j ≠ P j := by
  intro a
  have comm : B j * P j = P j * B j :=
    (show B j*P j = B j*P j*B j*B j by rw [mul_assoc _ (B j) (B j),invol,mul_one]).trans
      (congrArg (fun y => y * B j) a)
  have b : B j * P j = (3/5:ℝ) • P j :=
    (show B j*P j = P j*B j*P j by rw [← comm,mul_assoc,idempotent]).trans (overlap j)
  have c : P j = (3/5:ℝ) • ((3/5:ℝ) • P j) := by
    calc
      _ = B j*(B j*P j) := by rw [← mul_assoc,invol,one_mul]
      _ = _ := by rw [b,mul_smul_comm,b]
  rw [smul_smul] at c
  have d := congrArg (read (prep 0)).ev c
  rw [scale_sa (read (prep 0)) (hermitian j) _,portion 0 h] at d
  exact (show ∀ z : ℝ, 0 < z → z ≠ 3/5*(3/5)*z from by
    intro z a0 b0; linarith only [a0,b0]) _ (funded h) d

theorem reflected (i : Fin 2) {j : ℕ} (h : 2 ≤ j) (x : M) :
    (read (prep i)).ev (B j*x*B j) = (read (prep i)).ev x := by
  have a : star (mirror j) = mirror j := congrArg (fun y : M => (y:Op)) (self j)
  change (⟪(prep i:H),((mirror j*(x:Op))*mirror j) (prep i)⟫_ℂ).re =
    (⟪(prep i:H),(x:Op) (prep i)⟫_ℂ).re
  rw [ContinuousLinearMap.mul_apply,ContinuousLinearMap.mul_apply,fixed i h,
    ← a,Intrinsic.Exchange.move,fixed i h]

theorem unchanged (i a : Fin 2) (n j : ℕ) (x : M) :
    (read (prep i)).ev (star (pulse a n j).pulse * x * (pulse a n j).pulse) =
      (read (prep i)).ev x := by
  by_cases h : openAt n j
  · rw [gate a h,reflected i h.1]
  · rw [idle a h]

end Lattice
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Lattice.projection_read
#print axioms SymmetryOrder.Controller.Lattice.projection_phase
#print axioms SymmetryOrder.Controller.Lattice.transmitted
#print axioms SymmetryOrder.Controller.Lattice.evaluate
#print axioms SymmetryOrder.Controller.Lattice.gap
#print axioms SymmetryOrder.Controller.Lattice.live
#print axioms SymmetryOrder.Controller.Lattice.binary_read
#print axioms SymmetryOrder.Controller.Lattice.duration_pos
#print axioms SymmetryOrder.Controller.Lattice.drive_pos
#print axioms SymmetryOrder.Controller.Lattice.drive_le
#print axioms SymmetryOrder.Controller.Lattice.count
#print axioms SymmetryOrder.Controller.Lattice.rest
#print axioms SymmetryOrder.Controller.Lattice.no_light
#print axioms SymmetryOrder.Controller.Lattice.normal
#print axioms SymmetryOrder.Controller.Lattice.frequency
#print axioms SymmetryOrder.Controller.Lattice.saturated
#print axioms SymmetryOrder.Controller.Lattice.idle
#print axioms SymmetryOrder.Controller.Lattice.exact_angle
#print axioms SymmetryOrder.Controller.Lattice.gate
#print axioms SymmetryOrder.Controller.Lattice.moved
#print axioms SymmetryOrder.Controller.Lattice.reflected
#print axioms SymmetryOrder.Controller.Lattice.unchanged
