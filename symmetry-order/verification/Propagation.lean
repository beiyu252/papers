import SpatialLimit

/-!
# Recovery from finite interaction time

The forward inputs to a Schedule are local self-adjoint involutions,
pulse angles, elapsed times, commutation tests, density of local
controls and temporal refinement at *fixed finite cutoff*. There is no
estimate on propagation in its fields. The two-sided spatial estimate
is proved layer by layer. It allows arbitrarily many time steps and
arbitrarily large cutoffs. The calibrated energy theorem uses the
geometric and survey hypotheses separately.

The comparison on the half-chain changes only the pulses. Each pulse is
constructed from a short-step record in ClosedChannel. The
finite-region optimization is exact, including loss of the joint phase.

Run from verification, after building formal/SymmetryOrder.
  python check_propagation.py --lean
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Propagation
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A] {ι : Type*}

/-- A two-way joint readout, derived for pulses in Turn.act below. -/
abbrev Auto (A : Type*) [CStarAlgebra A] := A ≃⋆ₐ[ℂ] A

/-- The condition uses only forward maps. In a spin chain, elementary
pulses on disjoint bonds are in the same row. Time labels may repeat. -/
structure Strip (ι A : Type*) [CStarAlgebra A] where
  cell : ι → ℕ → Auto A
  edge : ι → ℕ → Auto A
  cost : ι → ℝ
  nonneg : ∀ i, 0 ≤ cost i
  adds : ∀ i n x, cell i (n+1) x = cell i n (edge i n x)
  own : ∀ i n x, cell i n (edge i n x) = edge i n (cell i n x)
  outer : ∀ i n j m, m < n → ∀ x, edge i n (cell j m x) = cell j m (edge i n x)
  strength : ∀ i n x, dist (edge i n x) x ≤ cost i * ‖x‖

theorem commute_back (f g : Auto A) (h : ∀ x, f (g x) = g (f x)) (x : A) :
    f.symm (g.symm x) = g.symm (f.symm x) := by
  apply (StarAlgEquiv.isometry f).injective
  apply (StarAlgEquiv.isometry g).injective
  rw [f.apply_symm_apply,g.apply_symm_apply,← h,g.apply_symm_apply,f.apply_symm_apply]

namespace Strip

variable (S : Strip ι A)

def back : Strip ι A where
  cell i n := (S.cell i n).symm
  edge i n := (S.edge i n).symm
  cost := S.cost
  nonneg := S.nonneg
  adds i n x := by
    apply (StarAlgEquiv.isometry (S.cell i (n+1))).injective
    rw [StarAlgEquiv.apply_symm_apply,S.adds,S.own,StarAlgEquiv.apply_symm_apply,
      StarAlgEquiv.apply_symm_apply]
  own i n := commute_back _ _ (S.own i n)
  outer i n j m h := commute_back _ _ (S.outer i n j m h)
  strength i n x := by
    rw [← (StarAlgEquiv.isometry (S.edge i n)).dist_eq,StarAlgEquiv.apply_symm_apply,
      dist_comm]
    exact S.strength i n x

/-- A radius for a local observable is specified by its responses
to individual edge pulses, before any compositions are formed. -/
def localAt (j : ℕ) (x : A) : Prop := ∀ i n, j ≤ n → S.edge i n x = x

theorem local_back (j : ℕ) (x : A) (h : S.localAt j x) : S.back.localAt j x := by
  intro i n hn
  change (S.edge i n).symm x = x
  exact (congrArg (S.edge i n).symm (h i n hn)).symm.trans
    (StarAlgEquiv.symm_apply_apply _ _)

def eval (w : List ι) (n : ℕ) : Auto A :=
  w.foldr (fun i f => f.trans (S.cell i n)) (StarAlgEquiv.refl ..)

def budget (w : List ι) : ℝ := (w.map S.cost).sum

@[simp]
theorem empty (n : ℕ) (x : A) : S.eval [] n x = x := rfl

@[simp]
theorem head (i : ι) (w : List ι) (n : ℕ) (x : A) :
    S.eval (i::w) n x = S.cell i n (S.eval w n x) := rfl

theorem append (w u : List ι) (n : ℕ) (x : A) :
    S.eval (w ++ u) n x = S.eval w n (S.eval u n x) := by
  induction w with
  | nil => rfl
  | cons i w ih => rw [List.cons_append,head,head,ih]

theorem reverse (w : List ι) (n : ℕ) (x : A) :
    S.back.eval w.reverse n x = (S.eval w n).symm x := by
  induction w generalizing x with
  | nil => rfl
  | cons i w ih =>
    rw [List.reverse_cons,append,ih]
    rfl

theorem budget_back (w : List ι) : S.back.budget w.reverse = S.budget w := by
  change (w.reverse.map S.cost).sum = _
  rw [List.map_reverse,List.sum_reverse]
  rfl

theorem budget_ge (w : List ι) : 0 ≤ S.budget w :=
  List.sum_nonneg (fun _ h => by
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp h
    exact S.nonneg i)

theorem budget_head (i : ι) (w : List ι) :
    S.budget (i::w) = S.cost i + S.budget w := by simp [budget]

theorem inner_fixed {i : ι} {n m j : ℕ} (hm : m < n) {x : A} (hx : S.localAt j x)
    (hj : j ≤ n) (w : List ι) : S.edge i n (S.eval w m x) = S.eval w m x := by
  induction w with
  | nil => exact hx i n hj
  | cons k w ih => rw [head,S.outer i n k m hm,ih]

/-- Error at the boundary between the two indicated cutoffs. -/
def jump (w : List ι) (x : A) (n : ℕ) := dist (S.eval w (n+1) x) (S.eval w n x)

theorem near (w : List ι) (x : A) (n : ℕ) : S.jump w x n ≤ 2*‖x‖ := by
  unfold jump
  rw [dist_eq_norm,two_mul]
  exact (norm_sub_le _ _).trans (by simp only [StarAlgEquiv.norm_map]; exact le_rfl)

theorem scale (i : ι) (n : ℕ) (y z : A) (hz : S.edge i n z = z) :
    dist (S.edge i n y) y ≤ S.cost i * dist y z := by
  have a := S.strength i n (y-z)
  rw [map_sub,hz,dist_sub_right] at a
  rwa [dist_eq_norm y z]

theorem step (i : ι) (w : List ι) {x : A} {j : ℕ} (hx : S.localAt j x)
    (n : ℕ) (hj : j ≤ n + 1) :
    S.jump (i::w) x (n+1) ≤ S.jump w x (n+1) + S.cost i * S.jump w x n := by
  have p := S.scale i (n+1) (S.eval w (n+1) x) (S.eval w n x)
    (S.inner_fixed (Nat.lt_succ_self n) hx hj w)
  unfold jump
  rw [head,head]
  refine (dist_triangle _ (S.cell i (n+1+1) (S.eval w (n+1) x)) _).trans ?_
  rw [(StarAlgEquiv.isometry (S.cell i (n+1+1))).dist_eq,S.adds i (n+1),
    (StarAlgEquiv.isometry (S.cell i (n+1))).dist_eq]
  exact add_le_add le_rfl p

/-- Fix a parameter r in (0,1) for decay in the radius. No restriction
on the number of layers occurs in this bound. -/
def factor (x : A) (T r : ℝ) := 2*‖x‖*Real.exp (T/r)

theorem mono (x : A) {r : ℝ} (hr : 0 < r) {t T : ℝ} (h : t ≤ T) :
    factor x t r ≤ factor x T r :=
  mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr
    (div_le_div_of_nonneg_right h hr.le)) (by positivity)

theorem add_cost (x : A) (T b : ℝ) {r : ℝ} (hr : 0 < r) (k : ℕ) :
    factor x T r * r^(k+1) + b * (factor x T r * r^k) ≤
    factor x (b+T) r * r^(k+1) := by
  have h := Real.add_one_le_exp (b/r)
  have hp : 0 ≤ factor x T r * r^(k+1) := by unfold factor; positivity
  calc
    _ = (b/r+1) * (factor x T r * r^(k+1)) := by
      rw [pow_succ]
      field_simp
      ring
    _ ≤ Real.exp (b/r) * (factor x T r * r^(k+1)) :=
      mul_le_mul_of_nonneg_right h hp
    _ = _ := by unfold factor; rw [add_div,Real.exp_add]; ring

theorem decay (w : List ι) {x : A} {j : ℕ} (hx : S.localAt j x)
    {r : ℝ} (hr : 0 < r) (k : ℕ) :
    S.jump w x (k+j) ≤ factor x (S.budget w) r * r^k := by
  induction w generalizing k with
  | nil =>
    change dist x x ≤ _
    rw [dist_self]
    unfold factor
    positivity
  | cons i w ih =>
    cases k with
    | zero =>
      rw [pow_zero,mul_one]
      exact (S.near _ _ _).trans (le_mul_of_one_le_right (by positivity)
        (Real.one_le_exp (by exact div_nonneg (S.budget_ge _) hr.le)))
    | succ k =>
      rw [Nat.succ_add,budget_head]
      exact (S.step i w hx (k+j) (by omega)).trans
        ((add_le_add (by simpa only [Nat.succ_add] using (ih (k+1)))
          (mul_le_mul_of_nonneg_left (ih k) (S.nonneg i))).trans
          (add_cost x _ _ hr k))

theorem two_sides (w : List ι) {x : A} {j : ℕ} (hx : S.localAt j x)
    {T r : ℝ} (h : S.budget w ≤ T) (hr : 0 < r) (k : ℕ) :
    let n := k+j
    dist (S.eval w n x) (S.eval w (n+1) x) ≤ factor x T r * r^k ∧
    dist ((S.eval w n).symm x) ((S.eval w (n+1)).symm x) ≤ factor x T r * r^k := by
  dsimp only
  have f := S.decay w hx hr k
  have b := S.back.decay w.reverse (S.local_back _ _ hx) hr k
  unfold jump at f b
  rw [S.reverse,S.reverse,S.budget_back] at b
  have e := mul_le_mul_of_nonneg_right (mono x hr h) (pow_nonneg hr.le k)
  exact ⟨(dist_comm _ _).le.trans (f.trans e),(dist_comm _ _).le.trans (b.trans e)⟩

end Strip

/-- A test on the forward finite-volume instruments only. Increasing the
temporal resolution at a *fixed* radius gives a norm Cauchy family. -/
def tuned (f : ℕ → Auto A) : Prop :=
  ∀ ε > (0:ℝ), ∃ N, ∀ m ≥ N, ∀ n ≥ N, ∀ x,
    dist (f m x) (f n x) ≤ ε * ‖x‖

theorem tuned_back {f : ℕ → Auto A} (h : tuned f) :
    tuned (fun i => (f i).symm) := by
  intro ε he
  obtain ⟨N,hN⟩ := h ε he
  refine ⟨N,fun m hm n hn x => ?_⟩
  rw [← (StarAlgEquiv.isometry (f m)).dist_eq,StarAlgEquiv.apply_symm_apply,dist_comm]
  simpa only [StarAlgEquiv.apply_symm_apply,StarAlgEquiv.norm_map] using
    hN m hm n hn ((f n).symm x)

theorem tuned_regular {f : ℕ → Auto A} (h : tuned f) (x : A) :
    CauchySeq fun i => f i x := by
  apply Metric.cauchySeq_iff.mpr
  intro ε he
  have u : 0 < ‖x‖+1 := by positivity
  obtain ⟨N,hN⟩ := h _ (show 0 < ε/(‖x‖+1) by positivity)
  refine ⟨N,fun m hm n hn => (hN _ hm _ hn x).trans_lt ?_⟩
  rw [div_mul_eq_mul_div,div_lt_iff₀ u]
  linarith

/-- Convergence of inverses is needed to preserve the initial scores. -/
theorem recovery (F : Approx A) (h : ∀ x, CauchySeq fun n => (F.model n).symm x) :
    Function.Bijective F.pull := by
  apply (F.local_test Set.univ dense_univ).mp
  intro x _
  exact (F.inverse x).mpr (cauchySeq_tendsto_of_complete (h x))

