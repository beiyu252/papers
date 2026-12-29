import CausalCylinder

/-!
# Local scores and paired preparations on an infinite chain

The single-excitation algebra is the unitization of the norm closure
of finite matrices. A two-dimensional reflection at each link is
chosen to preserve a decaying tail common to both preparations.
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


def units (K : Set ℕ) : Set Op := {x | ∃ i ∈ K, ∃ j ∈ K, x = mat i j}
def block (K : Set ℕ) := StarAlgebra.adjoin ℂ (units K)

theorem single {K : Set ℕ} {i j : ℕ} (a : i ∈ K) (b : j ∈ K) :
    mat i j ∈ block K := StarAlgebra.subset_adjoin _ _ ⟨i,a,j,b,rfl⟩

theorem more : Monotone block := by
  intro S U h
  apply StarAlgebra.adjoin_mono
  rintro _ ⟨i,a,j,b,rfl⟩
  exact ⟨i,h a,j,h b,rfl⟩

theorem finite_matrix (x : Op) (h : x ∈ D) : ∃ K : Set ℕ, K.Finite ∧ x ∈ block K := by
  refine StarAlgebra.adjoin_induction (p := fun y _ => ∃ K : Set ℕ, K.Finite ∧ y ∈ block K)
    ?_ ?_ ?_ ?_ ?_ h
  · rintro _ ⟨i,j,rfl⟩
    exact ⟨{i,j},(finite_singleton j).insert i,single (by simp) (by simp)⟩
  · intro r
    exact ⟨∅,finite_empty,(block ∅).algebraMap_mem r⟩
  · rintro _ _ _ _ ⟨K,u,a⟩ ⟨L,v,b⟩
    exact ⟨_,u.union v,add_mem (more subset_union_left a) (more subset_union_right b)⟩
  · rintro _ _ _ _ ⟨K,u,a⟩ ⟨L,v,b⟩
    exact ⟨_,u.union v,mul_mem (more subset_union_left a) (more subset_union_right b)⟩
  · rintro _ _ ⟨K,u,a⟩
    exact ⟨K,u,star_mem a⟩

theorem product_zero (i j k l : ℕ) (h : j ≠ k) : mat i j * mat k l = 0 := by
  apply ContinuousLinearMap.ext
  intro x
  simp [ContinuousLinearMap.mul_apply,mat,ket_apply,orth,h]

theorem disjoint {S T : Set ℕ} (u : Disjoint S T) :
    block S ≤ StarSubalgebra.centralizer ℂ (units T) := by
  apply StarAlgebra.adjoin_le
  rintro _ ⟨i,hi,j,hj,rfl⟩
  apply (StarSubalgebra.mem_centralizer_iff ℂ).mpr
  rintro _ ⟨a,ha,b,hb,rfl⟩
  have k (v w : ℕ) (hv : v ∈ S) (hw : w ∈ T) : v ≠ w :=
    fun e => Set.disjoint_left.mp u hv (e.symm ▸ hw)
  rw [show star (mat a b) = mat b a from adjoint _ _,
    product_zero _ _ _ _ (k _ _ hi hb).symm,product_zero _ _ _ _ (k _ _ hj ha),
    product_zero _ _ _ _ (k _ _ hi ha).symm,product_zero _ _ _ _ (k _ _ hj hb)]
  exact ⟨rfl,rfl⟩

theorem compatible {S T : Set ℕ} (p : Disjoint S T)
    {x y : Op} (hx : x ∈ block S) (hy : y ∈ block T) : Commute x y := by
  have e : block T ≤ StarSubalgebra.centralizer ℂ (block S : Set Op) := by
    apply StarAlgebra.adjoin_le
    intro z hz
    apply (StarSubalgebra.mem_centralizer_iff ℂ).mpr
    intro b hb
    have c (v : Op) (hv : v ∈ block S) : v*z = z*v :=
      (((StarSubalgebra.mem_centralizer_iff ℂ).mp (disjoint p hv)) _ hz).1.symm
    exact ⟨c _ hb,c _ (star_mem hb)⟩
  exact (((StarSubalgebra.mem_centralizer_iff ℂ).mp (e hy)) _ hx).1

