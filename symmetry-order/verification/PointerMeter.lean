import UniformTube

/-!
# Local rates from the statistics of the powered controller and clock

Each alternative is probed separately with the same finite quantum
instrument. The normal source still uses coherent working amplitudes.
The coefficient in the rate estimate is a squared Hellinger distance.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Pointer

open Real

/-- Cauchy–Schwarz in terms of the symmetric interference. Positivity
alone suffices, including a dark arm. -/
theorem quadratic {x a b : ℝ} (hb : 0 ≤ b)
    (h : ∀ t : ℝ, t * |x| ≤ a + t^2 * b) : x^2 ≤ 4*a*b := by
  rcases hb.eq_or_lt with r|r
  · have e : |x| = 0 := by
      by_contra w
      have u := h ((a+1)/|x|)
      rw [div_mul_cancel₀ _ w,← r,mul_zero,add_zero] at u
      linarith
    rw [abs_eq_zero.mp e,← r]
    simp
  · have u := h (|x|/(2*b))
    field_simp at u
    nlinarith [sq_abs x]

theorem fringe (ω : State A) (a b : A) :
    |ave ω (mix a b)| ≤ 2*√(ave ω (sq a))*√(ave ω (sq b)) := by
  have x : 0 ≤ ave ω (sq a) := ω.positive a
  have y : 0 ≤ ave ω (sq b) := ω.positive b
  have h := quadratic y (mix_bound ω a b)
  have k : |ave ω (mix a b)| ^ 2 ≤ (2*√(ave ω (sq a))*√(ave ω (sq b))) ^ 2 := by
    rw [sq_abs,mul_pow,mul_pow,Real.sq_sqrt x,Real.sq_sqrt y]
    linarith
  exact le_of_sq_le_sq k (by positivity)

/-- The representation uses a general finite Kraus family. Individual
operations need not be projections or commute with the amplitudes. -/
structure Meter (A : Type*) [CStarAlgebra A] (ι : Type*) [Fintype ι] where
  z : ι → A
  complete : ∑ i, star (z i) * z i = 1

variable {ι : Type*} [Fintype ι]

theorem sa_sum (Y : ι → selfAdjoint A) :
    ((∑ i, Y i : selfAdjoint A) : A) = ∑ i, (Y i : A) :=
  map_sum (selfAdjoint A).subtype Y Finset.univ

namespace Meter
variable (M : Meter A ι)

theorem resolution (a b : A) :
    ∑ i, star (M.z i * a) * (M.z i * b) = star a * b := by
  simp only [star_mul,mul_assoc,← Finset.mul_sum]
  simp only [← mul_assoc,← Finset.sum_mul,M.complete,one_mul]

theorem totals (a : A) : ∑ i, sq (M.z i * a) = sq a := by
  apply Subtype.ext
  change ((∑ i, sq (M.z i * a) : selfAdjoint A) : A) = _
  rw [sa_sum]
  exact M.resolution a a

theorem coherent (a b : A) : ∑ i, mix (M.z i * a) (M.z i * b) = mix a b := by
  apply Subtype.ext
  rw [sa_sum]
  simp only [mix,Finset.sum_add_distrib,M.resolution]

end Meter

theorem sum_ave (ω : State A) (Y : ι → selfAdjoint A) :
    ave ω (∑ i, Y i) = ∑ i, ave ω (Y i) := by
  simp only [ave,sa_sum,map_sum]

/-- Conditional pointer statistics. If an alternative is dark its
conditional probabilities are arbitrary. No division by zero occurs. -/
structure Law (ι : Type*) [Fintype ι] where
  p : ι → ℝ
  nn : ∀ i, 0 ≤ p i
  total : ∑ i, p i = 1

namespace Law
variable (p q : Law ι)

def affinity := ∑ i, √(p.p i) * √(q.p i)
def gap := 1 - p.affinity q

theorem difference :
    ∑ i, (√(p.p i) - √(q.p i))^2 = 2 * p.gap q := by
  simp only [sub_sq,Real.sq_sqrt (p.nn _),Real.sq_sqrt (q.nn _),Finset.sum_add_distrib,
    Finset.sum_sub_distrib,mul_assoc,← Finset.mul_sum,p.total,q.total,gap,affinity]
  ring

