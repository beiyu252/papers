import ExpansionSigns

/-!
# A normalized detector on countably many stations

The weights are probabilities of sampling the stations. They do
not weight the gravitational volume integral. No finite support or
moment hypothesis is made.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

namespace Sampling

def bounded (f : ℕ → ℝ) := ∀ j, 0 ≤ f j ∧ f j ≤ 1

def far (k j : ℕ) := if k ≤ j then (1:ℝ) else 0

theorem binary (k : ℕ) : bounded (far k) := by
  intro j
  unfold far
  split <;> simp

structure Detector where
  w : ℕ → ℝ
  pos : ∀ j, 0 ≤ w j
  total : HasSum w 1

namespace Detector
variable (P : Detector) {f g : ℕ → ℝ}

def mean (f : ℕ → ℝ) := ∑' j, P.w j*f j
def tail (k : ℕ) := P.mean (far k)

theorem exists_sum (a : bounded f) : Summable (fun j => P.w j*f j) := by
  refine Summable.of_nonneg_of_le (fun j => mul_nonneg (P.pos j) (a j).1)
    (fun j => ?_) P.total.summable
  exact mul_le_of_le_one_right (P.pos j) (a j).2

theorem positive (a : bounded f) : 0 ≤ P.mean f :=
  tsum_nonneg fun j => mul_nonneg (P.pos j) (a j).1

theorem compare (a : bounded f) (b : bounded g) (h : ∀ j, f j ≤ g j) :
    P.mean f ≤ P.mean g :=
  (P.exists_sum a).tsum_le_tsum (fun j => mul_le_mul_of_nonneg_left (h j) (P.pos j))
    (P.exists_sum b)

theorem const (c : ℝ) : P.mean (fun _ => c) = c := by
  rw [mean,P.total.summable.tsum_mul_right,P.total.tsum_eq,one_mul]

theorem diff (c : ℝ) (a : bounded f) :
    P.mean (fun j => c-f j) = c-P.mean f := by
  simp only [mean,mul_sub]
  rw [((P.total.summable).mul_right _).tsum_sub (P.exists_sum a),
    P.total.summable.tsum_mul_right,P.total.tsum_eq,one_mul]

theorem truncate (k : ℕ) (a : bounded f) {δ : ℝ} (h : 0 ≤ δ)
    (e : ∀ j < k, f j ≤ δ) : P.mean f ≤ δ+P.tail k := by
  have u := (P.total.summable).mul_right δ
  have v := P.exists_sum (binary k)
  have s : P.mean f ≤ ∑' j, (P.w j * δ + P.w j * far k j) := by
    refine (P.exists_sum a).tsum_le_tsum (fun j => ?_) (u.add v)
    rw [← mul_add]
    apply mul_le_mul_of_nonneg_left _ (P.pos j)
    unfold far
    split
    · linarith [(a j).2]
    · rename_i z
      simpa only [add_zero] using e j (not_le.mp z)
  rw [u.tsum_add v,P.total.summable.tsum_mul_right,P.total.tsum_eq,one_mul] at s
  exact s

theorem normal : Tendsto P.tail atTop (𝓝 0) := by
  have k (n : ℕ) : P.tail n = 1-∑ j ∈ Finset.range n, P.w j := by
    have a := (P.exists_sum (binary n)).sum_add_tsum_nat_add n
    have b := P.total.summable.sum_add_tsum_nat_add n
    have z : ∑ j ∈ Finset.range n, P.w j * far n j = 0 :=
      Finset.sum_eq_zero fun j h => by
        rw [far,if_neg (not_le.mpr (Finset.mem_range.mp h)),mul_zero]
    rw [z,zero_add] at a
    simp only [far,Nat.le_add_left,if_true,mul_one] at a
    rw [P.total.tsum_eq,a,add_comm] at b
    exact eq_sub_iff_add_eq.mpr b
  rw [funext k,← sub_self (1:ℝ)]
  exact tendsto_const_nhds.sub P.total.tendsto_sum_nat

def point (v : ℕ) : Detector where
  w j := if j = v then 1 else 0
  pos j := by split <;> norm_num
  total := hasSum_ite_eq v _

theorem sample (v : ℕ) (f : ℕ → ℝ) : (point v).mean f = f v := by
  simp [mean,point,ite_mul]
  rw [tsum_eq_single v (fun j h => by simp [h]),if_pos rfl]

end Detector
end Sampling

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Sampling.binary
#print axioms SymmetryOrder.Controller.Calibration.Sampling.Detector.exists_sum
#print axioms SymmetryOrder.Controller.Calibration.Sampling.Detector.positive
#print axioms SymmetryOrder.Controller.Calibration.Sampling.Detector.compare
#print axioms SymmetryOrder.Controller.Calibration.Sampling.Detector.const
#print axioms SymmetryOrder.Controller.Calibration.Sampling.Detector.diff
#print axioms SymmetryOrder.Controller.Calibration.Sampling.Detector.truncate
#print axioms SymmetryOrder.Controller.Calibration.Sampling.Detector.normal
#print axioms SymmetryOrder.Controller.Calibration.Sampling.Detector.sample