def net : Network.Local M where
  atSites K := (block K).comap M.subtype
  isotony _ _ h _ p := more h p
  separate h := by
    intro x y hx hy
    exact Subtype.ext (compatible h hx hy).eq
  probes := by
    apply Shift.dense.mono
    exact fun x hx => finite_matrix x hx

def unit (i j : ℕ) : M := ⟨mat i j,D.le_topologicalClosure (entry i j)⟩

def P (i : ℕ) := unit i i

theorem adj (i j : ℕ) : star (unit i j) = unit j i := Subtype.ext (adjoint _ _)

theorem hermitian (i : ℕ) : star (P i) = P i := adj i i

theorem idempotent (i : ℕ) : P i * P i = P i := by
  apply Subtype.ext
  change mat i i * mat i i = mat i i
  apply ContinuousLinearMap.ext
  intro x
  simp [ContinuousLinearMap.mul_apply,mat,ket_apply,orth]

def vector (j : ℕ) := e j - (2:ℂ) • e (j+1)

def mirror (j : ℕ) := 1 - (2/5:ℂ) • ket (vector j) (vector j)

theorem length_sq (j : ℕ) : ⟪vector j,vector j⟫_ℂ = 5 := by
  simp [vector,inner_sub_left,inner_sub_right,inner_smul_left,inner_smul_right,orth,map_ofNat]
  ring

theorem expansion (j : ℕ) :
    ket (vector j) (vector j) =
      mat j j - (2:ℂ) • mat j (j+1) - (2:ℂ) • mat (j+1) j +
        (4:ℂ) • mat (j+1) (j+1) := by
  apply ContinuousLinearMap.ext
  intro x
  simp only [vector,mat,ket_apply,ContinuousLinearMap.add_apply,ContinuousLinearMap.sub_apply,
    ContinuousLinearMap.smul_apply,inner_sub_left,inner_smul_left,map_ofNat]
  module

theorem supported (j : ℕ) : mirror j ∈ block (Cylinder.ends j) := by
  let K := Cylinder.ends j
  have p : j ∈ K := Or.inl rfl
  have q : j+1 ∈ K := Or.inr rfl
  rw [mirror,expansion]
  exact sub_mem (one_mem _) ((block K).smul_mem
    (add_mem (sub_mem (sub_mem (single p p) ((block K).smul_mem (single p q) _))
      ((block K).smul_mem (single q p) _)) ((block K).smul_mem (single q q) _)) _)

theorem inD (K : Set ℕ) : block K ≤ D := by
  apply StarAlgebra.adjoin_mono
  rintro _ ⟨i,_,j,_,rfl⟩
  exact ⟨i,j,rfl⟩

def B (j : ℕ) : M := ⟨mirror j,D.le_topologicalClosure (inD _ (supported j))⟩

theorem location (j : ℕ) : B j ∈ net.atSites (Cylinder.ends j) := supported j

theorem self (j : ℕ) : star (B j) = B j := by
  apply Subtype.ext
  change star (mirror j) = mirror j
  simp [mirror,adjoint]

theorem image (j : ℕ) (x : H) :
    mirror j x = x - (2/5:ℂ) • ⟪vector j,x⟫_ℂ • vector j := rfl

theorem invol (j : ℕ) : B j * B j = 1 := by
  apply Subtype.ext
  change mirror j * mirror j = 1
  apply ContinuousLinearMap.ext
  intro x
  rw [ContinuousLinearMap.mul_apply,image,image,inner_sub_right,inner_smul_right,
    inner_smul_right,length_sq,ContinuousLinearMap.one_apply]
  module

theorem sends (j : ℕ) :
    mirror j (e j) = (3/5:ℂ) • e j + (4/5:ℂ) • e (j+1) := by
  rw [image]
  simp [vector,inner_sub_left,inner_smul_left,orth]
  module

theorem overlap (j : ℕ) : P j * B j * P j = (3/5:ℝ) • P j := by
  apply Subtype.ext
  change mat j j * mirror j * mat j j = (3/5:ℝ) • mat j j
  apply ContinuousLinearMap.ext
  intro x
  simp only [ContinuousLinearMap.mul_apply,mat,ket_apply,map_smul,sends,
    ContinuousLinearMap.smul_apply,inner_smul_right,inner_add_right]
  rw [← Complex.coe_smul,Complex.ofReal_div,Complex.ofReal_ofNat,Complex.ofReal_ofNat]
  simp [orth]
  module