theorem nonneg : 0 ≤ p.gap q := by
  have h := p.difference q
  have d : 0 ≤ ∑ i, (√(p.p i) - √(q.p i))^2 :=
    Finset.sum_nonneg fun _ _ => sq_nonneg _
  linarith

theorem zero : p.gap q = 0 ↔ p.p = q.p := by
  constructor
  · intro e
    have h := p.difference q
    rw [e,mul_zero,Finset.sum_eq_zero_iff_of_nonneg (fun _ _ => sq_nonneg _)] at h
    ext i
    have k := sub_eq_zero.mp (sq_eq_zero_iff.mp (h i (Finset.mem_univ _)))
    exact (Real.sqrt_inj (p.nn i) (q.nn i)).mp k
  · intro h
    have w := p.difference q
    simp only [h,sub_self,ne_eq,OfNat.ofNat_ne_zero,not_false_eq_true,zero_pow,
      Finset.sum_const_zero] at w
    linarith

theorem positive : 0 < p.gap q ↔ p.p ≠ q.p := by
  rw [Ne,← p.zero,← Ne]
  exact ⟨ne_of_gt,fun h => lt_of_le_of_ne (p.nonneg q) h.symm⟩

end Law

/-- The two tests use the normal joint state. Only the selected
amplitude is exposed to the pointer in a calibration run. -/
structure Trials (s : Source A) (ω : State A) (p q : Law ι) where
  read : Meter A ι
  left : ∀ i, ave ω (sq (read.z i * s.c)) = ave ω (sq s.c) * p.p i
  right : ∀ i, ave ω (sq (read.z i * (s.B*s.k))) = ave ω (sq s.k) * q.p i

namespace Trials
variable {s : Source A} {ω : State A} {p q : Law ι} (L : Trials s ω p q)

def scale (s : Source A) (ω : State A) :=
  2 * √(ave ω (sq s.c)) * √(ave ω (sq s.k))

theorem split (u : ℝ) : |s.split ω u| ≤ scale s ω := by
  rw [Source.measured,abs_neg]
  exact fringe ω s.c s.k

include L

theorem each (i : ι) :
    |ave ω (mix (L.read.z i * s.c) (L.read.z i * (s.B*s.k)))| ≤
      scale s ω * (√(p.p i) * √(q.p i)) := by
  have a : 0 ≤ ave ω (sq s.c) := ω.positive _
  have b : 0 ≤ ave ω (sq s.k) := ω.positive _
  apply (fringe _ _ _).trans_eq
  rw [L.left,L.right,Real.sqrt_mul a,Real.sqrt_mul b,scale]
  ring

theorem visibility :
    |ave ω (mix s.c (s.B*s.k))| ≤ scale s ω * p.affinity q := by
  rw [← L.read.coherent,sum_ave,Law.affinity,Finset.mul_sum]
  exact (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => L.each i)

omit L in
theorem residual (p q : Law ι) (s : Source A) (ω : State A) (u : ℝ) :
    s.actual ω u - ave ω (sq s.d) - (u+p.gap q) * |s.split ω u| =
    (√(ave ω (sq s.c)) - (1+u)*√(ave ω (sq s.k)))^2 +
    (ave ω (mix s.c (s.B*s.k)) + scale s ω * p.affinity q) +
    (u+p.gap q) * (scale s ω - |s.split ω u|) := by
  have a : 0 ≤ ave ω (sq s.c) := ω.positive _
  have b : 0 ≤ ave ω (sq s.k) := ω.positive _
  rw [s.expand,sub_sq,mul_pow,sq_sqrt a,sq_sqrt b,Law.gap,scale]
  ring