def equiv (F : Approx A) (h : Function.Bijective F.pull) : Auto A :=
  let t : A →⋆ₐ[ℂ] A :=
    { toFun := F.result
      map_zero' := map_zero F.pull
      map_one' := F.unit
      map_add' := map_add F.pull
      map_mul' := map_mul F.pull
      commutes' z := by rw [Algebra.algebraMap_eq_smul_one,F.maps_smul,F.unit]
      map_star' := F.maps_star }
  StarAlgEquiv.ofBijective t h

theorem reverse_limit (f : ℕ → Auto A) (g : Auto A)
    (h : ∀ x, Tendsto (fun i => f i x) atTop (𝓝 (g x))) (x : A) :
    Tendsto (fun i => (f i).symm x) atTop (𝓝 (g.symm x)) := by
  apply Metric.tendsto_nhds.mpr
  intro ε he
  filter_upwards [Metric.tendsto_nhds.mp (h (g.symm x)) ε he] with i hi
  rw [g.apply_symm_apply] at hi
  rwa [← (StarAlgEquiv.isometry (f i)).dist_eq,StarAlgEquiv.apply_symm_apply,dist_comm]

/-- The schedule can be refined without a common depth bound.
Only finite boxes occur in the temporal convergence test. -/
structure Mesh (ι A : Type*) [CStarAlgebra A] where
  strip : Strip ι A
  word : ℕ → List ι
  amount : ℝ
  bound : ∀ l, strip.budget (word l) ≤ amount
  settles : ∀ n, tuned (fun l => strip.eval (word l) n)
  total : Dense {x | ∃ j, strip.localAt j x}

namespace Mesh
variable (M : Mesh ι A)

def finite (n : ℕ) : Approx A :=
  ⟨fun l => M.strip.eval (M.word l) n,tuned_regular (M.settles n)⟩

def cut (n : ℕ) : Auto A :=
  equiv (M.finite n) (recovery _ (tuned_regular (tuned_back (M.settles n))))

theorem finite_limit (n : ℕ) (x : A) :
    Tendsto (fun l => M.strip.eval (M.word l) n x) atTop (𝓝 (M.cut n x)) :=
  (M.finite n).point x

theorem finite_back (n : ℕ) (x : A) :
    Tendsto (fun l => (M.strip.eval (M.word l) n).symm x) atTop (𝓝 ((M.cut n).symm x)) :=
  reverse_limit _ _ (M.finite_limit n) x

/-- Passing through the finite-volume limit does not lose the spatial bound. -/
theorem increment {x : A} {j : ℕ} (hx : M.strip.localAt j x)
    {r : ℝ} (hr : 0 < r) (k : ℕ) :
    let n := k+j
    dist (M.cut n x) (M.cut (n+1) x) ≤ Strip.factor x M.amount r * r^k ∧
    dist ((M.cut n).symm x) ((M.cut (n+1)).symm x) ≤ Strip.factor x M.amount r * r^k := by
  dsimp only
  let n := k+j
  have t := fun l => M.strip.two_sides (M.word l) hx (M.bound l) hr k
  exact ⟨le_of_tendsto' ((M.finite_limit n x).dist (M.finite_limit (n+1) x))
    (fun l => (t l).1),le_of_tendsto' ((M.finite_back n x).dist (M.finite_back (n+1) x))
    (fun l => (t l).2)⟩

theorem both {x : A} {j : ℕ} (hx : M.strip.localAt j x) :
    CauchySeq (fun n => M.cut n x) ∧ CauchySeq (fun n => (M.cut n).symm x) := by
  have t := M.increment hx (show 0 < (1/2 : ℝ) by norm_num)
  constructor
  · refine (cauchySeq_shift j).mp (cauchySeq_of_le_geometric (1/2)
      (Strip.factor x M.amount (1/2)) (by norm_num) ?_)
    intro k
    rw [Nat.succ_add]
    exact (t k).1
  · refine (cauchySeq_shift j).mp (cauchySeq_of_le_geometric (1/2)
      (Strip.factor x M.amount (1/2)) (by norm_num) ?_)
    intro k
    rw [Nat.succ_add]
    exact (t k).2

def system : Approx A where
  model := M.cut
  regular := dense_extension _ M.total (fun x h => by
    obtain ⟨j,hj⟩ := h
    exact (M.both hj).1)

theorem reversible : Function.Bijective M.system.pull := by
  apply recovery
  exact dense_extension (fun n => (M.cut n).symm) M.total (fun x h => by
    obtain ⟨j,hj⟩ := h
    exact (M.both hj).2)

def transport : Auto A := equiv M.system M.reversible

theorem forward (x : A) :
    Tendsto (fun n => M.cut n x) atTop (𝓝 (M.transport x)) :=
  M.system.point x

theorem backward (x : A) :
    Tendsto (fun n => (M.cut n).symm x) atTop (𝓝 (M.transport.symm x)) :=
  reverse_limit _ _ M.forward x

/-- No uniform bound on all probes is claimed. The input radius j
is fixed before the cutoff and the time refinement are varied. -/
theorem tails {x : A} {j : ℕ} (hx : M.strip.localAt j x)
    {r : ℝ} (hr : 0 < r) (hr' : r < 1) (k : ℕ) :
    let n := k+j
    let E := Strip.factor x M.amount r * r^k / (1-r)
    dist (M.cut n x) (M.transport x) ≤ E ∧
    dist ((M.cut n).symm x) (M.transport.symm x) ≤ E := by
  have h := M.increment hx hr
  constructor
  · refine dist_le_of_le_geometric_of_tendsto r _ hr' ?_
      ((tendsto_add_atTop_iff_nat j).mpr (M.forward x)) k
    intro i
    rw [Nat.succ_add]
    exact (h i).1
  · refine dist_le_of_le_geometric_of_tendsto r _ hr' ?_
      ((tendsto_add_atTop_iff_nat j).mpr (M.backward x)) k
    intro i
    rw [Nat.succ_add]
    exact (h i).2

/-- All terminal states are compared on one joint observable algebra. -/
theorem history :
    determines M.system.pull ∧ M.system.preserved :=
  let h : M.system.preserved := ClosedChannel.value _ M.reversible
  ⟨M.system.faithful h,h⟩

theorem past (p q : State A) (h : agree M.system.pull p q)
    (earlier : A →⋆ₐ[ℝ] A) (x : selfAdjoint A) :
    p.ev (earlier x) = q.ev (earlier x) := M.history.1 _ _ h (Tomography.image earlier x)

theorem exterior (B : Regions A) : B.isolated M.system := by
  intro j y _
  have y' := (M.system.attained y).mp ((M.system.local_test univ dense_univ).mpr
    M.reversible y trivial)
  have w := B.upper M.system y
  have e : M.system.gap y = 0 := Metric.infDist_zero_of_mem y'
  rwa [e,mul_zero] at w

/-- The finite-volume inverse transports an initial local score into a
terminal probe. How far does the *actual* dynamics pull it back? -/
theorem realize {x : A} {j : ℕ} (hx : M.strip.localAt j x)
    {r : ℝ} (hr : 0 < r) (hr' : r < 1) (k : ℕ) :
    dist (M.transport ((M.cut (k+j)).symm x)) x ≤
      Strip.factor x M.amount r * r^k / (1-r) := by
  have a := (M.tails hx hr hr' k).2
  rwa [← (StarAlgEquiv.isometry M.transport).dist_eq,StarAlgEquiv.apply_symm_apply] at a

theorem distant {x : A} {j : ℕ} (hx : M.strip.localAt j x)
    {r : ℝ} (hr : 0 < r) (hr' : r < 1) (k : ℕ) {z : A} (hz : ‖z‖ ≤ 1)
    (outside : Commute ((M.cut (k+j)).symm x) z) :
    response x (M.transport z) ≤ 2*(Strip.factor x M.amount r * r^k / (1-r)) := by
  rw [← response_move]
  refine (response_bound _ _ _ hz outside).trans ?_
  rw [dist_comm]
  exact mul_le_mul_of_nonneg_left (M.tails hx hr hr' k).2 (by norm_num)

end Mesh

namespace Mesh
variable (M : Mesh ι A)

open MeasureTheory Intrinsic Intrinsic.Operator
open scoped ENNReal

variable {X Y Z V : Type*} [MeasurableSpace X] [MeasurableSpace Y] [MeasurableSpace Z]

/-- Transport of a positive reference to gravitational surveys with
nonzero spatial tails. Spatial integrability is not a conclusion. -/
theorem survey [po : PartialOrder A] [so : StarOrderedRing A] {κ σ : Type*}
    (Q : Mesh κ A) (L : Mesh σ A) (a r ω : State A) (p : distinguish a r)
    (R : Geometry A X V)
    {J : Set ℝ} {t u : ℝ} (ht : t ∈ J) (hu : u ∈ J)
    (μ : Measure X) {G k : ℝ} (hg : 0 < G) (hk : 0 ≤ k)
    (C D : Joint.Channel A) (x l y m : ℝ)
    {ν : Measure Y} {v : Y → X} {d : Register Y}
    (me : Measurable (Coherent.panel ω R t G k)) (w₁ : Measurable v)
    (cov : covers ν v μ) (cell : Cells ν d) (T : Y → selfAdjoint A)
    {β : Measure Z} {v' : Z → X} {d' : Register Z}
    (me' : Measurable (Coherent.panel ω R u G k)) (w₂ : Measurable v')
    (cov' : covers β v' μ) (cell' : Cells β d') (T' : Z → selfAdjoint A) :
    let i := gains M.system.pull a r ω C x l
    let first := integrate Q.system.pull Q.reversible a r ω R t G k i d v T
    let last := integrate L.system.pull L.reversible a r ω R u G k i d' v' T'
    determines M.system.pull ∧ determines Q.system.pull ∧
    determines L.system.pull ∧ 0 < i ∧
    i = gains Q.system.pull a r ω D y m ∧
    i = gains L.system.pull a r ω D y m ∧
    (∀ z, 0 ≤ localMass ω (R.volume t z) G k (R.field t z)) ∧
    first = R.total μ G k ω t ∧ last = R.total μ G k ω u ∧
    (IsOpen J → R.fixed J → first = last) := by
  have old := M.history
  have one := Q.history
  have two := L.history
  have q := old.2 a r ω C x l
  have i := q.symm ▸ Tomography.signal _ _ cstar p
  have first := receive _ Q.reversible a r ω R i q me w₁ cov cell T
  have last := receive _ L.reversible a r ω R i q me' w₂ cov' cell' T'
  exact ⟨old.1,one.1,two.1,i,q.trans (one.2 a r ω D y m).symm,
    q.trans (two.2 a r ω D y m).symm,fun _ => mass_nn ω _ hg hk _,first,last,
    fun o fixed => first.trans ((R.static μ G k ω o fixed ht hu).trans last.symm)⟩

end Mesh

/-- A single clock pulse with a self-adjoint involution at the interface.
The angle and the measured generator can vary with the row and bond. -/
structure Turn (A : Type*) [CStarAlgebra A] where
  z : A
  self : star z = z
  twice : z*z = 1
  angle : ℝ
  positive : 0 ≤ angle

namespace Turn

variable (B : Turn A)

def rotor : A := ClosedChannel.Pulse.gate B.z B.angle

def read (x : A) := star B.rotor * x * B.rotor

theorem star_left : star B.rotor * B.rotor = 1 := by
  rw [rotor,ClosedChannel.Pulse.reverse B.self,ClosedChannel.Pulse.add B.twice]
  simp [ClosedChannel.Pulse.gate]

theorem fixes {x : A} (h : Commute x B.z) : B.read x = x := by
  have a : Commute x B.rotor :=
    ((Commute.one_right _).smul_right _).add_right (h.smul_right _)
  rw [read,mul_assoc,a.eq,← mul_assoc,B.star_left,one_mul]

theorem switches (f : Auto A) (h : f B.z = B.z) (x : A) :
    B.read (f x) = f (B.read x) := by
  have r : f B.rotor = B.rotor := by
    simp only [rotor,ClosedChannel.Pulse.gate,map_add,map_smul,map_one,h]
  rw [read,read,map_mul,map_mul,map_star,r]

variable [Nontrivial A]

theorem length {u : A} (h : star u * u = 1) : ‖u‖ = 1 := by
  have t := CStarRing.norm_star_mul_self (x := u)
  rw [h,norm_one] at t
  nlinarith [norm_nonneg u]

theorem jump (x : A) : dist (B.read x) x ≤ (2*B.angle)*‖x‖ := by
  have h : B.read x - x = star B.rotor * (x*B.rotor-B.rotor*x) := by
    rw [mul_sub,← mul_assoc,← mul_assoc,B.star_left,one_mul,read]
  have q : x*B.rotor - B.rotor*x =
      (Complex.I * (Real.sin B.angle : ℂ)) • (x*B.z-B.z*x) := by
    simp only [rotor,ClosedChannel.Pulse.gate,mul_add,add_mul,mul_smul_comm,
      smul_mul_assoc,mul_one,one_mul,smul_sub]
    abel
  have s : ‖B.z‖ = 1 := length (by rw [B.self,B.twice])
  have r : |Real.sin B.angle| ≤ B.angle :=
    Real.abs_sin_le_abs.trans_eq (abs_of_nonneg B.positive)
  rw [dist_eq_norm,h,q]
  refine (norm_mul_le _ _).trans ?_
  rw [norm_star,length B.star_left,one_mul,norm_smul,norm_mul,Complex.norm_I,one_mul,
    Complex.norm_real,Real.norm_eq_abs]
  have u := (norm_sub_le (x*B.z) (B.z*x)).trans
    (add_le_add (norm_mul_le _ _) (norm_mul_le _ _))
  rw [s,mul_one,one_mul] at u
  exact (mul_le_mul r u (norm_nonneg _) B.positive).trans_eq (by ring)

variable [PartialOrder A] [StarOrderedRing A]

/-- Two-way action is obtained from the short-step estimates for this pulse. -/
def act : Auto A := Local.gate (ClosedChannel.Pulse.timed B.self B.twice (fun _ _ => 0))
  (Set.mem_univ _) (Set.mem_univ _) B.positive

theorem compute (x : A) : B.act x = B.read x := by
  change (ClosedChannel.Pulse.applied B.z 0 B.angle) x = _
  have eq : ClosedChannel.Pulse.clock B.angle - ClosedChannel.Pulse.clock 0 = B.angle := by
    simp [ClosedChannel.Pulse.clock,max_eq_left B.positive]
  rw [ClosedChannel.Pulse.applied,eq]
  rfl

end Turn

/-- The dynamical input is a table of local angles. In a given layer
disjoint active bonds commute. Nonadjacent bonds always commute.
An inactive bond can use the unit as its generator. -/
structure Drive (ι A : Type*) [CStarAlgebra A] where
  bond : ι → ℕ → Turn A
  disjoint : ∀ i n m, m < n → Commute (bond i n).z (bond i m).z
  separated : ∀ i j n m, m+1 < n → Commute (bond i n).z (bond j m).z
  dense : Dense {x | ∃ j, ∀ i n, j ≤ n → Commute x (bond i n).z}
  rate : ℝ
  rate_ge : 0 ≤ rate
  duration : ι → ℝ
  duration_ge : ∀ i, 0 ≤ duration i
  amplitude : ∀ i n, (bond i n).angle ≤ rate * duration i

namespace Drive
variable (D : Drive ι A)

def slab (i : ι) (n : ℕ) (x : A) : A :=
  (List.range n).foldr (fun m y => (D.bond i m).read y) x

def run (w : List ι) (n : ℕ) (x : A) : A :=
  w.foldr (fun i y => D.slab i n y) x

def elapsed (w : List ι) := (w.map D.duration).sum

/-- Purely forward tests using finite products. No assumption on
an infinite-space map or on the behavior of a score is made. -/
def resolves (w : ℕ → List ι) : Prop :=
  ∀ n, ∀ ε > (0:ℝ), ∃ N, ∀ a ≥ N, ∀ b ≥ N, ∀ x,
    dist (D.run (w a) n x) (D.run (w b) n x) ≤ ε * ‖x‖

variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A]

def block (i : ι) (n : ℕ) : Auto A := Local.compose (fun m => (D.bond i m).act) n

theorem extend (i : ι) (n : ℕ) (x : A) :
    D.block i (n+1) x = D.block i n ((D.bond i n).act x) := rfl

theorem agrees (i : ι) (n : ℕ) (x : A) : D.block i n x = D.slab i n x := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    rw [D.extend,ih,Turn.compute]
    simp [slab,List.range_succ]

theorem local_fix (i : ι) (n : ℕ) (x : A)
    (h : ∀ m < n, Commute x (D.bond i m).z) : D.block i n x = x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [D.extend,Turn.compute,Turn.fixes _ (h _ (Nat.lt_succ_self _))]
    exact ih (fun m hm => h m (Nat.lt_succ_of_lt hm))

def strip : Strip ι A where
  cell := D.block
  edge i n := (D.bond i n).act
  cost i := (2*D.rate) * D.duration i
  nonneg i := mul_nonneg (mul_nonneg (by norm_num) D.rate_ge) (D.duration_ge i)
  adds := D.extend
  own i n x := by
    rw [Turn.compute,Turn.compute]
    exact ((D.bond i n).switches _ (D.local_fix i n _ (D.disjoint i n)) x).symm
  outer i n j m hm x := by
    rw [Turn.compute,Turn.compute]
    exact (D.bond i n).switches _ (D.local_fix j m _ (fun k hk =>
      D.separated i j n k (by omega))) x
  strength i n x := by
    rw [Turn.compute,mul_assoc 2 D.rate]
    exact ((D.bond i n).jump x).trans
      (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left
        (D.amplitude i n) (by norm_num)) (norm_nonneg _))

theorem read_forward (w : List ι) (n : ℕ) (x : A) :
    D.strip.eval w n x = D.run w n x := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    rw [Strip.head,ih]
    exact D.agrees i n _

theorem charge (w : List ι) : D.strip.budget w = 2*D.rate * D.elapsed w := by
  induction w with
  | nil => simp [elapsed,Strip.budget]
  | cons i w ih =>
    rw [Strip.budget_head,ih]
    simp [elapsed,strip,mul_add]

theorem localAt {j : ℕ} {x : A} (h : ∀ i n, j ≤ n → Commute x (D.bond i n).z) :
    D.strip.localAt j x := by
  intro i n hn
  exact ((D.bond i n).compute x).trans ((D.bond i n).fixes (h _ _ hn))

def mesh (w : ℕ → List ι) {T : ℝ} (hT : ∀ m, D.elapsed (w m) ≤ T)
    (h : D.resolves w) : Mesh ι A where
  strip := D.strip
  word := w
  amount := 2*D.rate*T
  bound m := (D.charge _).le.trans
    (mul_le_mul_of_nonneg_left (hT m) (mul_nonneg (by norm_num) D.rate_ge))
  settles n ε he := by
    obtain ⟨N,hn⟩ := h n ε he
    refine ⟨N, fun a ha b hb x => ?_⟩
    rw [D.read_forward,D.read_forward]
    exact hn a ha b hb x
  total := D.dense.mono (by
    rintro x ⟨j,hj⟩
    exact ⟨j,D.localAt hj⟩)

/-- Duration and local coupling imply a two-sided bound for the
difference between the truncated and complete readings. -/
theorem radius (w : ℕ → List ι) {T : ℝ} (hT : ∀ m, D.elapsed (w m) ≤ T)
    (h : D.resolves w) {x : A} {j : ℕ} (hx : ∀ i n, j ≤ n → Commute x (D.bond i n).z)
    (k : ℕ) :
    let M := D.mesh w hT h
    let E := 4*‖x‖*Real.exp (4*D.rate*T) * (1/2:ℝ)^k
    dist (M.cut (k+j) x) (M.transport x) ≤ E ∧
    dist (M.transport ((M.cut (k+j)).symm x)) x ≤ E := by
  let M := D.mesh w hT h
  have p : M.strip.localAt j x := D.localAt hx
  have hr : (0:ℝ) < 1/2 := by norm_num
  have hs : (1:ℝ)/2 < 1 := by norm_num
  have e : Strip.factor x M.amount (1/2) * (1/2:ℝ)^k / (1-1/2) =
      4*‖x‖*Real.exp (4*D.rate*T) * (1/2:ℝ)^k := by
    unfold Strip.factor
    rw [show M.amount/(1/2) = 4*D.rate*T from by
      change 2*D.rate*T/(1/2) = _
      ring]
    ring
  exact ⟨(M.tails p hr hs k).1.trans_eq e,(M.realize p hr hs k).trans_eq e⟩

/-- Starting solely with finite forward pulses, derive existence of
the spatial limit, identification and conservation for *all* settings. -/
theorem history (w : ℕ → List ι) {T : ℝ} (hT : ∀ m, D.elapsed (w m) ≤ T)
    (h : D.resolves w) :
    let M := D.mesh w hT h
    (∀ n x, Tendsto (fun l => D.run (w l) n x) atTop (𝓝 (M.cut n x))) ∧
    (∀ x, Tendsto (fun n => M.cut n x) atTop (𝓝 (M.transport x))) ∧
    (∀ x, Tendsto (fun n => (M.cut n).symm x) atTop (𝓝 (M.transport.symm x))) ∧
    determines M.system.pull ∧ M.system.preserved := by
  intro M
  refine ⟨?_,M.forward,M.backward,M.history⟩
  intro n x
  simp_rw [← D.read_forward]
  exact M.finite_limit n x

end Drive

/-- A finite-time experiment, specified without any inverse instrument.
The same proper time budget applies to every temporal refinement. -/
structure Schedule (ι A : Type*) [CStarAlgebra A] where
  drive : Drive ι A
  word : ℕ → List ι
  duration : ℝ
  elapsed : ∀ m, drive.elapsed (word m) ≤ duration
  refinement : drive.resolves word

namespace Schedule
variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A]

def mesh (s : Schedule ι A) := s.drive.mesh s.word s.elapsed s.refinement

open MeasureTheory Intrinsic Intrinsic.Operator
open scoped ENNReal

variable {X Y Z V : Type*} [MeasurableSpace X] [MeasurableSpace Y] [MeasurableSpace Z]

/-- The finite-time survey statement uses three independently tested
devices. No equality of their clocks, schedules or boundary sources is needed. -/
theorem survey {κ σ : Type*} (s : Schedule ι A) (t₁ : Schedule κ A) (t₂ : Schedule σ A)
    (a r ω : State A) (p : distinguish a r) (R : Geometry A X V)
    {J : Set ℝ} {t u : ℝ} (ht : t ∈ J) (hu : u ∈ J)
    (μ : Measure X) {G k : ℝ} (hg : 0 < G) (hk : 0 ≤ k)
    (C D : Joint.Channel A) (x l y m : ℝ)
    {ν : Measure Y} {v : Y → X} {d : Register Y}
    (me : Measurable (Coherent.panel ω R t G k)) (w₁ : Measurable v)
    (cov : covers ν v μ) (cell : Cells ν d) (T : Y → selfAdjoint A)
    {β : Measure Z} {v' : Z → X} {d' : Register Z}
    (me' : Measurable (Coherent.panel ω R u G k)) (w₂ : Measurable v')
    (cov' : covers β v' μ) (cell' : Cells β d') (T' : Z → selfAdjoint A) :
    let M := s.mesh
    let Q := t₁.mesh
    let L := t₂.mesh
    let i := gains M.system.pull a r ω C x l
    let first := integrate Q.system.pull Q.reversible a r ω R t G k i d v T
    let last := integrate L.system.pull L.reversible a r ω R u G k i d' v' T'
    determines M.system.pull ∧ determines Q.system.pull ∧
    determines L.system.pull ∧ 0 < i ∧
    i = gains Q.system.pull a r ω D y m ∧
    i = gains L.system.pull a r ω D y m ∧
    (∀ z, 0 ≤ localMass ω (R.volume t z) G k (R.field t z)) ∧
    first = R.total μ G k ω t ∧ last = R.total μ G k ω u ∧
    (IsOpen J → R.fixed J → first = last) :=
  s.mesh.survey t₁.mesh t₂.mesh a r ω p R ht hu μ hg hk C D x l y m
    me w₁ cov cell T me' w₂ cov' cell' T'

end Schedule

/-- Telescope a geometric envelope without requiring a priori convergence. -/
theorem accumulate (u : ℕ → A) (C : ℝ) (h : 0 ≤ C) {r : ℝ} (p : 0 < r) (q : r < 1)
    (a : ∀ i, dist (u i) (u (i+1)) ≤ C*r^i)
    {k n : ℕ} (le : k ≤ n) : dist (u n) (u k) ≤ C*r^k / (1-r) := by
  have b : dist (u n) (u k) ≤ (C*r^k - C*r^n)/(1-r) := by
    induction n,le using Nat.le_induction with
    | base => simp
    | succ n _ ih =>
      refine (dist_triangle _ (u n) _).trans ?_
      rw [dist_comm (u (n+1)) (u n),pow_succ]
      refine (add_le_add (a n) ih).trans_eq ?_
      have e : 0 < 1-r := sub_pos.mpr q
      field_simp
      ring
  exact b.trans (div_le_div_of_nonneg_right (sub_le_self _ (by positivity))
    (sub_nonneg.mpr q.le))

namespace Mesh

variable (M : Mesh ι A)

/-- Uniform in temporal resolution, for every finite outer cutoff. -/
theorem outer {x : A} {j : ℕ} (hx : M.strip.localAt j x) {r : ℝ} (p : 0 < r)
    (q : r < 1) (k n : ℕ) (le : k+j ≤ n) (l : ℕ) :
    let f := fun m => M.strip.eval (M.word l) m x
    dist (f n) (f (k+j)) ≤ Strip.factor x M.amount r * r^k / (1-r) := by
  let v := fun m => M.strip.eval (M.word l) (m+j) x
  have a : ∀ i, dist (v i) (v (i+1)) ≤ Strip.factor x M.amount r * r^i := by
    intro i
    unfold v
    rw [Nat.succ_add]
    exact (M.strip.two_sides _ hx (M.bound l) p i).1
  have s := accumulate v _ (by unfold Strip.factor; positivity) p q a
    (show k ≤ n-j by omega)
  unfold v at s
  rwa [Nat.sub_add_cancel (by omega : j ≤ n)] at s

theorem together_local {x : A} {j : ℕ} (hx : M.strip.localAt j x)
    {a b : ℕ → ℕ} (ha : Tendsto a atTop atTop) (hb : Tendsto b atTop atTop) :
    Tendsto (fun l => M.strip.eval (M.word (a l)) (b l) x) atTop (𝓝 (M.transport x)) := by
  apply Metric.tendsto_nhds.mpr
  intro ε he
  let r := (1/2:ℝ)
  have p : 0 < r := by norm_num [r]
  have q : r < 1 := by norm_num [r]
  have t := ((tendsto_pow_atTop_nhds_zero_of_lt_one p.le q).const_mul
    (Strip.factor x M.amount r)).div_const (1-r)
  rw [mul_zero,zero_div] at t
  obtain ⟨k,hk⟩ := (t.eventually (gt_mem_nhds (show 0 < ε/3 by positivity))).exists
  have h₁ := (M.tails hx p q k).1
  have h₂ := Metric.tendsto_nhds.mp ((M.finite_limit (k+j) x).comp ha) (ε/3) (by positivity)
  filter_upwards [h₂,tendsto_atTop.mp hb (k+j)] with l hl t'
  change dist (M.strip.eval (M.word (a l)) (k+j) x) (M.cut (k+j) x) < ε/3 at hl
  refine (dist_triangle4 _ (M.strip.eval (M.word (a l)) (k+j) x) (M.cut (k+j) x) _).trans_lt ?_
  have h₀ := M.outer hx p q k _ t' (a l)
  dsimp only at hk h₀
  linarith

theorem together {a b : ℕ → ℕ} (ha : Tendsto a atTop atTop) (hb : Tendsto b atTop atTop)
    (x : A) :
    Tendsto (fun l => M.strip.eval (M.word (a l)) (b l) x) atTop (𝓝 (M.transport x)) := by
  apply Metric.tendsto_nhds.mpr
  intro ε he
  obtain ⟨y,⟨j,hj⟩,hy⟩ := M.total.exists_dist_lt x (show 0 < ε/3 by positivity)
  filter_upwards [Metric.tendsto_nhds.mp (M.together_local hj ha hb) (ε/3)
    (by positivity)] with l hl
  refine (dist_triangle4 _ (M.strip.eval (M.word (a l)) (b l) y) (M.transport y) _).trans_lt ?_
  rw [(StarAlgEquiv.isometry _).dist_eq,(StarAlgEquiv.isometry M.transport).dist_eq,dist_comm y x]
  linarith

theorem simultaneous {a b : ℕ → ℕ} (ha : Tendsto a atTop atTop)
    (hb : Tendsto b atTop atTop) (x : A) :
    Tendsto (fun l => M.strip.eval (M.word (a l)) (b l) x) atTop (𝓝 (M.transport x)) ∧
    Tendsto (fun l => (M.strip.eval (M.word (a l)) (b l)).symm x) atTop
      (𝓝 (M.transport.symm x)) :=
  ⟨M.together ha hb x,reverse_limit _ _ (M.together ha hb) x⟩

end Mesh

namespace Strip
variable (S : Strip ι A)

theorem no_jump (w : List ι) {x : A} {j : ℕ} (hx : S.localAt j x)
    (n : ℕ) (le : w.length+j ≤ n) : S.jump w x n = 0 := by
  induction w generalizing n with
  | nil => simp [jump]
  | cons i w ih =>
    rw [List.length_cons] at le
    cases n with
    | zero => omega
    | succ n =>
      have f := S.step i w hx n (by omega)
      rw [ih (n+1) (by omega),ih n (by omega),mul_zero,add_zero] at f
      exact le_antisymm f dist_nonneg

theorem stable (w : List ι) {x : A} {j : ℕ} (hx : S.localAt j x) :
    CauchySeq fun n => S.eval w n x := by
  apply Filter.Tendsto.cauchySeq (x := S.eval w (w.length+j) x)
  apply tendsto_nhds_of_eventually_eq
  filter_upwards [eventually_ge_atTop (w.length+j)] with n le
  induction n,le using Nat.le_induction with
  | base => rfl
  | succ n h ih => exact (dist_eq_zero.mp (S.no_jump w hx n h)).trans ih

end Strip

namespace Mesh
variable (M : Mesh ι A)

def spatial (l : ℕ) : Approx A where
  model := M.strip.eval (M.word l)
  regular := dense_extension _ M.total (fun x h => by
    obtain ⟨j,hj⟩ := h
    exact M.strip.stable _ hj)

theorem spatial_bijective (l : ℕ) : Function.Bijective (M.spatial l).pull := by
  apply recovery
  apply dense_extension _ M.total
  rintro x ⟨j,hj⟩
  have q := M.strip.back.stable (M.word l).reverse (M.strip.local_back j x hj)
  simp_rw [M.strip.reverse] at q
  exact q

def full (l : ℕ) : Auto A := equiv (M.spatial l) (M.spatial_bijective l)

theorem full_limit (l : ℕ) (x : A) :
    Tendsto (fun n => M.strip.eval (M.word l) n x) atTop (𝓝 (M.full l x)) :=
  (M.spatial l).point x

/-- Taking all space first gives the same result for every fixed probe.
This order of limits is distinct from exchanging a supremum and a limit. -/
theorem refine_full (x : A) :
    Tendsto (fun l => M.full l x) atTop (𝓝 (M.transport x)) := by
  have e : ∀ l : ℕ, ∃ b : ℕ, l ≤ b ∧
      dist (M.strip.eval (M.word l) b x) (M.full l x) ≤ 1 / ((l:ℝ)+1) := by
    intro l
    obtain ⟨n,le,hn⟩ := ((eventually_ge_atTop l).and
      (Metric.tendsto_nhds.mp (M.full_limit l x) (1/((l:ℝ)+1)) (by positivity))).exists
    exact ⟨n,le,hn.le⟩
  choose b le hb using e
  have g : Tendsto b atTop atTop := tendsto_atTop_mono le tendsto_id
  have h := M.together tendsto_id g x
  apply Metric.tendsto_nhds.mpr
  intro ε he
  filter_upwards [Metric.tendsto_nhds.mp h (ε/2) (by positivity),
    tendsto_one_div_add_atTop_nhds_zero_nat.eventually
      (gt_mem_nhds (show 0 < ε/2 by positivity))] with l h₁ h₂
  refine (dist_triangle _ (M.strip.eval (M.word l) (b l) x) _).trans_lt ?_
  rw [dist_comm (M.full l x)]
  simp only [id_eq] at h₁
  linarith [hb l]

theorem interchange (x : A) :
    (Tendsto (fun n => M.cut n x) atTop (𝓝 (M.transport x)) ∧
      Tendsto (fun l => M.full l x) atTop (𝓝 (M.transport x))) ∧
    (Tendsto (fun n => (M.cut n).symm x) atTop (𝓝 (M.transport.symm x)) ∧
      Tendsto (fun l => (M.full l).symm x) atTop (𝓝 (M.transport.symm x))) :=
  ⟨⟨M.forward x,M.refine_full x⟩,M.backward x,reverse_limit _ _ M.refine_full x⟩

end Mesh

namespace Scores

def linear (p q : State A) (x : A) := (p.ev x - q.ev x)/2

def price (p q : State A) (x : A) := (p.ev (x*x) + q.ev (x*x))/2

def pay (p q : State A) (x : A) := linear p q x - price p q x / 2

variable (p q : State A)

theorem hi (x : A) (h : star x = x) : pay p q x ≤ 1/2 := by
  have a := p.positive (x-1)
  have b := q.positive (x+1)
  rw [star_sub,star_one,h,sub_mul,mul_sub,mul_one,one_mul,map_sub,map_sub,map_sub,p.unit] at a
  rw [star_add,star_one,h,add_mul,mul_add,mul_one,one_mul,map_add,map_add,map_add,q.unit] at b
  unfold pay linear price
  linarith

theorem off (x : A) (h : star x = x) (same : p.ev x = q.ev x) : pay p q x ≤ 0 := by
  have a := p.positive x
  have b := q.positive x
  rw [h] at a b
  unfold pay linear price
  linarith

theorem nil : pay p q 0 = 0 := by simp [pay,linear,price]

theorem perfect {x : A} (v : x*x=1) (w : p.ev x - q.ev x = 2) : pay p q x = 1/2 := by
  unfold pay linear price
  rw [w,v,p.unit,q.unit]
  norm_num

/-- The apparatus price is fixed before a score is optimized. -/
def common (D : ℝ) (x : A) := linear p q x - (price p q x + D*price p q x)/2
def difference (D : ℝ) (x : A) :=
  linear p q (D • x) - (price p q (D • x) + D*price p q (-x))/2

theorem scale (x : A) (h : star x = x) (c : ℝ) :
    linear p q (c • x) = c * linear p q x ∧ price p q (c • x) = c^2 * price p q x := by
  have s : IsSelfAdjoint (x*x) := by rw [IsSelfAdjoint,star_mul,h]
  unfold linear price
  rw [scale_sa p h,scale_sa q h,smul_mul_assoc,mul_smul_comm,smul_smul,scale_sa p s,scale_sa q s]
  constructor <;> ring

theorem split {x : A} (h : star x = x) (D : ℝ) :
    difference p q D x = D*common p q D x ∧
    pay p q ((1+D) • x) = (1+D)*common p q D x := by
  have t : price p q (-x) = price p q x := by simp [price]
  unfold difference pay common
  rw [(scale p q x h D).1,(scale p q x h D).2,t,(scale p q x h _).1,(scale p q x h _).2]
  constructor <;> ring

/-- A family of experimentally available scores, with independent
real scaling of each score allowed. -/
structure Menu (A : Type*) [CStarAlgebra A] where
  allowed : Set A
  self : ∀ x ∈ allowed, star x = x
  scale : ∀ x ∈ allowed, ∀ c : ℝ, c • x ∈ allowed

def optimum (B : Menu A) (f : A → ℝ) (v : ℝ) := IsGreatest (f '' B.allowed) v

theorem two (B : Menu A) {I D : ℝ} (h : optimum B (pay p q) I) (d : 0 ≤ D) :
    optimum B (common p q D) (I/(1+D)) ∧
    optimum B (difference p q D) (D*I/(1+D)) ∧
    I/(1+D) + D*I/(1+D) = I := by
  have pos : 0 < 1+D := by linarith
  have upper : ∀ x ∈ B.allowed, common p q D x ≤ I/(1+D) := by
    intro x hx
    have a := h.2 (show pay p q ((1+D) • x) ∈ pay p q '' B.allowed from
      ⟨_,B.scale x hx _,rfl⟩)
    rw [(split p q (B.self x hx) D).2] at a
    rwa [le_div_iff₀ pos,mul_comm]
  obtain ⟨x,hx,e⟩ := h.1
  let z := (1+D)⁻¹ • x
  have hz : z ∈ B.allowed := B.scale _ hx _
  have k := split p q (B.self z hz) D
  have g : common p q D z = I/(1+D) := by
    rw [eq_div_iff pos.ne',mul_comm,← k.2]
    unfold z
    rwa [smul_inv_smul₀ pos.ne']
  rw [mul_div_assoc]
  refine ⟨⟨⟨z,hz,g⟩,?_⟩,⟨⟨z,hz,k.1.trans (congrArg (D*·) g)⟩,?_⟩,?_⟩
  · rintro _ ⟨y,hy,rfl⟩
    exact upper _ hy
  · rintro _ ⟨y,hy,rfl⟩
    rw [(split p q (B.self y hy) D).1]
    exact mul_le_mul_of_nonneg_left (upper _ hy) d
  · field_simp

end Scores

namespace Scores
variable [PartialOrder A] [StarOrderedRing A]

theorem mean (p : State A) {x y : A} (a : star x = x) (b : star y = y) :
    p.ev x - p.ev y ≤ dist x y := by
  have h : IsSelfAdjoint (x-y) := by rw [IsSelfAdjoint,star_sub,a,b]
  rw [← map_sub,dist_eq_norm]
  exact Approx.mean_upper h p

theorem fluctuation (p : State A) {x y : A} (a : star x = x) (b : star y = y)
    (n : ‖y‖ = ‖x‖) :
    p.ev (y*y) - p.ev (x*x) ≤ 2*‖x‖*dist x y := by
  have hx : star (x*x) = x*x := by rw [star_mul,a]
  have hy : star (y*y) = y*y := by rw [star_mul,b]
  refine (mean p hy hx).trans ?_
  rw [dist_comm,dist_eq_norm,dist_eq_norm]
  have f : x*x-y*y=x*(x-y)+(x-y)*y := by rw [mul_sub,sub_mul]; abel
  rw [f]
  refine (norm_add_le _ _).trans ((add_le_add (norm_mul_le _ _) (norm_mul_le _ _)).trans_eq ?_)
  rw [n]
  ring

theorem perturb (p q : State A) {x y : A} (a : star x = x) (b : star y = y)
    (n : ‖y‖ = ‖x‖) :
    pay p q x - pay p q y ≤ (1+‖x‖)*dist x y := by
  have h := mean q b a
  rw [dist_comm] at h
  unfold pay linear price
  linarith [mean p a b,fluctuation p a b n,fluctuation q a b n]

theorem rate (p q : State A) {x y : A} (a : star x = x) (b : star y = y)
    (n : ‖y‖ = ‖x‖) :
    |pay p q x - pay p q y| ≤ (1+‖x‖)*dist x y := by
  have q' := perturb p q b a n.symm
  rw [n,dist_comm] at q'
  exact abs_le.mpr ⟨by linarith,perturb p q a b n⟩

end Scores

namespace Mesh
variable [PartialOrder A] [StarOrderedRing A] (M : Mesh ι A)

/-- A finite-region probe for a specified local label score. No
existence of an optimizing score for an arbitrary pair is used. -/
theorem predict (p q : State A) {x : A} (a : star x = x)
    {j : ℕ} (hx : M.strip.localAt j x) {r : ℝ} (hr : 0 < r) (hr' : r < 1) (k : ℕ) :
    let v := (M.cut (k+j)).symm x
    star v = v ∧
    |Scores.pay p q x - Scores.pay p q (M.transport v)| ≤
      (1+‖x‖)*(Strip.factor x M.amount r * r^k/(1-r)) := by
  intro v
  have sa : star v = v := by unfold v; rw [← map_star,a]
  have sb : star (M.transport v) = M.transport v := by rw [← map_star,sa]
  have nc : ‖M.transport v‖ = ‖x‖ := by unfold v; rw [StarAlgEquiv.norm_map,StarAlgEquiv.norm_map]
  refine ⟨sa,(Scores.rate p q a sb nc).trans ?_⟩
  rw [dist_comm]
  exact mul_le_mul_of_nonneg_left (M.realize hx hr hr' k) (by positivity)

end Mesh

/-- To send a unit-norm observable its full distance at the edge,
the integrated edge strength must grow at least linearly with distance. -/
theorem price {T : ℝ} {k : ℕ}
    (h : 2 ≤ 2*Real.exp (T/Real.exp (-1)) * (Real.exp (-1))^k) :
    (k:ℝ)/Real.exp 1 ≤ T := by
  have a : 1 ≤ Real.exp (T/Real.exp (-1)) * (Real.exp (-1))^k := by linarith
  rw [← Real.exp_nat_mul,← Real.exp_add,Real.one_le_exp_iff,Real.exp_neg] at a
  rw [div_eq_mul_inv]
  rw [div_inv_eq_mul] at a
  rw [← div_eq_mul_inv, div_le_iff₀ (Real.exp_pos _)]
  linarith

theorem uniform_obstruction (P : Mesh ι A) (f : ℕ → A) (z : A)
    (hd : ∀ n, dist (f n) (f (n+1)) = 2) {ε : ℝ} (he : ε < 1) :
    ∃ᶠ n in atTop, ε < dist (P.cut n (f n)) z := by
  by_contra h
  have u := not_frequently.mp h
  obtain ⟨N,hN⟩ := Metric.cauchySeq_iff.mp (P.backward z).cauchySeq
    (2-2*ε) (by linarith)
  obtain ⟨k,hk⟩ := eventually_atTop.mp u
  let n := N+k
  have d : ∀ m ≥ n, dist ((P.cut m).symm z) (f m) ≤ ε := by
    intro m hm
    rw [← (StarAlgEquiv.isometry (P.cut m)).dist_eq,StarAlgEquiv.apply_symm_apply,dist_comm]
    exact not_lt.mp (hk m (by unfold n at hm; omega))
  have t := hN n (by unfold n; omega) (n+1) (by unfold n; omega)
  have v := dist_triangle4 (f n) ((P.cut n).symm z) ((P.cut (n+1)).symm z) (f (n+1))
  rw [hd n,dist_comm (f n)] at v
  linarith [d n le_rfl,d (n+1) (Nat.le_succ n)]

namespace Chain
open SpatialLimit.Shift

theorem diagonal (n m : ℕ) :
    (far n : Op) (e m) = if n=m then -e m else e m := by
  by_cases h : n=m
  · subst m
    change ((1:Op)-(mat n n+mat n n)) (e n) = _
    simp [mat,ket_apply,orth]
  · change ((1:Op)-(mat n n+mat n n)) (e m) = _
    simp [mat,ket_apply,orth,h]

theorem distance (n m : ℕ) (h : n ≠ m) : dist (far n) (far m) = 2 := by
  rw [dist_eq_norm]
  refine le_antisymm ((norm_sub_le _ _).trans ?_) ?_
  · rw [phase_size,phase_size]; norm_num
  · change 2 ≤ ‖(far n:Op)-(far m:Op)‖
    have a := ((far n:Op)-(far m:Op)).le_opNorm (e n)
    rw [ContinuousLinearMap.sub_apply,diagonal,diagonal,if_pos rfl,
      if_neg (Ne.symm h),norm_e,mul_one] at a
    rw [show -e n - e n = (-2:ℂ) • e n by module,norm_smul,norm_e,mul_one] at a
    norm_num at a
    exact a

theorem score (n : ℕ) : (stages n).symm Z = far n := by
  change (stages n).symm (far 0) = _
  rw [← returns n,StarAlgEquiv.symm_apply_apply]

variable (P : Mesh ι M)

/-- A budget lower bound applies even if the turn program agrees with
only these two cutoffs on a *single* phase reading. -/
theorem lower {j : ℕ} (hx : P.strip.localAt j Z) (k : ℕ)
    (a : P.cut (k+j) (far (k+j)) = Z)
    (b : P.cut (k+j+1) (far (k+j+1)) = Z) :
    (k:ℝ) / Real.exp 1 ≤ P.amount := by
  have p := (P.increment hx (Real.exp_pos (-1)) k).2
  have a' : (P.cut (k+j)).symm Z = far (k+j) :=
    (congrArg (P.cut (k+j)).symm a).symm.trans (StarAlgEquiv.symm_apply_apply _ _)
  have b' : (P.cut (k+j+1)).symm Z = far (k+j+1) :=
    (congrArg (P.cut (k+j+1)).symm b).symm.trans (StarAlgEquiv.symm_apply_apply _ _)
  have l : ‖Z‖ = 1 := phase_size 0
  rw [a',b',distance _ _ (by omega),Strip.factor,l,mul_one] at p
  exact price p

/-- No fixed finite-time drive of finite strength can even approximate
these returned phases with eventual norm error strictly below one. -/
theorem obstruction {ε : ℝ} (he : ε < 1) :
    ∃ᶠ n in atTop, ε < dist (P.cut n (far n)) Z := uniform_obstruction P far Z
      (fun n => distance _ _ (Nat.ne_of_lt (Nat.lt_succ_self n))) he

end Chain

open scoped InnerProductSpace ComplexConjugate

namespace Chain
open SpatialLimit.Shift Scores

/-- Self-adjoint scores supported on the first k sites with a scalar
on the complementary block. The scalar may vary with the score. -/
def inside (k : ℕ) (x : M) : Prop := star x = x ∧
  ∃ c : ℝ, ∀ i ≥ k, (x:Op) (e i) = (c:ℂ) • e i

def menu (k : ℕ) : Menu M where
  allowed := {x | inside k x}
  self x h := h.1
  scale x h d := by
    obtain ⟨a,c,hc⟩ := h
    refine ⟨by rw [star_smul,star_trivial,a],d*c,fun i hi => ?_⟩
    change (d • (x:Op)) (e i) = _
    rw [ContinuousLinearMap.smul_apply,hc i hi,← Complex.coe_smul,smul_smul,Complex.ofReal_mul]

theorem allows_zero (k : ℕ) : 0 ∈ (menu k).allowed := by
  refine ⟨star_zero _,0,fun i _ => ?_⟩
  change (0:Op) (e i) = _
  simp

theorem invariant {k n : ℕ} {x : M} (h : x ∈ (menu k).allowed)
    (le : k ≤ n) : Commute x (far n) := by
  obtain ⟨hx,c,hc⟩ := h
  have sa : star (x:Op) = x := congrArg (fun t : M => (t:Op)) hx
  have z : (x:Op)*mat n n = mat n n*(x:Op) := by
    apply ContinuousLinearMap.ext
    intro t
    have a := Intrinsic.Exchange.move (x:Op) (e n) t
    rw [sa,hc n le,inner_smul_left,Complex.conj_ofReal] at a
    rw [ContinuousLinearMap.mul_apply,ContinuousLinearMap.mul_apply,mat,ket_apply,ket_apply,
      map_smul,a,hc n le,smul_smul,mul_comm]
  change x * far n = far n * x
  apply Subtype.ext
  change (x:Op) * (1-(mat n n+mat n n)) = (1-(mat n n+mat n n))*(x:Op)
  rw [mul_sub,sub_mul,mul_one,one_mul,add_mul,mul_add,z]

theorem equal {k n : ℕ} {x : M} (h : x ∈ (menu k).allowed) (le : k ≤ n) :
    (read u).ev (stages n x) = (read w).ev (stages n x) := by
  let y := (stages n x:Op)
  have b := (invariant h le).map (stages n)
  rw [returns] at b
  have a : y*phase = phase*y := congrArg (fun t : M => (t:Op)) b.eq
  change (⟪(u:H),y u⟫_ℂ).re = (⟪phase u,y (phase u)⟫_ℂ).re
  rw [← Intrinsic.Exchange.move,phase_star,← ContinuousLinearMap.mul_apply,
    ← ContinuousLinearMap.mul_apply (phase * y),← a,mul_assoc,phase_twice,mul_one]

theorem range_score {n k : ℕ} (hn : 0 < n) (hu : n < k) :
    (stages n).symm (S 0) ∈ (menu k).allowed := by
  let y := (stages n).symm (S 0)
  have e0 : stages n y = S 0 := StarAlgEquiv.apply_symm_apply _ _
  refine ⟨by rw [← map_star,S_adj],1,fun i hi => ?_⟩
  have k₁ : n < i := lt_of_lt_of_le hu hi
  have z : star (path n) * swap 0 * path n = (y:Op) := by
    have a := representation n y
    rw [e0] at a
    change (S 0:Op) = _ at a
    change star (path n) * (S 0:Op) * path n = _
    rw [a,← mul_assoc,← mul_assoc,(unitary n).2,one_mul,mul_assoc,(unitary n).2,mul_one]
  have b : star (path n) (e i) = e i := by
    have c := congrArg (fun f : Op => f (e i)) (unitary n).2
    change star (path n) (path n (e i)) = e i at c
    rwa [outside k₁] at c
  change (y:Op) (e i) = _
  rw [← z,ContinuousLinearMap.mul_apply,ContinuousLinearMap.mul_apply,outside k₁,
    fixed 0 i (by omega) (by omega),b,Complex.ofReal_one,one_smul]

def left (n : ℕ) := restrictState (read u) (finiteReading n)
def right (n : ℕ) := restrictState (read w) (finiteReading n)

/-- The formula is used as a regional optimum only for positive n.
Its value at n=0 is an extension for sequences indexed by ℕ. -/
def value (k n : ℕ) : ℝ := if n < k then 1/2 else 0

theorem region (k n : ℕ) (hn : 0 < n) :
    optimum (menu k) (pay (left n) (right n)) (value k n) := by
  unfold value
  split_ifs with h
  · let x := (stages n).symm (S 0)
    have a : x*x = 1 := by
      change (stages n).symm (S 0) * (stages n).symm (S 0) = _
      rw [← map_mul,S_unit,map_one]
    have b : (left n).ev x - (right n).ev x = 2 := by
      have c : stages n x = S 0 := StarAlgEquiv.apply_symm_apply _ _
      change (read u).ev (stages n x) - (read w).ev (stages n x) = _
      rw [c,Shift.contrast]
    refine ⟨⟨x,range_score hn h,perfect _ _ a b⟩,?_⟩
    rintro _ ⟨y,hy,rfl⟩
    exact hi _ _ y ((menu k).self y hy)
  · refine ⟨⟨0,allows_zero k,Scores.nil _ _⟩,?_⟩
    rintro _ ⟨y,hy,rfl⟩
    exact off _ _ y ((menu k).self y hy) (equal hy (le_of_not_gt h))

theorem regional_gains (k n : ℕ) (hn : 0 < n) {D : ℝ} (hD : 0 ≤ D) :
    let v := value k n
    optimum (menu k) (common (left n) (right n) D) (v/(1+D)) ∧
    optimum (menu k) (difference (left n) (right n) D) (D*v/(1+D)) ∧
    v/(1+D) + D*v/(1+D) = v :=
  two _ _ _ (region k n hn) hD

theorem fixed_range (k : ℕ) : Tendsto (value k) atTop (𝓝 0) := by
  apply tendsto_nhds_of_eventually_eq
  filter_upwards [eventually_ge_atTop k] with n hn
  exact if_neg (not_lt.mpr hn)

theorem unlimited (n : ℕ) : Tendsto (fun k => value k n) atTop (𝓝 (1/2)) := by
  apply tendsto_nhds_of_eventually_eq
  filter_upwards [eventually_gt_atTop n] with k hk
  exact if_pos hk

theorem follow (n : ℕ) : value (n+1) n = 1/2 := if_pos (Nat.lt_succ_self n)

theorem different :
    (∀ k, Tendsto (value k) atTop (𝓝 0)) ∧
    (∀ n, Tendsto (fun k => value k n) atTop (𝓝 (1/2))) ∧
    Tendsto (fun n => value (n+1) n) atTop (𝓝 (1/2)) ∧ (0:ℝ) ≠ 1/2 :=
  ⟨fixed_range,unlimited,tendsto_nhds_of_eventually_eq (Eventually.of_forall follow),by norm_num⟩

end Chain

/-- In layer i only bond i is active. This gives an unbounded number
of layers while describing the same schedule at every finite cutoff. -/
structure Train (A : Type*) [CStarAlgebra A] where
  link : ℕ → Turn A
  apart : ∀ i j, j+1 < i → Commute (link i).z (link j).z
  dense : Dense {x | ∃ j, ∀ n ≥ j, Commute x (link n).z}

namespace Train

variable (C : Train A)

def silent (A : Type*) [CStarAlgebra A] : Turn A :=
  ⟨1,star_one _,one_mul _,0,le_rfl⟩

def turn (i n : ℕ) := if i = n then C.link i else silent A

theorem separate {i j n m : ℕ} (h : n ≠ m)
    (a : i = j ∨ m+1 < n) : Commute (C.turn i n).z (C.turn j m).z := by
  unfold turn
  split_ifs with p q
  · subst i j
    exact C.apart _ _ (a.resolve_left h)
  · exact Commute.one_right _
  · exact Commute.one_left _
  · exact Commute.one_left _

theorem local_cell {x : A} {k : ℕ} (h : ∀ n ≥ k, Commute x (C.link n).z)
    (i n : ℕ) (le : k ≤ n) : Commute x (C.turn i n).z := by
  unfold turn
  split_ifs with p
  · subst i
    exact h _ le
  · exact Commute.one_right _

def drive : Drive ℕ A where
  bond := C.turn
  disjoint i _ _ h := C.separate (Ne.symm h.ne) (.inl (rfl : i=i))
  separated _ _ _ _ h := C.separate (by omega) (.inr h)
  dense := C.dense.mono (by rintro x ⟨k,hk⟩; exact ⟨k,C.local_cell hk⟩)
  rate := 1
  rate_ge := by norm_num
  duration i := (C.link i).angle
  duration_ge i := (C.link i).positive
  amplitude i n := by
    rw [one_mul,turn]
    split
    · exact le_rfl
    · exact (C.link i).positive

theorem rest (i n : ℕ) (h : n ≤ i) (x : A) : C.drive.slab i n x = x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have a : (C.drive.bond i n).read x = x := by
      change (C.turn i n).read x = _
      rw [turn,if_neg (by omega : i ≠ n)]
      exact Turn.fixes _ (Commute.one_right _)
    unfold Drive.slab
    rw [List.range_succ,List.foldr_append,List.foldr_cons,List.foldr_nil,a]
    exact ih (by omega)

theorem held (n m : ℕ) (h : n ≤ m) (x : A) :
    C.drive.run (List.range m) n x = C.drive.run (List.range n) n x := by
  induction m,h using Nat.le_induction with
  | base => rfl
  | succ m hm ih =>
    unfold Drive.run
    rw [List.range_succ,List.foldr_append,List.foldr_cons,List.foldr_nil,C.rest _ _ hm]
    exact ih

theorem settles : C.drive.resolves List.range := by
  intro n ε he
  refine ⟨n,fun a ha b hb x => ?_⟩
  rw [C.held n a ha,C.held n b hb,dist_self]
  positivity

def schedule {T : ℝ} (t : ∀ n, C.drive.elapsed (List.range n) ≤ T) : Schedule ℕ A :=
  ⟨C.drive,List.range,T,t,C.settles⟩

end Train

namespace Chain
open SpatialLimit.Shift

theorem edge_disjoint {i j : ℕ} (h : j+1 < i) : Commute (S i) (S j) := by
  have h0 : swap i (edge j) = edge j := by
    rw [edge,map_sub,fixed i _ (by omega) (by omega),fixed i _ (by omega) (by omega)]
  have t : swap i * ket (edge j) (edge j) * swap i = ket (edge j) (edge j) := by
    have a := product (swap i) (edge j) (edge j)
    rwa [self,h0] at a
  have u : swap i * swap j * swap i = swap j := by
    change swap i * (1-ket (edge j) (edge j)) * swap i = 1-ket (edge j) (edge j)
    rw [mul_sub,mul_one,sub_mul,Shift.twice,t]
  change S i * S j = S j * S i
  apply Subtype.ext
  change swap i * swap j = swap j * swap i
  have a := congrArg (fun t => t * swap i) u
  change swap i * swap j * swap i * swap i = swap j * swap i at a
  rwa [mul_assoc _ (swap i) (swap i),Shift.twice,mul_one] at a

/-- Recover the support of the generators from stabilization of the
finite full exchanges; the limiting shift is not used as a dynamics. -/
theorem support (x : M) (h : x ∈ source) :
    ∃ j, ∀ n ≥ j, Commute x (S n) := by
  obtain ⟨y,_,t⟩ := stabilizes x h
  obtain ⟨j,hj⟩ := eventually_atTop.mp t
  refine ⟨j,fun n hn => ?_⟩
  have u : stages n (Shift.step n x) = stages n x :=
    (hj (n+1) (by omega)).trans (hj n hn).symm
  have a := (StarAlgEquiv.isometry (stages n)).injective u
  rw [implement] at a
  change x*S n = S n*x
  have b := congrArg (fun t => t*S n) a
  change S n*x*S n*S n = x*S n at b
  rw [mul_assoc _ (S n) (S n),S_unit,mul_one] at b
  exact b.symm

def turns : Train M where
  link i := ⟨S i,S_adj i,S_unit i,(1/2:ℝ)^(i+1),by positivity⟩
  apart _ _ h := edge_disjoint h
  dense := Shift.dense.mono (fun x hx => support _ hx)

theorem clock (m : ℕ) :
    turns.drive.elapsed (List.range m) = 1 - (1/2:ℝ)^m := by
  induction m with
  | zero => simp [Drive.elapsed]
  | succ m ih =>
    unfold Drive.elapsed at *
    rw [List.sum_range_succ,ih]
    change _ + (1/2:ℝ)^(m+1) = _
    rw [pow_succ]
    ring

theorem duration (m : ℕ) : turns.drive.elapsed (List.range m) ≤ 1 := by
  rw [clock]
  exact sub_le_self _ (by positivity)

def exampleSchedule := turns.schedule duration

local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M

def weak := exampleSchedule.mesh

theorem finite (n : ℕ) (x : M) :
    weak.cut n x = turns.drive.run (List.range n) n x := by
  apply tendsto_nhds_unique (weak.finite_limit n x)
  apply tendsto_nhds_of_eventually_eq
  filter_upwards [eventually_ge_atTop n] with m hm
  change turns.drive.strip.eval (List.range m) n x = _
  rw [Drive.read_forward,turns.held n m hm]

theorem restored (p : State M) (C : Joint.Channel M) (x l : ℝ) :
    determines weak.system.pull ∧
    gains weak.system.pull (read u) (read w) p C x l = 1/2 ∧
    gains Shift.system.pull (read u) (read w) p C x l = 0 :=
  ⟨weak.history.1,(weak.history.2 _ _ p C x l).trans initial,terminal_gain _ _ _ _⟩

end Chain

open scoped InnerProductSpace ComplexConjugate

namespace Chain
open SpatialLimit.Shift

local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M


theorem far_swap (n : ℕ) (h : 0 < n) : Commute Z (S n) := by
  have a : stages n (Shift.step n Z) = stages n Z := by
    change stages (n+1) Z = stages n Z
    cases n with
    | zero => omega
    | succ n => exact (mapped (n+1)).trans (mapped n).symm
  have b := (StarAlgEquiv.isometry (stages n)).injective a
  rw [implement] at b
  change Z*S n = S n*Z
  have c := congrArg (fun t => t*S n) b
  change S n*Z*S n*S n = Z*S n at c
  rw [mul_assoc _ (S n) (S n),S_unit,mul_one] at c
  exact c.symm

theorem original (B : Turn M) (h : B.z = S 0)
    (v : Intrinsic.Exchange.Ray H) (c : ℂ) (s : swap 0 v = c • (v:H))
    (a : ⟪(v:H),phase v⟫_ℂ = 0) : (read v).ev (B.read Z) = 0 := by
  let r := (B.rotor:Op)
  let t := (Real.cos B.angle:ℂ) + Complex.I * (Real.sin B.angle:ℂ) * c
  have e : r v = t • (v:H) := by
    unfold r Turn.rotor ClosedChannel.Pulse.gate
    rw [h]
    change (((Real.cos B.angle:ℂ) • (1:Op) +
      (Complex.I * (Real.sin B.angle:ℂ)) • swap 0) (v:H)) = _
    rw [ContinuousLinearMap.add_apply,ContinuousLinearMap.smul_apply,
      ContinuousLinearMap.one_apply,ContinuousLinearMap.smul_apply,s,smul_smul,← add_smul]
  change (⟪(v:H),(star r*phase*r) v⟫_ℂ).re = 0
  rw [ContinuousLinearMap.mul_apply,ContinuousLinearMap.mul_apply,Intrinsic.Exchange.move,
    e,map_smul,inner_smul_left,inner_smul_right,a,mul_zero,mul_zero,Complex.zero_re]

theorem balanced (B : Turn M) (h : B.z = S 0) :
    (read u).ev (B.read Z) = 0 ∧ (read w).ev (B.read Z) = 0 := by
  constructor
  · exact original B h u 1 (by simpa using good) opposite
  · have t : phase w = (u:H) := by
      change phase (phase u) = _
      rw [← ContinuousLinearMap.mul_apply,phase_twice,ContinuousLinearMap.one_apply]
    apply original B h w (-1) (by simpa using bad)
    rw [t,← inner_conj_symm,opposite,map_zero]

/-- A partial pulse at an observation event can have any nonnegative
duration. Interior pulses preserve the source expectation as well. -/
def partialTurn (i : ℕ) {t : ℝ} (h : 0 ≤ t) : Turn M :=
  ⟨S i,S_adj i,S_unit i,t,h⟩

theorem balance_first {t : ℝ} (h : 0 ≤ t) :
    (read u).ev ((partialTurn 0 h).read Z) = 0 ∧
    (read w).ev ((partialTurn 0 h).read Z) = 0 := balanced _ rfl

theorem balance_later {n : ℕ} (hn : 0 < n) {t : ℝ} (h : 0 ≤ t) :
    (partialTurn n h).read Z = Z := Turn.fixes _ (far_swap n hn)

theorem idle {i n : ℕ} (hi : 0 < i) : turns.drive.slab i n Z = Z := by
  rw [← Drive.agrees]
  exact turns.drive.local_fix i n Z (fun m _ => by
    change Commute Z (turns.turn i m).z
    unfold Train.turn
    split
    · exact far_swap i hi
    · exact Commute.one_right _)

theorem starts (n : ℕ) : turns.drive.slab 0 (n+1) Z = (turns.link 0).read Z := by
  induction n with
  | zero =>
    unfold Drive.slab
    simp [List.range_succ,turns,Train.drive,Train.turn]
  | succ n ih =>
    have e : (turns.drive.bond 0 (n+1)).read Z = Z := by
      change (turns.turn 0 (n+1)).read Z = _
      rw [Train.turn,if_neg (by omega : 0 ≠ n+1)]
      exact Turn.fixes _ (Commute.one_right _)
    unfold Drive.slab
    rw [List.range_succ,List.foldr_append,List.foldr_cons,List.foldr_nil,e]
    exact ih

theorem at_cut (n : ℕ) : weak.cut (n+1) Z = (turns.link 0).read Z := by
  rw [finite]
  suffices h : ∀ m, turns.drive.run (List.range (m+1)) (n+1) Z = (turns.link 0).read Z
    from h n
  intro m
  induction m with
  | zero => exact starts n
  | succ m ih =>
    unfold Drive.run
    rw [List.range_succ,List.foldr_append,List.foldr_cons,List.foldr_nil,
      idle (Nat.succ_pos m)]
    exact ih

theorem endpoint : weak.system.pull Z = (turns.link 0).read Z := by
  apply tendsto_nhds_unique (weak.forward Z)
  apply tendsto_nhds_of_eventually_eq
  filter_upwards [eventually_gt_atTop 0] with n hn
  cases n with
  | zero => omega
  | succ n => exact at_cut n

theorem weak_source {a : ℝ} (ha : 0 < a) :
    Source.data (restrictState (read u) weak.system.pull) Z a ∧
    Source.data (restrictState (read w) weak.system.pull) Z a := by
  have h := balanced (turns.link 0) rfl
  rw [← endpoint] at h
  exact ⟨Source.moments _ _ Z_adj Z_unit h.1 ha,Source.moments _ _ Z_adj Z_unit h.2 ha⟩

/-- Fixed readout of the source, opposite outcomes for the stored gain.
These are tests of the calibrated channel. The control energy has not
been derived from a microscopic matter action. -/
theorem comparison {a : ℝ} (ha : 0 < a) (p : State M) (C : Joint.Channel M) (x l : ℝ) :
    gains weak.system.pull (read u) (read w) p C x l = 1/2 ∧
    gains Shift.system.pull (read u) (read w) p C x l = 0 ∧
    Source.data (restrictState (read u) weak.system.pull) Z a ∧
    Source.data (restrictState (read w) weak.system.pull) Z a ∧
    Source.data (restrictState (read u) Shift.system.pull) Z a ∧
    Source.data (restrictState (read w) Shift.system.pull) Z a :=
  ⟨(restored p C x l).2.1,(restored p C x l).2.2,(weak_source ha).1,(weak_source ha).2,
    (stress ha 0).2.2⟩

end Chain

open scoped InnerProductSpace ComplexConjugate
namespace Wave
open SpatialLimit.Shift
open Chain (turns weak)

/-- The same finite schedule is used for both terminal sensitivities. -/
theorem alone (i n : ℕ) (x : M) :
    turns.drive.slab i n x = if i < n then (turns.link i).read x else x := by
  induction n with
  | zero => simp [Drive.slab]
  | succ n ih =>
    by_cases h : i=n
    · subst i
      rw [if_pos (Nat.lt_succ_self n)]
      have a : turns.drive.slab n (n+1) x =
          turns.drive.slab n n ((turns.link n).read x) := by
        have j : turns.drive.bond n n = turns.link n := if_pos rfl
        unfold Drive.slab
        rw [List.range_succ,List.foldr_append,List.foldr_cons,List.foldr_nil,j]
      exact a.trans (turns.rest _ _ le_rfl _)
    · have t : turns.drive.slab i (n+1) x = turns.drive.slab i n x := by
        have j : (turns.drive.bond i n).read x = x := by
          change (turns.turn i n).read x = _
          rw [Train.turn,if_neg h]
          exact Turn.fixes _ (Commute.one_right _)
        unfold Drive.slab
        rw [List.range_succ,List.foldr_append,List.foldr_cons,List.foldr_nil,j]
      rw [t,ih]
      split_ifs <;> first | rfl | omega

theorem earlier (n m : ℕ) (h : m ≤ n) (x : M) :
    turns.drive.run (List.range m) (n+1) x = turns.drive.run (List.range m) n x := by
  induction m generalizing x with
  | zero => rfl
  | succ m ih =>
    unfold Drive.run
    rw [List.range_succ,List.foldr_append,List.foldr_append,List.foldr_cons,
      List.foldr_cons,List.foldr_nil,List.foldr_nil,alone,alone,
      if_pos (by omega : m < n+1),if_pos (by omega : m < n)]
    exact ih (by omega) _

theorem next (n : ℕ) (x : M) :
    weak.cut (n+1) x = weak.cut n ((turns.link n).read x) := by
  rw [Chain.finite,Chain.finite,List.range_succ]
  unfold Drive.run
  rw [List.foldr_append,List.foldr_cons,List.foldr_nil,alone,if_pos (Nat.lt_succ_self n)]
  exact earlier _ _ le_rfl _

def V : ℕ → Op := Nat.rec (motive := fun _ => Op) 1
  (fun n g => ((turns.link n).rotor:Op) * g)

theorem matrix (n : ℕ) (x : M) :
    (weak.cut n x : Op) = star (V n) * (x:Op) * V n := by
  induction n generalizing x with
  | zero =>
    rw [Chain.finite]
    change (x:Op) = star (1:Op) * x * 1
    simp
  | succ n ih =>
    rw [next,ih]
    let w := ((turns.link n).rotor:Op)
    change star (V n) * (star w * x * w) * V n =
      star (w * V n) * x * (w * V n)
    rw [star_mul]
    simp only [mul_assoc]

def amp (m j k : ℕ) := ⟪e k,V m (e j)⟫_ℂ

def c (m : ℕ) : ℂ := Real.cos ((1/2:ℝ)^(m+1))
def s (m : ℕ) : ℂ := Complex.I * (Real.sin ((1/2:ℝ)^(m+1)) : ℂ)

theorem angle (m : ℕ) : c m ≠ 0 ∧ s m ≠ 0 := by
  have h : (1/2:ℝ)^(m+1) ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  have p : 0 < (1/2:ℝ)^(m+1) := by positivity
  have a := Real.cos_pos_of_mem_Ioo
    (show (1/2:ℝ)^(m+1) ∈ Ioo (-(Real.pi/2)) (Real.pi/2) from
      ⟨by linarith [Real.pi_gt_three],by linarith [Real.pi_gt_three]⟩)
  have b := Real.sin_pos_of_pos_of_lt_pi p (by linarith [Real.pi_gt_three])
  exact ⟨Complex.ofReal_ne_zero.mpr a.ne',mul_ne_zero Complex.I_ne_zero
    (Complex.ofReal_ne_zero.mpr b.ne')⟩

theorem evolve (m j k : ℕ) :
    amp (m+1) j k = c m * amp m j k + s m * ⟪swap m (e k),V m (e j)⟫_ℂ := by
  let y := V m (e j)
  change ⟪e k,(c m • (1:Op)+s m • swap m) y⟫_ℂ = _
  rw [ContinuousLinearMap.add_apply,ContinuousLinearMap.smul_apply,
    ContinuousLinearMap.smul_apply,ContinuousLinearMap.one_apply,inner_add_right,
    inner_smul_right,inner_smul_right,← self m,Intrinsic.Exchange.move,self m]
  rfl

theorem initial (j k : ℕ) : amp 0 j k = if k=j then 1 else 0 := orth k j

theorem ahead {m j k : ℕ} (h : m < k) (t : j < k) : amp m j k = 0 := by
  induction m with
  | zero => rw [initial,if_neg (Ne.symm t.ne)]
  | succ m ih =>
    rw [evolve,fixed m k (by omega) (by omega)]
    change c m * amp m j k + s m * amp m j k = _
    simp only [ih (by omega),mul_zero,add_zero]

theorem border (m j : ℕ) (h : j ≤ m) :
    amp (m+1) j (m+1) = s m * amp m j m := by
  rw [evolve,Shift.back,ahead (by omega) (by omega),mul_zero,zero_add]
  rfl

theorem behind (m j : ℕ) (h : j ≤ m) :
    amp (m+1) j m = c m * amp m j m := by
  rw [evolve,sends]
  change c m * amp m j m + s m * amp m j (m+1) = _
  rw [ahead (k:=m+1) (by omega) (by omega),mul_zero,add_zero]

theorem front (m : ℕ) : amp m 0 m ≠ 0 := by
  induction m with
  | zero => simp [initial]
  | succ m ih => rw [border _ _ (Nat.zero_le _)]; exact mul_ne_zero (angle m).2 ih

theorem second {m : ℕ} (h : 0 < m) : amp m 1 m ≠ 0 := by
  induction m,h using Nat.le_induction with
  | base =>
    rw [evolve 0 1 1,Shift.back,initial]
    change c 0 * (if (1:ℕ)=1 then 1 else 0) + s 0 * amp 0 1 0 ≠ 0
    simpa [initial] using (angle 0).1
  | succ m hm ih => rw [border _ _ hm]; exact mul_ne_zero (angle m).2 ih

def site (k : ℕ) : M := ⟨mat k k,D.le_topologicalClosure (entry k k)⟩

theorem disjoint {i k : ℕ} (h : k < i) : Commute (site k) (S i) := by
  have a := product (swap i) (e k) (e k)
  rw [self,fixed i _ (by omega) (by omega)] at a
  have b := congrArg (fun x => x * swap i) a
  change swap i * ket (e k) (e k) * swap i * swap i = ket (e k) (e k) * swap i at b
  rw [mul_assoc _ (swap i) (swap i),Shift.twice,mul_one] at b
  change site k * S i = S i * site k
  exact Subtype.ext b.symm

theorem stable (k m : ℕ) (h : k+1 ≤ m) :
    weak.cut m (site k) = weak.cut (k+1) (site k) := by
  induction m,h using Nat.le_induction with
  | base => rfl
  | succ m hm ih =>
    have g : Commute (site k) (turns.link m).z := disjoint hm
    rw [next,Turn.fixes _ g,ih]

theorem limit (k : ℕ) :
    weak.transport (site k) = weak.cut (k+1) (site k) :=
  tendsto_nhds_unique (weak.forward _) (tendsto_nhds_of_eventually_eq
    ((eventually_ge_atTop (k+1)).mono (fun m h => stable k m h)))

theorem coefficient (k : ℕ) :
    ⟪e 0,(weak.transport (site k):Op) (e 1)⟫_ℂ =
      amp (k+1) 1 k * conj (amp (k+1) 0 k) := by
  rw [limit,matrix]
  let v := V (k+1)
  change ⟪e 0,(star v * ket (e k) (e k) * v) (e 1)⟫_ℂ = _
  rw [ContinuousLinearMap.mul_apply,ContinuousLinearMap.mul_apply,Intrinsic.Exchange.move,
    ket_apply,inner_smul_right,← inner_conj_symm (v (e 0)) (e k)]
  rfl

theorem offdiag {k : ℕ} (h : 0 < k) :
    ⟪e 0,(weak.transport (site k):Op) (e 1)⟫_ℂ ≠ 0 := by
  rw [coefficient,behind k 1 h,behind k 0 (by omega)]
  exact mul_ne_zero (mul_ne_zero (angle k).1 (second h))
    ((map_ne_zero _).mpr (mul_ne_zero (angle k).1 (front k)))

theorem projection_detects {T : M} (h : Commute (site 0) T) :
    ⟪e 0,(T:Op) (e 1)⟫_ℂ = 0 := by
  have a : ket (e 0) (e 0) * (T:Op) = (T:Op) * ket (e 0) (e 0) :=
    congrArg (fun t : M => (t:Op)) h.eq
  have b := congrArg (fun t : Op => t (e 1)) a
  change (ket (e 0) (e 0) * (T:Op)) (e 1) = ((T:Op) * ket (e 0) (e 0)) (e 1) at b
  rw [ContinuousLinearMap.mul_apply,ContinuousLinearMap.mul_apply,
    ket_apply,ket_apply,orth,if_neg (by norm_num : (0:ℕ) ≠ 1),zero_smul,map_zero] at b
  have u : e 0 ≠ 0 := by
    intro z
    have e' := norm_e 0
    rw [z,norm_zero] at e'
    norm_num at e'
  exact (smul_eq_zero.mp b).resolve_right u

theorem from_phase (x y : A) (a : x*(1-(y+y)) = (1-(y+y))*x) : Commute x y := by
  rw [mul_sub,sub_mul,mul_one,one_mul,mul_add,add_mul] at a
  have b := sub_right_inj.mp a
  rw [← two_smul ℂ,← two_smul ℂ] at b
  have u := congrArg ((2:ℂ)⁻¹ • ·) b
  simpa only [inv_smul_smul₀ (by norm_num : (2:ℂ) ≠ 0)] using u

/-- Strictly positive response at every positive distance.
Thus none of the finite causal radii of the exact support test works. -/
theorem positive {k : ℕ} (h : 0 < k) :
    0 < response (site 0) (weak.transport (far k)) := by
  apply norm_pos_iff.mpr
  intro z
  have a := sub_eq_zero.mp z
  have f : far k = 1-(site k+site k) := Subtype.ext rfl
  rw [f,map_sub,map_one,map_add] at a
  exact offdiag h (projection_detects (from_phase _ _ a))

theorem vanishing :
    Tendsto (fun k => response (site 0) (weak.transport (far k))) atTop (𝓝 0) := by
  simp_rw [← response_move]
  exact remote _

local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M

theorem both (p : State M) (C : Joint.Channel M) (x l : ℝ) :
    (∀ k > 0, 0 < response (site 0) (weak.transport (far k))) ∧
    Tendsto (fun k => response (site 0) (weak.transport (far k))) atTop (𝓝 0) ∧
    determines weak.system.pull ∧ gains weak.system.pull (read u) (read w) p C x l = 1/2 :=
  ⟨fun _ h => positive h,vanishing,(Chain.restored p C x l).1,(Chain.restored p C x l).2.1⟩

end Wave

end SymmetryOrder.Propagation

#print axioms SymmetryOrder.Propagation.commute_back
#print axioms SymmetryOrder.Propagation.Strip.local_back
#print axioms SymmetryOrder.Propagation.Strip.empty
#print axioms SymmetryOrder.Propagation.Strip.head
#print axioms SymmetryOrder.Propagation.Strip.append
#print axioms SymmetryOrder.Propagation.Strip.reverse
#print axioms SymmetryOrder.Propagation.Strip.budget_back
#print axioms SymmetryOrder.Propagation.Strip.budget_ge
#print axioms SymmetryOrder.Propagation.Strip.budget_head
#print axioms SymmetryOrder.Propagation.Strip.inner_fixed
#print axioms SymmetryOrder.Propagation.Strip.near
#print axioms SymmetryOrder.Propagation.Strip.scale
#print axioms SymmetryOrder.Propagation.Strip.step
#print axioms SymmetryOrder.Propagation.Strip.mono
#print axioms SymmetryOrder.Propagation.Strip.add_cost
#print axioms SymmetryOrder.Propagation.Strip.decay
#print axioms SymmetryOrder.Propagation.Strip.two_sides
#print axioms SymmetryOrder.Propagation.tuned_back
#print axioms SymmetryOrder.Propagation.tuned_regular
#print axioms SymmetryOrder.Propagation.recovery
#print axioms SymmetryOrder.Propagation.reverse_limit
#print axioms SymmetryOrder.Propagation.Mesh.finite_limit
#print axioms SymmetryOrder.Propagation.Mesh.finite_back
#print axioms SymmetryOrder.Propagation.Mesh.increment
#print axioms SymmetryOrder.Propagation.Mesh.both
#print axioms SymmetryOrder.Propagation.Mesh.reversible
#print axioms SymmetryOrder.Propagation.Mesh.forward
#print axioms SymmetryOrder.Propagation.Mesh.backward
#print axioms SymmetryOrder.Propagation.Mesh.tails
#print axioms SymmetryOrder.Propagation.Mesh.history
#print axioms SymmetryOrder.Propagation.Mesh.past
#print axioms SymmetryOrder.Propagation.Mesh.exterior
#print axioms SymmetryOrder.Propagation.Mesh.realize
#print axioms SymmetryOrder.Propagation.Mesh.distant
#print axioms SymmetryOrder.Propagation.Mesh.survey
#print axioms SymmetryOrder.Propagation.Turn.star_left
#print axioms SymmetryOrder.Propagation.Turn.fixes
#print axioms SymmetryOrder.Propagation.Turn.switches
#print axioms SymmetryOrder.Propagation.Turn.length
#print axioms SymmetryOrder.Propagation.Turn.jump
#print axioms SymmetryOrder.Propagation.Turn.compute
#print axioms SymmetryOrder.Propagation.Drive.extend
#print axioms SymmetryOrder.Propagation.Drive.agrees
#print axioms SymmetryOrder.Propagation.Drive.local_fix
#print axioms SymmetryOrder.Propagation.Drive.read_forward
#print axioms SymmetryOrder.Propagation.Drive.charge
#print axioms SymmetryOrder.Propagation.Drive.localAt
#print axioms SymmetryOrder.Propagation.Drive.radius
#print axioms SymmetryOrder.Propagation.Drive.history
#print axioms SymmetryOrder.Propagation.Schedule.survey
#print axioms SymmetryOrder.Propagation.accumulate
#print axioms SymmetryOrder.Propagation.Mesh.outer
#print axioms SymmetryOrder.Propagation.Mesh.together_local
#print axioms SymmetryOrder.Propagation.Mesh.together
#print axioms SymmetryOrder.Propagation.Mesh.simultaneous
#print axioms SymmetryOrder.Propagation.Strip.no_jump
#print axioms SymmetryOrder.Propagation.Strip.stable
#print axioms SymmetryOrder.Propagation.Mesh.spatial_bijective
#print axioms SymmetryOrder.Propagation.Mesh.full_limit
#print axioms SymmetryOrder.Propagation.Mesh.refine_full
#print axioms SymmetryOrder.Propagation.Mesh.interchange
#print axioms SymmetryOrder.Propagation.Scores.hi
#print axioms SymmetryOrder.Propagation.Scores.off
#print axioms SymmetryOrder.Propagation.Scores.nil
#print axioms SymmetryOrder.Propagation.Scores.perfect
#print axioms SymmetryOrder.Propagation.Scores.scale
#print axioms SymmetryOrder.Propagation.Scores.split
#print axioms SymmetryOrder.Propagation.Scores.two
#print axioms SymmetryOrder.Propagation.Scores.mean
#print axioms SymmetryOrder.Propagation.Scores.fluctuation
#print axioms SymmetryOrder.Propagation.Scores.perturb
#print axioms SymmetryOrder.Propagation.Scores.rate
#print axioms SymmetryOrder.Propagation.Mesh.predict
#print axioms SymmetryOrder.Propagation.price
#print axioms SymmetryOrder.Propagation.uniform_obstruction
#print axioms SymmetryOrder.Propagation.Chain.diagonal
#print axioms SymmetryOrder.Propagation.Chain.distance
#print axioms SymmetryOrder.Propagation.Chain.score
#print axioms SymmetryOrder.Propagation.Chain.lower
#print axioms SymmetryOrder.Propagation.Chain.obstruction
#print axioms SymmetryOrder.Propagation.Chain.allows_zero
#print axioms SymmetryOrder.Propagation.Chain.invariant
#print axioms SymmetryOrder.Propagation.Chain.equal
#print axioms SymmetryOrder.Propagation.Chain.range_score
#print axioms SymmetryOrder.Propagation.Chain.region
#print axioms SymmetryOrder.Propagation.Chain.regional_gains
#print axioms SymmetryOrder.Propagation.Chain.fixed_range
#print axioms SymmetryOrder.Propagation.Chain.unlimited
#print axioms SymmetryOrder.Propagation.Chain.follow
#print axioms SymmetryOrder.Propagation.Chain.different
#print axioms SymmetryOrder.Propagation.Train.separate
#print axioms SymmetryOrder.Propagation.Train.local_cell
#print axioms SymmetryOrder.Propagation.Train.rest
#print axioms SymmetryOrder.Propagation.Train.held
#print axioms SymmetryOrder.Propagation.Train.settles
#print axioms SymmetryOrder.Propagation.Chain.edge_disjoint
#print axioms SymmetryOrder.Propagation.Chain.support
#print axioms SymmetryOrder.Propagation.Chain.clock
#print axioms SymmetryOrder.Propagation.Chain.duration
#print axioms SymmetryOrder.Propagation.Chain.finite
#print axioms SymmetryOrder.Propagation.Chain.restored
#print axioms SymmetryOrder.Propagation.Chain.far_swap
#print axioms SymmetryOrder.Propagation.Chain.original
#print axioms SymmetryOrder.Propagation.Chain.balanced
#print axioms SymmetryOrder.Propagation.Chain.balance_first
#print axioms SymmetryOrder.Propagation.Chain.balance_later
#print axioms SymmetryOrder.Propagation.Chain.idle
#print axioms SymmetryOrder.Propagation.Chain.starts
#print axioms SymmetryOrder.Propagation.Chain.at_cut
#print axioms SymmetryOrder.Propagation.Chain.endpoint
#print axioms SymmetryOrder.Propagation.Chain.weak_source
#print axioms SymmetryOrder.Propagation.Chain.comparison
#print axioms SymmetryOrder.Propagation.Wave.alone
#print axioms SymmetryOrder.Propagation.Wave.earlier
#print axioms SymmetryOrder.Propagation.Wave.next
#print axioms SymmetryOrder.Propagation.Wave.matrix
#print axioms SymmetryOrder.Propagation.Wave.angle
#print axioms SymmetryOrder.Propagation.Wave.evolve
#print axioms SymmetryOrder.Propagation.Wave.initial
#print axioms SymmetryOrder.Propagation.Wave.ahead
#print axioms SymmetryOrder.Propagation.Wave.border
#print axioms SymmetryOrder.Propagation.Wave.behind
#print axioms SymmetryOrder.Propagation.Wave.front
#print axioms SymmetryOrder.Propagation.Wave.second
#print axioms SymmetryOrder.Propagation.Wave.disjoint
#print axioms SymmetryOrder.Propagation.Wave.stable
#print axioms SymmetryOrder.Propagation.Wave.limit
#print axioms SymmetryOrder.Propagation.Wave.coefficient
#print axioms SymmetryOrder.Propagation.Wave.offdiag
#print axioms SymmetryOrder.Propagation.Wave.projection_detects
#print axioms SymmetryOrder.Propagation.Wave.from_phase
#print axioms SymmetryOrder.Propagation.Wave.positive
#print axioms SymmetryOrder.Propagation.Wave.vanishing
#print axioms SymmetryOrder.Propagation.Wave.both