/-- A square-summable common component, with no support at the
first two basis vectors. The normalization constant is not fitted. -/
def term (n : ℕ) := (1/2:ℂ)^n • e (n+2)
def tail : H := ∑' n, term n

theorem series : Summable term := by
  apply Summable.of_norm
  have h : 0 ≤ (1/2:ℝ) := by norm_num
  simpa only [term,norm_smul,norm_e,mul_one,norm_pow,norm_div,norm_one,Complex.norm_ofNat]
    using summable_geometric_of_lt_one h (by norm_num)

theorem sample (i : ℕ) :
    ⟪e i,tail⟫_ℂ = ∑' n, ((1/2:ℂ)^n * if i = n+2 then (1:ℂ) else 0) := by
  have h := (innerSL ℂ (e i)).map_tsum series
  change ⟪e i,tail⟫_ℂ = ∑' n, ⟪e i,term n⟫_ℂ at h
  simp only [term,inner_smul_right,orth] at h
  exact h

theorem first {i : ℕ} (hi : i < 2) : ⟪e i,tail⟫_ℂ = 0 := by
  rw [sample]
  simp [show ∀ n : ℕ, i ≠ n+2 from fun n => by omega]

theorem values (i : ℕ) : ⟪e (i+2),tail⟫_ℂ = (1/2:ℂ)^i := by
  rw [sample,tsum_eq_single i]
  · simp
  · intro j h
    rw [if_neg (show i+2 ≠ j+2 by omega),mul_zero]

theorem exists_tail : tail ≠ 0 := by
  intro h
  have a := values 0
  rw [h,inner_zero_right,pow_zero] at a
  exact zero_ne_one a

abbrev StateVector := Intrinsic.Exchange.Ray H

def Z : StateVector :=
  ⟨(‖tail‖:ℂ)⁻¹ • tail,norm_smul_inv_norm (𝕜 := ℂ) exists_tail⟩

theorem no_mark {i : ℕ} (h : i < 2) : ⟪e i,(Z:H)⟫_ℂ = 0 := by
  simp only [Z,inner_smul_right,first h,mul_zero]

theorem local_value (j : ℕ) :
    ⟪e (j+2),(Z:H)⟫_ℂ = (‖tail‖:ℂ)⁻¹ * (1/2:ℂ)^j := by
  simp only [Z,inner_smul_right,values]

theorem geometric {j : ℕ} (h : 2 ≤ j) :
    ⟪vector j,(Z:H)⟫_ℂ = 0 ∧ ⟪e j,(Z:H)⟫_ℂ ≠ 0 := by
  obtain ⟨n,rfl⟩ : ∃ n, j = n+2 := ⟨j-2,by omega⟩
  rw [vector,inner_sub_left,inner_smul_left,map_ofNat,
    show n+2+1 = n+1+2 by omega,local_value,local_value,pow_succ]
  have a : (‖tail‖:ℂ) ≠ 0 := by exact_mod_cast norm_ne_zero_iff.mpr exists_tail
  exact ⟨by ring,by exact mul_ne_zero (inv_ne_zero a) (by norm_num)⟩

def half : ℂ := ((√2:ℝ):ℂ)⁻¹

theorem half_sq : ‖half‖^2 = 1/2 := by
  rw [half,norm_inv,Complex.norm_real,Real.norm_of_nonneg (by positivity),
    inv_pow,Real.sq_sqrt (by norm_num),one_div]

def prep (i : Fin 2) : StateVector := by
  refine ⟨half • ((Z:H)+e i),?_⟩
  have a : ⟪(Z:H),e i⟫_ℂ = 0 := by
    rw [← inner_conj_symm,no_mark i.isLt,map_zero]
  have n : ‖(Z:H)+e i‖^2 = 2 := by
    rw [norm_add_sq (𝕜 := ℂ),a,norm_e,Z.property]
    norm_num
  refine (sq_eq_one_iff.mp ?_).resolve_right (by linarith [norm_nonneg (half • ((Z:H)+e i))])
  rw [norm_smul,mul_pow,half_sq,n]
  norm_num