/-- The residual consists of amplitude imbalance, unused visibility
and imperfect alignment in the two tests of the relative phase. -/
theorem bound {u : ℝ} (hu : 0 ≤ u) :
    ave ω (sq s.d) + (u+p.gap q) * |s.split ω u| ≤ s.actual ω u := by
  have j : 0 ≤ ave ω (mix s.c (s.B*s.k)) + scale s ω * p.affinity q :=
    by linarith [L.visibility,neg_le_abs (ave ω (mix s.c (s.B*s.k)))]
  have r := mul_nonneg (add_nonneg hu (p.nonneg q))
    (sub_nonneg.mpr (split (s := s) (ω := ω) u))
  rw [← sub_nonneg,← sub_sub,residual p q s ω u]
  exact add_nonneg (add_nonneg (sq_nonneg _) j) r

end Trials

namespace Meter

/-- The measured power of the working pair resolved at one pointer
outcome. The normal source is obtained by adding all those powers. -/
def channel (M : Meter A ι) (s : Source A) (u : ℝ) (i : ι) :=
  sq (M.z i * s.d) + sq (M.z i * (s.c + s.B*s.k)) +
    (u*(u+2)) • sq (M.z i * (s.B*s.k))

theorem sum_channels (M : Meter A ι) (s : Source A) (u : ℝ) :
    ∑ i, M.channel s u i = (s.arms u).all := by
  simp only [channel,Finset.sum_add_distrib,← Finset.smul_sum,M.totals,s.norm_clock,
    sq_add,Arms.all,Arms.load,Source.arms,one_smul]
  have h : (1+u)^2 = 1+u*(u+2) := by ring
  rw [h,add_smul,one_smul]
  abel

def load (M : Meter A ι) (s : Source A) (u : ℝ) (g : ι → ℝ) :=
  ∑ i, g i • M.channel s u i

theorem normal (M : Meter A ι) (s : Source A) (ω : State A) (u : ℝ) :
    ave ω (M.load s u fun _ => 1) = s.actual ω u := by
  simp only [load,one_smul,sum_channels,Source.actual]

theorem gains (M : Meter A ι) (s : Source A) (ω : State A) (u : ℝ) (g : ι → ℝ)
    (b : Bench A) {E : Type*} [AddCommGroup E] [Module ℝ E]
    (P : Experiment E) (a l : ℝ) :
    let C := b.channel (M.load s u g)
    Joint.S ω C P a l = P.I / (1+Joint.price ω C a l) ∧
    Joint.O ω C P a l = Joint.price ω C a l * P.I / (1+Joint.price ω C a l) ∧
    Joint.S ω C P a l + Joint.O ω C P a l = P.I :=
  Joint.formulas _ _ _ _ _

end Meter

namespace Sharp
open Intrinsic.Exchange
open scoped InnerProductSpace ComplexConjugate

abbrev Space (ι : Type*) := EuclideanSpace ℂ ι

variable (p q : Law ι)

def vector : Space ι := WithLp.toLp 2 (fun i => (√(p.p i):ℂ))

theorem size : ‖vector p‖ = 1 := by
  rw [PiLp.norm_eq_of_L2]
  simp only [vector,PiLp.toLp_apply,Complex.norm_real,Real.norm_of_nonneg (sqrt_nonneg _),
    sq_sqrt (p.nn _),p.total,Real.sqrt_one]

def input : Ray (Space ι) := ⟨_,size p⟩

theorem pairing : ⟪vector p,vector q⟫_ℂ = (p.affinity q:ℂ) := by
  simp only [Law.affinity,PiLp.inner_apply,RCLike.inner_apply,vector,PiLp.toLp_apply,
    Complex.conj_ofReal,Complex.ofReal_sum,Complex.ofReal_mul,mul_comm]

def flip : Space ι ≃ₗᵢ[ℂ] Space ι :=
  (Submodule.span ℂ {vector p + vector q}).reflection

def B : Op (Space ι) := (flip p q).toContinuousLinearEquiv.toContinuousLinearMap

theorem twice (x : Space ι) : B p q (B p q x) = x :=
  Submodule.reflection_reflection (Submodule.span ℂ {vector p + vector q}) x

theorem unit : B p q * B p q = 1 := ContinuousLinearMap.ext (twice p q)