theorem fixed (i : Fin 2) {j : ℕ} (h : 2 ≤ j) :
    mirror j (prep i) = (prep i:H) := by
  have z : ⟪vector j,e i⟫_ℂ = 0 := by
    simp [vector,inner_sub_left,inner_smul_left,orth,
      show j ≠ i by omega,show j+1 ≠ i by omega]
  rw [image]
  have a : ⟪vector j,(prep i:H)⟫_ℂ = 0 := by
    simp only [prep,inner_smul_right,inner_add_right,(geometric h).1,z,add_zero,mul_zero]
  rw [a,zero_smul,smul_zero,sub_zero]

def share (j : ℕ) := ‖half * ⟪e j,(Z:H)⟫_ℂ‖^2

theorem funded {j : ℕ} (h : 2 ≤ j) : 0 < share j := by
  have a : half ≠ 0 := by
    intro e
    have b := half_sq
    rw [e,norm_zero] at b
    norm_num at b
  exact pow_pos (norm_pos_iff.mpr (mul_ne_zero a (geometric h).2)) _

theorem portion (i : Fin 2) {j : ℕ} (h : 2 ≤ j) :
    (read (prep i)).ev (P j) = share j := by
  have a := Intrinsic.Exchange.ray_sq (prep i) (mat j j)
  have p : star (mat j j) * mat j j = mat j j :=
    congrArg (fun x : M => (x:Op)) (show star (P j)*P j = P j by rw [hermitian,idempotent])
  rw [p] at a
  change (Intrinsic.Exchange.ray (prep i)).ev (mat j j) = _
  rw [a,mat,ket_apply,norm_smul,norm_e,mul_one,share]
  simp [prep,inner_smul_right,inner_add_right,orth,show j ≠ i by omega]

/-- Approximate one column of the score by finite matrices, then
multiply by its adjoint. No density assumption on all of B(H) is used. -/
def column : H →L[ℂ] Op := ContinuousLinearMap.smulRightL ℂ H H (innerSL ℂ (e 0))

theorem local_column (i : ℕ) : column (e i) ∈ M :=
  D.le_topologicalClosure (entry i 0)

theorem tail_column : column tail ∈ M := by
  have h := column.continuous.continuousAt.tendsto.comp series.hasSum.tendsto_sum_nat
  apply closed_M.mem_of_tendsto h
  apply Eventually.of_forall
  intro n
  rw [Function.comp_apply,map_sum]
  exact sum_mem (fun i _ => by rw [term,map_smul];exact M.smul_mem (local_column _) _)

theorem common : column Z ∈ M := by
  change column (_ • tail) ∈ M
  rw [map_smul]
  exact M.smul_mem tail_column _

theorem complete (i : Fin 2) : column (prep i) ∈ M := by
  change column (half • ((Z:H)+e i)) ∈ M
  rw [map_smul,map_add]
  exact M.smul_mem (add_mem common (local_column _)) _

theorem projection (x : StateVector) (h : column x ∈ M) : Intrinsic.Exchange.rank x ∈ M := by
  have m := mul_mem h (star_mem h)
  have b : column x * star (column x) = Intrinsic.Exchange.rank x := by
    change ket x (e 0) * star (ket x (e 0)) = _
    rw [adjoint]
    apply ContinuousLinearMap.ext
    intro a
    simp [ContinuousLinearMap.mul_apply,ket_apply,orth,Intrinsic.Exchange.image]
  rwa [b] at m

def interface : M →⋆ₐ[ℝ] Op := M.subtype.restrictScalars ℝ

theorem accessible : Network.Port.sufficient interface (prep 0) (prep 1) := by
  let a := Tag.score (prep 0) (prep 1)
  have m : (a:Op) ∈ M := sub_mem (projection _ (complete 0)) (projection _ (complete 1))
  let q : selfAdjoint M := ⟨⟨_,m⟩,Subtype.ext a.property⟩
  exact Network.Port.implement _ _ _ q rfl rfl