theorem self : star (B p q) = B p q := by
  apply ContinuousLinearMap.ext
  intro x
  apply ext_inner_left ℂ
  intro y
  rw [move]
  have h := (flip p q).inner_map_map y (B p q x)
  change ⟪B p q y,B p q (B p q x)⟫_ℂ = _ at h
  rwa [twice] at h

theorem sends : B p q (vector p) = vector q := by
  have r := pairing p q
  have t : ⟪vector q,vector p⟫_ℂ = (p.affinity q:ℂ) := by
    rw [← inner_conj_symm,r,Complex.conj_ofReal]
  have a : 0 ≤ p.affinity q := Finset.sum_nonneg (fun _ _ => by positivity)
  let z := vector p + vector q
  have d : 2 * ⟪z,vector p⟫_ℂ / ⟪z,z⟫_ℂ = 1 := by
    have c : ⟪z,z⟫_ℂ = 1 + p.affinity q + (p.affinity q:ℂ) + 1 := by
      unfold z
      rw [inner_add_left,inner_add_right,inner_add_right,r,t,
        show ⟪vector p,vector p⟫_ℂ = 1 from Intrinsic.Exchange.value (input p),
        show ⟪vector q,vector q⟫_ℂ = 1 from Intrinsic.Exchange.value (input q)]
      ring
    have n : 1 + (p.affinity q:ℂ) + (p.affinity q:ℂ) + 1 ≠ 0 := by
      exact_mod_cast (show 1 + p.affinity q + p.affinity q + 1 ≠ 0 by linarith)
    rw [c,div_eq_iff n]
    unfold z
    rw [inner_add_left,t,show ⟪vector p,vector p⟫_ℂ = 1 from Intrinsic.Exchange.value (input p)]
    ring
  change (Submodule.span ℂ {z}).reflection (vector p) = vector q
  rw [Submodule.reflection_singleton_apply,two_smul,← add_smul,← two_mul,← mul_div_assoc,← inner_self_eq_norm_sq_to_K,d,one_smul]
  exact add_sub_cancel_left _ _

theorem mean : (ray (input p)).ev (B p q) = p.affinity q := by
  change (⟪vector p,B p q (vector p)⟫_ℂ).re = _
  rw [sends,pairing,Complex.ofReal_re]

variable [DecidableEq ι]

def point (i : ι) : Ray (Space ι) :=
  ⟨EuclideanSpace.single i 1,by rw [EuclideanSpace.norm_single,norm_one]⟩

theorem coordinate (i : ι) (x : Space ι) :
    rank (point i) x = x i • (EuclideanSpace.single i 1) := by
  simp [Intrinsic.Exchange.image,point,EuclideanSpace.inner_single_left]

theorem projector (i : ι) : star (rank (point i)) * rank (point i) = rank (point i) := by
  rw [hermitian]
  apply ContinuousLinearMap.ext
  intro x
  rw [ContinuousLinearMap.mul_apply,Intrinsic.Exchange.image,Intrinsic.Exchange.image,
    inner_smul_right,Intrinsic.Exchange.value,mul_one]

def counter : Meter (Op (Space ι)) ι where
  z i := rank (point i)
  complete := by
    simp only [projector]
    apply ContinuousLinearMap.ext
    intro x
    rw [ContinuousLinearMap.sum_apply,ContinuousLinearMap.one_apply]
    apply PiLp.ext
    intro j
    change EuclideanSpace.proj j (∑ i, rank (point i) x) = _
    rw [map_sum]
    change ∑ i, rank (point i) x j = _
    simp [coordinate,PiLp.smul_apply,EuclideanSpace.single_apply]

theorem reads (i : ι) : ‖counter.z i (vector p)‖^2 = p.p i := by
  rw [counter,coordinate,norm_smul,EuclideanSpace.norm_single,norm_one,mul_one]
  simp only [vector,PiLp.toLp_apply,Complex.norm_real,Real.norm_of_nonneg (sqrt_nonneg _),
    sq_sqrt (p.nn _)]

def source (u d k : ℝ) : Source (Op (Space ι)) :=
  Source.basic (B p q) (self p q) (unit p q) d (-(1+u)*k) k

omit [DecidableEq ι] in
theorem equality (u d k : ℝ) (hu : 0 ≤ u) :
    let s := source p q u d k
    let ω := ray (input p)
    s.split ω u = 2*(1+u)*k^2 ∧
    s.actual ω u = ave ω (sq s.d) + (u+p.gap q)*|s.split ω u| := by
  dsimp only [source]
  obtain ⟨a,b⟩ := Source.eval_basic (ray (input p)) (self p q) (unit p q) d (-(1+u)*k) k u
  rw [a,b,mean,show -(2 * (-(1+u)*k)*k) = 2*(1+u)*k^2 by ring,
    abs_of_nonneg (by positivity : 0 ≤ 2*(1+u)*k^2)]
  simp only [Source.basic,Source.sq_scalar,Law.gap]
  exact ⟨trivial,by ring⟩

theorem extract (ω : State A) (a b : A) (r : ℝ) :
    ave ω (sq (a*(b*(r • (1:A))))) = r^2*ω.ev (star (a*b)*(a*b)) := by
  rw [mul_smul_comm,mul_one,mul_smul_comm,sq_scaled,ave_mul]
  rfl

def calibration (u d k : ℝ) :
    Trials (source p q u d k) (ray (input p)) p q where
  read := counter
  left i := by
    let t := -(1+u)*k
    change ave _ (sq (counter.z i * (t • (1:Op (Space ι))))) =
      ave _ (sq (t • (1:Op (Space ι)))) * p.p i
    rw [Source.sq_scalar,← one_mul (t • (1:Op (Space ι))),extract,mul_one,ray_sq]
    change _ * ‖counter.z i (vector p)‖^2 = _
    rw [reads]
  right i := by
    change ave _ (sq (counter.z i * (B p q * (k • (1:Op (Space ι)))))) =
      ave _ (sq (k • (1:Op (Space ι)))) * q.p i
    rw [Source.sq_scalar,extract,ray_sq,ContinuousLinearMap.mul_apply]
    change _ * ‖counter.z i (B p q (vector p))‖^2 = _
    rw [sends,reads]

/-- Optimality for every pair of finite laws, not just for
perfectly distinct or identical records. -/
theorem maximal {u r : ℝ} (hu : 0 ≤ u)
    (h : ∀ (s : Source (Op (Space ι))) (ω : State (Op (Space ι))), Trials s ω p q →
      ave ω (sq s.d) + r*|s.split ω u| ≤ s.actual ω u) : r ≤ u + p.gap q := by
  have a := h _ _ (calibration p q u 1 1)
  have e := equality p q u 1 1 hu
  rw [e.2,add_le_add_iff_left,e.1] at a
  exact le_of_mul_le_mul_right a (abs_pos.mpr (by positivity))

end Sharp

namespace Law
variable {κ : Type*} [Fintype κ]

/-- A single stochastic readout applied to both preparations. -/
def report (p : Law ι) (R : ι → Law κ) : Law κ where
  p j := ∑ i, p.p i * (R i).p j
  nn _ := Finset.sum_nonneg fun i _ => mul_nonneg (p.nn i) ((R i).nn _)
  total := by
    rw [Finset.sum_comm]
    simp only [← Finset.mul_sum,Law.total,mul_one]

theorem coarser (p q : Law ι) (R : ι → Law κ) :
    (p.report R).gap (q.report R) ≤ p.gap q := by
  apply sub_le_sub_left
  have a (j : κ) : ∑ i, (√(p.p i) * √(q.p i)) * (R i).p j ≤
      √((p.report R).p j) * √((q.report R).p j) := by
    have b := Real.sum_sqrt_mul_sqrt_le Finset.univ
      (fun i => mul_nonneg (p.nn i) ((R i).nn j)) (fun i => mul_nonneg (q.nn i) ((R i).nn j))
    apply le_trans _ b
    apply Finset.sum_le_sum
    intro i _
    rw [Real.sqrt_mul (p.nn i),Real.sqrt_mul (q.nn i),mul_mul_mul_comm,
      ← pow_two,sq_sqrt ((R i).nn j)]
  have h := Finset.sum_le_sum (s := Finset.univ) (fun j _ => a j)
  rw [Finset.sum_comm] at h
  simpa only [← Finset.mul_sum,Law.total,mul_one,Law.affinity] using h