def plate : Tag.Plate H where
  P := Intrinsic.Exchange.rank Z
  adj := Intrinsic.Exchange.hermitian _
  proj := by
    apply ContinuousLinearMap.ext
    intro a
    rw [ContinuousLinearMap.mul_apply,Intrinsic.Exchange.image,Intrinsic.Exchange.image,
      inner_smul_right,Intrinsic.Exchange.value,mul_one]

theorem received (i : Fin 2) : plate.P (prep i) = half • (Z:H) := by
  have t : ⟪(Z:H),e i⟫_ℂ = 0 := by
    rw [← inner_conj_symm,no_mark i.isLt,map_zero]
  change Intrinsic.Exchange.rank Z (half • ((Z:H)+e i)) = _
  rw [Intrinsic.Exchange.image,inner_smul_right,inner_add_right,t,Intrinsic.Exchange.value,
    add_zero,mul_one]

theorem marked : plate.marked (prep 0) (prep 1) := by
  constructor
  · rw [received,received]
  · rw [received,received]
    have a (i : Fin 2) : (prep i:H) - half • (Z:H) = half • e i := by
      simp only [prep,smul_add,add_sub_cancel_left]
    rw [a,a,inner_smul_left,inner_smul_right,orth]
    norm_num

theorem weight : plate.weight (prep 0) = 1/2 := by
  rw [Tag.Plate.weight,received,norm_smul,Z.property,mul_one,half_sq]

theorem index :
    (observe (read (prep 0)) (read (prep 1))).I = 3/8 := by
  have a := (Network.Port.iff_value _ _ _).mp accessible
  rw [plate.read _ _ marked,weight] at a
  exact a.trans (by norm_num)

end Lattice
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Lattice.single
#print axioms SymmetryOrder.Controller.Lattice.more
#print axioms SymmetryOrder.Controller.Lattice.finite_matrix
#print axioms SymmetryOrder.Controller.Lattice.product_zero
#print axioms SymmetryOrder.Controller.Lattice.disjoint
#print axioms SymmetryOrder.Controller.Lattice.compatible
#print axioms SymmetryOrder.Controller.Lattice.adj
#print axioms SymmetryOrder.Controller.Lattice.hermitian
#print axioms SymmetryOrder.Controller.Lattice.idempotent
#print axioms SymmetryOrder.Controller.Lattice.length_sq
#print axioms SymmetryOrder.Controller.Lattice.expansion
#print axioms SymmetryOrder.Controller.Lattice.supported
#print axioms SymmetryOrder.Controller.Lattice.inD
#print axioms SymmetryOrder.Controller.Lattice.location
#print axioms SymmetryOrder.Controller.Lattice.self
#print axioms SymmetryOrder.Controller.Lattice.image
#print axioms SymmetryOrder.Controller.Lattice.invol
#print axioms SymmetryOrder.Controller.Lattice.sends
#print axioms SymmetryOrder.Controller.Lattice.overlap
#print axioms SymmetryOrder.Controller.Lattice.series
#print axioms SymmetryOrder.Controller.Lattice.sample
#print axioms SymmetryOrder.Controller.Lattice.first
#print axioms SymmetryOrder.Controller.Lattice.values
#print axioms SymmetryOrder.Controller.Lattice.exists_tail
#print axioms SymmetryOrder.Controller.Lattice.no_mark
#print axioms SymmetryOrder.Controller.Lattice.local_value
#print axioms SymmetryOrder.Controller.Lattice.geometric
#print axioms SymmetryOrder.Controller.Lattice.half_sq
#print axioms SymmetryOrder.Controller.Lattice.fixed
#print axioms SymmetryOrder.Controller.Lattice.funded
#print axioms SymmetryOrder.Controller.Lattice.portion
#print axioms SymmetryOrder.Controller.Lattice.local_column
#print axioms SymmetryOrder.Controller.Lattice.tail_column
#print axioms SymmetryOrder.Controller.Lattice.common
#print axioms SymmetryOrder.Controller.Lattice.complete
#print axioms SymmetryOrder.Controller.Lattice.projection
#print axioms SymmetryOrder.Controller.Lattice.accessible
#print axioms SymmetryOrder.Controller.Lattice.received
#print axioms SymmetryOrder.Controller.Lattice.marked
#print axioms SymmetryOrder.Controller.Lattice.weight
#print axioms SymmetryOrder.Controller.Lattice.index