theorem continuous {X : Type*} [TopologicalSpace X] {S : Set X}
    {p q : X → Law ι} (hp : ∀ i, ContinuousOn (fun t => (p t).p i) S)
    (hq : ∀ i, ContinuousOn (fun t => (q t).p i) S) :
    ContinuousOn (fun t => (p t).gap (q t)) S :=
  continuousOn_const.sub (continuousOn_finset_sum _
    (fun i _ => (hp i).sqrt.mul (hq i).sqrt))

end Law

/-- Single-contact calibration. The probabilities are obtained
on the two individual arms. No later transmitted state occurs. -/
structure Log {u : ℝ} (T : Ticks) (U : ℕ → Contact A u) where
  n : ℕ
  left : ℝ → Law (Fin n)
  right : ℝ → Law (Fin n)
  measured : ∀ j, Trials (U j).source (U j).state (left (T.stamp j)) (right (T.stamp j))
  first : ∀ i, ContinuousOn (fun t => (left t).p i) T.span
  second : ∀ i, ContinuousOn (fun t => (right t).p i) T.span
  live : ∀ t ∈ T.span, u = 0 → (left t).p ≠ (right t).p

namespace Log
variable {u : ℝ} {T : Ticks} {U : ℕ → Contact A u} (R : Log T U)

def weight (t : ℝ) := u + (R.left t).gap (R.right t)

theorem minimum {u : ℝ} {U : ℕ → Contact A u} (L : Log T U) (a : 0 ≤ u) :
    ∃ r : ℝ, 0 < r ∧ ∀ t ∈ T.span, r ≤ L.weight t := by
  have h : ContinuousOn L.weight T.span :=
    continuousOn_const.add (Law.continuous L.first L.second)
  apply isCompact_Icc.exists_forall_le' h
  intro t ht
  rcases a.eq_or_lt with e|e
  · exact add_pos_of_nonneg_of_pos a
      (((L.left t).positive _).mpr (L.live t ht e.symm))
  · exact add_pos_of_pos_of_nonneg e ((L.left t).nonneg _)

theorem physical (j : ℕ) (a : 0 ≤ u) (h : (U j).port = 0) :
    ave (U j).state (sq (U j).source.d) +
    R.weight (T.stamp j) * |(U j).frequency| ≤ (U j).cell.mass := by
  rw [(U j).zero_input h,← (U j).normal]
  exact (R.measured j).bound a

def floor (a : 0 ≤ u) := (R.minimum a).choose

theorem positive (a : 0 ≤ u) : 0 < R.floor a := (R.minimum a).choose_spec.1

theorem rate (a : 0 ≤ u) (j : ℕ) (h : (U j).port = 0) :
    |(U j).frequency| ≤ (U j).cell.mass / R.floor a := by
  rw [le_div_iff₀ (R.positive a),mul_comm]
  exact (mul_le_mul_of_nonneg_right ((R.minimum a).choose_spec.2 _ (T.stamp_mem _))
    (abs_nonneg _)).trans
    ((le_add_of_nonneg_left ((U j).state.positive (U j).source.d)).trans (R.physical j a h))

/-- A one-outcome instrument recovers the previous positive-standby
case. The new argument needs no information about a dummy label. -/
def blind (T : Ticks) (U : ℕ → Contact A u) (a : 0 < u) : Log T U where
  n := 1
  left _ := ⟨fun _ => 1,fun _ => one_pos.le,by simp⟩
  right _ := ⟨fun _ => 1,fun _ => one_pos.le,by simp⟩
  measured j :=
    { read := ⟨fun _ => 1,by simp⟩
      left := fun _ => by simp
      right := fun _ => by simp [Source.norm_clock] }
  first _ := continuousOn_const
  second _ := continuousOn_const
  live _ _ h := (a.ne' h).elim

end Log

namespace Trials
variable {s : Source A} {ω : State A} {p q : Law ι} (L : Trials s ω p q)
variable (b : Bench A) {E : Type*} [AddCommGroup E] [Module ℝ E]
    (P : Experiment E) {i : ℝ} (hi : 0 < i) (h : i = P.I)
include L hi h

/-- Reconstruct the two pointer laws with the same optimized
component as before. Neither inversion is used to define the rate. -/
theorem from_component (a : 0 < ave ω (sq s.c)) (d : 0 < ave ω (sq s.k)) (j : ι) :
    b.mean ω P i (sq (L.read.z j * s.c)) / b.mean ω P i (sq s.c) = p.p j ∧
    b.mean ω P i (sq (L.read.z j * (s.B*s.k))) / b.mean ω P i (sq s.k) = q.p j := by
  simp only [b.first ω P hi h,L.left,L.right]
  exact ⟨by rw [mul_comm,mul_div_cancel_right₀ _ a.ne'],
    by rw [mul_comm,mul_div_cancel_right₀ _ d.ne']⟩

end Trials

end Pointer
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Pointer.quadratic
#print axioms SymmetryOrder.Controller.Pointer.fringe
#print axioms SymmetryOrder.Controller.Pointer.sa_sum
#print axioms SymmetryOrder.Controller.Pointer.Meter.resolution
#print axioms SymmetryOrder.Controller.Pointer.Meter.totals
#print axioms SymmetryOrder.Controller.Pointer.Meter.coherent
#print axioms SymmetryOrder.Controller.Pointer.sum_ave
#print axioms SymmetryOrder.Controller.Pointer.Law.difference
#print axioms SymmetryOrder.Controller.Pointer.Law.nonneg
#print axioms SymmetryOrder.Controller.Pointer.Law.zero
#print axioms SymmetryOrder.Controller.Pointer.Law.positive
#print axioms SymmetryOrder.Controller.Pointer.Trials.split
#print axioms SymmetryOrder.Controller.Pointer.Trials.each
#print axioms SymmetryOrder.Controller.Pointer.Trials.visibility
#print axioms SymmetryOrder.Controller.Pointer.Trials.residual
#print axioms SymmetryOrder.Controller.Pointer.Trials.bound
#print axioms SymmetryOrder.Controller.Pointer.Meter.sum_channels
#print axioms SymmetryOrder.Controller.Pointer.Meter.normal
#print axioms SymmetryOrder.Controller.Pointer.Meter.gains
#print axioms SymmetryOrder.Controller.Pointer.Sharp.size
#print axioms SymmetryOrder.Controller.Pointer.Sharp.pairing
#print axioms SymmetryOrder.Controller.Pointer.Sharp.twice
#print axioms SymmetryOrder.Controller.Pointer.Sharp.unit
#print axioms SymmetryOrder.Controller.Pointer.Sharp.self
#print axioms SymmetryOrder.Controller.Pointer.Sharp.sends
#print axioms SymmetryOrder.Controller.Pointer.Sharp.mean
#print axioms SymmetryOrder.Controller.Pointer.Sharp.coordinate
#print axioms SymmetryOrder.Controller.Pointer.Sharp.projector
#print axioms SymmetryOrder.Controller.Pointer.Sharp.reads
#print axioms SymmetryOrder.Controller.Pointer.Sharp.equality
#print axioms SymmetryOrder.Controller.Pointer.Sharp.extract
#print axioms SymmetryOrder.Controller.Pointer.Sharp.maximal
#print axioms SymmetryOrder.Controller.Pointer.Law.coarser
#print axioms SymmetryOrder.Controller.Pointer.Law.continuous
#print axioms SymmetryOrder.Controller.Pointer.Log.minimum
#print axioms SymmetryOrder.Controller.Pointer.Log.physical
#print axioms SymmetryOrder.Controller.Pointer.Log.positive
#print axioms SymmetryOrder.Controller.Pointer.Log.rate
#print axioms SymmetryOrder.Controller.Pointer.Trials.from_component
