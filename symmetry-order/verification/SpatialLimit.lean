import ClosedChannel

/-!
# Can a record escape to infinity?

Cutoff dynamics are tested on a common algebra. The limit is
constructed on bounded local probes and their norm closure. The
distance to its range has a sharp dual interpretation by two states.
The infinite chain illustrates why an exchange of cutoff and
optimization need not preserve the sum of gains.

The hypotheses on causal support, exterior operations and agreement
of local rules require physical verification in applications. In
particular no finite total energy is inferred from the operator limit.

Run from verification, after building formal/SymmetryOrder.
  python check_limit.py --lean
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.SpatialLimit
open Prediction Rate Rate.Tomography Reaction ClosedChannel
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

/-- Pointwise stabilization refers only to the action in one time direction.
The candidate limit is constructed, with no inverse assumed. -/
structure Approx (A : Type*) [CStarAlgebra A] where
  model : ℕ → A ≃⋆ₐ[ℂ] A
  regular : ∀ x, CauchySeq fun n => model n x

namespace Approx

variable (F : Approx A)

def result (x : A) := Classical.choose (cauchySeq_tendsto_of_complete (F.regular x))

theorem point (x : A) : Tendsto (fun n => F.model n x) atTop (𝓝 (F.result x)) :=
  Classical.choose_spec (cauchySeq_tendsto_of_complete (F.regular x))

theorem unit : F.result 1 = 1 :=
  tendsto_nhds_unique (F.point 1) (by simp)

theorem maps_star (x : A) : F.result (star x) = star (F.result x) :=
  tendsto_nhds_unique (F.point _) (by simpa only [map_star] using (F.point x).star)

theorem maps_smul (z : ℂ) (x : A) : F.result (z • x) = z • F.result x :=
  tendsto_nhds_unique (F.point _) (by simpa only [map_smul] using (F.point x).const_smul z)

theorem iso (n : ℕ) : Isometry (F.model n) := StarAlgEquiv.isometry _

theorem closed : Isometry F.result := by
  refine Isometry.of_dist_eq fun x y => ?_
  exact tendsto_nhds_unique ((F.point x).dist (F.point y))
    (by simp only [(F.iso _).dist_eq x y, tendsto_const_nhds])

def pull : A →⋆ₐ[ℝ] A where
  toFun := F.result
  map_zero' := tendsto_nhds_unique (F.point _) (by simp)
  map_one' := F.unit
  map_add' x y := tendsto_nhds_unique (F.point _)
    (by simpa only [map_add] using (F.point x).add (F.point y))
  map_mul' x y := tendsto_nhds_unique (F.point _)
    (by simpa only [map_mul] using (F.point x).mul (F.point y))
  commutes' t := by
    rw [Algebra.algebraMap_eq_smul_one,← Complex.coe_smul, F.maps_smul, F.unit]
  map_star' := F.maps_star

/-- A physical lower test at increasing cutoffs. The menu is fixed
before the cutoff is varied. A compact menu may contain continuously
adjustable controls. -/
def excluded (y : A) (r : ℝ) : Prop :=
  ∀ K : Set A, IsCompact K → ∀ e < r,
    ∀ᶠ n in atTop, ∀ x ∈ K, e ≤ dist y (F.model n x)

/-- Each prescribed accuracy has its own compact menu. Only arbitrarily
large cutoffs have to work. No inverse of the limiting dynamics occurs. -/
def covered (y : A) : Prop :=
  ∀ e > (0:ℝ), ∃ K : Set A, IsCompact K ∧
    ∃ᶠ n in atTop, ∃ x ∈ K, dist y (F.model n x) < e

def gap (y : A) : ℝ := Metric.infDist y (Set.range F.result)

theorem compact_test (K : Set A) (hc : IsCompact K) {δ : ℝ} (hd : 0 < δ) :
    ∀ᶠ n in atTop, ∀ x ∈ K, dist (F.model n x) (F.result x) < δ := by
  obtain ⟨s,_,hsf,hs⟩ := hc.finite_cover_balls (e := δ/3) (by positivity)
  have r : ∀ᶠ n in atTop, ∀ b ∈ s, dist (F.model n b) (F.result b) < δ/3 :=
    (eventually_all_finite hsf).mpr fun b _ => Metric.tendsto_nhds.mp (F.point b) _ (by positivity)
  filter_upwards [r] with n hn x hx
  obtain ⟨b,hb⟩ := Set.mem_iUnion.mp (hs hx)
  obtain ⟨bs,xb⟩ := Set.mem_iUnion.mp hb
  calc
    _ ≤ dist (F.model n x) (F.model n b) + dist (F.model n b) (F.result b) +
        dist (F.result b) (F.result x) := dist_triangle4 _ _ _ _
    _ < δ := by
      rw [(F.iso n).dist_eq,F.closed.dist_eq,dist_comm b x]
      linarith [hn b bs, Metric.mem_ball.mp xb]

theorem separation (y : A) (r : ℝ) : F.excluded y r ↔ r ≤ F.gap y := by
  constructor
  · intro h
    apply (Metric.le_infDist (Set.range_nonempty _)).mpr
    rintro _ ⟨x,rfl⟩
    by_contra! small
    obtain ⟨e,hn,he⟩ := exists_between small
    obtain ⟨n,a,b⟩ := ((h {x} isCompact_singleton e he).and
      (((tendsto_const_nhds (x := y)).dist (F.point x)).eventually
        (gt_mem_nhds hn))).exists
    exact (a x (Set.mem_singleton _)).not_gt b
  · intro h K hc e he
    filter_upwards [F.compact_test K hc (sub_pos.mpr he)] with n hn x hx
    have u : F.gap y ≤ dist y (F.result x) := Metric.infDist_le_dist_of_mem ⟨x,rfl⟩
    linarith [hn x hx,dist_triangle y (F.model n x) (F.result x)]

theorem attained (y : A) : F.covered y ↔ y ∈ Set.range F.result := by
  constructor
  · intro h
    apply (F.closed.isClosedEmbedding.isClosed_range.mem_iff_infDist_zero
      (Set.range_nonempty _)).mpr
    apply le_antisymm _ Metric.infDist_nonneg
    by_contra! hp
    obtain ⟨e,he,small⟩ := exists_between hp
    obtain ⟨K,hK,q⟩ := h e he
    have a := (F.separation y _).mpr le_rfl K hK e small
    obtain ⟨n,⟨x,hx,hx'⟩,all⟩ := (q.and_eventually a).exists
    exact (all x hx).not_gt hx'
  · rintro ⟨x,rfl⟩ e he
    refine ⟨{x},isCompact_singleton,Eventually.frequently ?_⟩
    filter_upwards [Metric.tendsto_nhds.mp (F.point x) e he] with n hn
    exact ⟨x,rfl,by rwa [dist_comm]⟩

theorem local_test (D : Set A) (hd : Dense D) :
    (∀ y ∈ D, F.covered y) ↔ Function.Bijective F.pull := by
  simp only [F.attained]
  constructor
  · intro h
    have a : closure D ⊆ Set.range F.result :=
      closure_minimal (fun y hy => h y hy) F.closed.isClosedEmbedding.isClosed_range
    exact ⟨F.closed.injective,fun y => a (hd y)⟩
  · exact fun b y _ => b.2 y

/-- Tightness in physical space is sufficient when bounded sets at
each finite resolution have compact closure. The subspace and radius
can depend on the target score and its tolerance. -/
def confined (y : A) : Prop :=
  ∀ e > (0:ℝ), ∃ B : Submodule ℂ A, FiniteDimensional ℂ B ∧
    ∃ᶠ n in atTop, ∃ x ∈ B, dist y (F.model n x) < e

theorem bounded_menu {y : A} (h : F.confined y) : F.covered y := by
  intro e he
  obtain ⟨B,fin,ok⟩ := h e he
  letI := fin
  letI : ProperSpace B := FiniteDimensional.proper ℂ B
  refine ⟨Subtype.val '' Metric.closedBall (0:B) (‖y‖+e),
    (isCompact_closedBall _ _).image continuous_subtype_val,?_⟩
  apply ok.mono
  rintro n ⟨x,hx,d⟩
  refine ⟨x,⟨⟨x,hx⟩,?_,rfl⟩,d⟩
  rw [Metric.mem_closedBall,dist_zero_right]
  change ‖x‖ ≤ _
  rw [← StarAlgEquiv.norm_map (F.model n) x]
  rw [← dist_zero_right,dist_comm]
  calc
    _ ≤ dist (0:A) y + dist y (F.model n x) := dist_triangle _ _ _
    _ ≤ _ := by rw [dist_zero_left]; linarith

theorem inverse (y : A) : F.covered y ↔ ∃ x, Tendsto (fun n => (F.model n).symm y)
    atTop (𝓝 x) := by
  rw [F.attained]
  constructor
  · rintro ⟨x,rfl⟩
    refine ⟨x, Metric.tendsto_nhds.mpr fun e he => ?_⟩
    filter_upwards [Metric.tendsto_nhds.mp (F.point x) e he] with n hn
    rwa [← (F.iso n).dist_eq, StarAlgEquiv.apply_symm_apply,dist_comm]
  · rintro ⟨x,hx⟩
    refine ⟨x,tendsto_nhds_unique (F.point x) ?_⟩
    apply Metric.tendsto_nhds.mpr
    intro e he
    filter_upwards [Metric.tendsto_nhds.mp hx e he] with n hn
    rwa [← (F.iso n).dist_eq, StarAlgEquiv.apply_symm_apply,dist_comm] at hn

end Approx

namespace Witness

open Rate.Margin

variable [po : PartialOrder A] [so : StarOrderedRing A]

def orderCone (A : Type*) [CStarAlgebra A] [PartialOrder A] [StarOrderedRing A] :
    ConvexCone ℝ (selfAdjoint A) where
  carrier := {x | 0 ≤ (x : A)}
  smul_mem' t ht x hx := by
    change 0 ≤ t • (x:A)
    exact smul_nonneg ht.le hx
  add_mem' x hx y hy := add_nonneg (show 0 ≤ (x:A) from hx) (show 0 ≤ (y:A) from hy)

theorem span [Nontrivial A] {x : selfAdjoint A} {s : ℝ}
    (w : window (orderCone A) (unit A) x s) : ‖(x:A)‖ ≤ s := by
  have a : IsSelfAdjoint (x:A) := x.property
  have lo : algebraMap ℝ A (-s) ≤ (x:A) := by
    rw [map_neg,Algebra.algebraMap_eq_smul_one,neg_le_iff_add_nonneg,add_comm]
    exact w.1
  have hi : (x:A) ≤ algebraMap ℝ A s := by
    rw [Algebra.algebraMap_eq_smul_one,← sub_nonneg]
    exact w.2
  rcases CStarAlgebra.norm_or_neg_norm_mem_spectrum a with h|h
  · exact (le_algebraMap_iff_spectrum_le a).mp hi _ h
  · exact neg_le_neg_iff.mp ((algebraMap_le_iff_le_spectrum a).mp lo _ h)

theorem rule [Nontrivial A] : UnitOrder (orderCone A) (unit A) where
  zero := le_rfl
  scalar t h := by
    have k : window (orderCone A) (unit A) 0 t := by simpa [window] using h
    exact (norm_nonneg _).trans (span k)
  bounded x y := by
    have lower (z : selfAdjoint A) (q : ℝ) (hq : ‖(z:A)‖ ≤ q) :
        q • unit A + z ∈ orderCone A := by
      change 0 ≤ q • (1:A) + (z:A)
      rw [add_comm, ← neg_le_iff_add_nonneg]
      have h : IsSelfAdjoint (z:A) := z.property
      have a := h.neg_algebraMap_norm_le_self
      rw [Algebra.algebraMap_eq_smul_one] at a
      exact le_trans (neg_le_neg (smul_le_smul_of_nonneg_right hq zero_le_one)) a
    exact ⟨max ‖(x:A)‖ ‖(y:A)‖, lower x _ (le_max_left _ _), lower y _ (le_max_right _ _)⟩

theorem positiveExtension (f : selfAdjoint A →ₗ[ℝ] ℝ) (h : f (unit A) = 1)
    (hp : ∀ x ∈ orderCone A, 0 ≤ f x) :
    ∃ p : State A, ∀ x : selfAdjoint A, p.ev x = f x := by
  letI : Invertible (2:ℝ) := invertibleOfNonzero (by norm_num)
  let g : A →ₗ[ℝ] ℝ := f.comp (selfAdjointPart ℝ)
  have eq (x : selfAdjoint A) : g x = f x :=
    congrArg f (IsSelfAdjoint.selfAdjointPart_apply ℝ x.property)
  refine ⟨⟨g.toAddMonoidHom,(eq (unit A)).trans h,?_⟩,eq⟩
  intro x
  let y : selfAdjoint A := ⟨star x*x,IsSelfAdjoint.star_mul_self x⟩
  exact (hp y (star_mul_self_nonneg _)).trans_eq (eq y).symm

end Witness

namespace Approx

variable (F : Approx A) [po : PartialOrder A] [so : StarOrderedRing A] [nt : Nontrivial A]

include po so nt

/-- The sharp witness is one pair, fixed before a score is proposed. -/
theorem witness (x : selfAdjoint A) {r : ℝ} (hr : 0 ≤ r) (h : F.excluded x r) :
    ∃ p q : State A, agree F.pull p q ∧ p.ev x - q.ev x = 2*r := by
  have hu : Tomography.unit A ∈ LinearMap.range (Tomography.image F.pull) :=
    ⟨Tomography.unit A,Subtype.ext (map_one F.pull)⟩
  have b : ∀ y ∈ LinearMap.range (Tomography.image F.pull), ∀ s,
      Margin.window (Witness.orderCone A) (Tomography.unit A) (x-y) s → r ≤ s := by
    rintro _ ⟨y,rfl⟩ s w
    have a : F.gap x ≤ dist (x:A) (F.result y) :=
      Metric.infDist_le_dist_of_mem ⟨y,rfl⟩
    rw [dist_eq_norm] at a
    exact (((F.separation _ _).mp h).trans a).trans (Witness.span w)
  obtain ⟨f,g,hf,hg,pos,same,gap⟩ := Margin.dual Witness.rule hu hr b
  obtain ⟨p,hp⟩ := Witness.positiveExtension f hf (fun y hy => (pos y hy).1)
  obtain ⟨q,hq⟩ := Witness.positiveExtension g hg (fun y hy => (pos y hy).2)
  refine ⟨p,q,?_,by rwa [hp,hq]⟩
  intro z
  exact (hp (Tomography.image F.pull z)).trans
    ((same _ ⟨z,rfl⟩).trans (hq (Tomography.image F.pull z)).symm)

theorem detected (d : determines F.pull) (x : selfAdjoint A) : F.covered x := by
  obtain ⟨p,q,a,b⟩ := F.witness x Metric.infDist_nonneg
    ((F.separation _ (F.gap x)).mpr le_rfl)
  rw [d p q a x,sub_self] at b
  apply (F.attained _).mpr
  apply (F.closed.isClosedEmbedding.isClosed_range.mem_iff_infDist_zero
    (Set.range_nonempty _)).mpr
  linarith

omit nt in
theorem mean_upper {z : A} (hz : IsSelfAdjoint z) (p : State A) : p.ev z ≤ ‖z‖ := by
  have a := hz.le_algebraMap_norm_self
  rw [Algebra.algebraMap_eq_smul_one,← sub_nonneg] at a
  obtain ⟨w,hw⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp a
  have h := p.positive w
  rwa [← hw,map_sub,scale_sa p (star_one A),p.unit,mul_one,sub_nonneg] at h

omit nt in
theorem upper (x : selfAdjoint A) (p q : State A) (a : agree F.pull p q) :
    p.ev x - q.ev x ≤ 2*F.gap x := by
  rw [mul_comm,← div_le_iff₀ (by norm_num : (0:ℝ) < 2)]
  apply (Metric.le_infDist (Set.range_nonempty _)).mpr
  rintro _ ⟨y,rfl⟩
  let b : selfAdjoint A := ⟨y + star y,IsSelfAdjoint.add_star_self y⟩
  let u := F.pull b
  let z := ((x:A)-F.result y) + star ((x:A)-F.result y)
  have h : IsSelfAdjoint z := IsSelfAdjoint.add_star_self _
  have eq : z = ((x:A)+x)-u := by
    change _ + star _ = (x:A)+x-F.pull (y+star y)
    rw [star_sub,show star (x:A) = x from x.property,map_add,map_star]
    change _ - F.pull y + (_ - star (F.pull y)) = _
    abel
  have t := mean_upper h p
  have v := mean_upper h.neg q
  rw [norm_neg, map_neg] at v
  have s : p.ev u = q.ev u := a b
  have nz : ‖z‖ ≤ 2*dist (x:A) (F.result y) := by
    rw [dist_eq_norm,two_mul]
    exact (norm_add_le _ _).trans (by rw [norm_star])
  rw [eq] at nz
  rw [eq,map_sub,map_add] at t
  rw [eq,map_sub,map_add] at v
  linarith

/-- A distance tested entirely on cutoff data equals half the largest
expectation gap of a pair the full terminal algebra cannot tell apart. -/
theorem sharp (x : selfAdjoint A) :
    IsGreatest {a : ℝ | ∃ p q : State A, agree F.pull p q ∧ a = p.ev x - q.ev x}
      (2*F.gap x) := by
  obtain ⟨p,q,h,g⟩ := F.witness x Metric.infDist_nonneg
    ((F.separation _ (F.gap x)).mpr le_rfl)
  refine ⟨⟨p,q,h,g.symm⟩,?_⟩
  rintro a ⟨u,v,s,rfl⟩
  exact F.upper x u v s

theorem onto (d : determines F.pull) : Function.Bijective F.pull := by
  refine ⟨F.closed.injective,fun x => ?_⟩
  obtain ⟨y,hy⟩ := (F.attained _).mp (F.detected d (realPart x))
  obtain ⟨z,hz⟩ := (F.attained _).mp (F.detected d (imaginaryPart x))
  refine ⟨y + Complex.I • z,?_⟩
  rw [map_add]
  change F.result y + F.result (Complex.I • z) = x
  rw [F.maps_smul,hy,hz,realPart_add_I_smul_imaginaryPart]

/-- All preparations, including the apparatus state, are quantified. -/
def preserved : Prop := ∀ a b ω : State A, ∀ C : Joint.Channel A, ∀ x l : ℝ,
  gains F.pull a b ω C x l = (observe a b).I

omit po so nt in
theorem faithful (h : F.preserved) : determines F.pull := by
  apply necessary
  intro a b x y
  let C : Joint.Channel A := ⟨0,0,0,le_rfl⟩
  have e := h a b a C 0 0
  have q : (experiment F.pull a b).I = (observe a b).I :=
    (Joint.formulas _ _ _ _ _).2.2.symm.trans e
  exact ((observe a b).panel x).trans (q.symm.trans ((experiment F.pull a b).panel y).symm)

theorem criterion (D : Set A) (hd : Dense D) :
    ((∀ y ∈ D, F.covered y) ↔ determines F.pull) ∧
    (determines F.pull ↔ F.preserved) := by
  have a : Function.Bijective F.pull → F.preserved := fun t => value F.pull t
  exact ⟨(F.local_test D hd).trans ⟨fun b => F.faithful (a b),F.onto⟩,
    fun e => a (F.onto e),F.faithful⟩

end Approx

/-- Convergence on all bounded operators is *not* required in the test.
First take a dense family of local probes, using the given C*-norm. -/
theorem dense_extension (P : ℕ → A ≃⋆ₐ[ℂ] A) {D : Set A} (hd : Dense D)
    (h : ∀ x ∈ D, CauchySeq fun n => P n x) (y : A) :
    CauchySeq fun n => P n y := by
  apply Metric.cauchySeq_iff.mpr
  intro ε he
  obtain ⟨x,hx,hy⟩ := hd.exists_dist_lt y (show 0 < ε/3 by positivity)
  obtain ⟨N,hN⟩ := Metric.cauchySeq_iff.mp (h x hx) (ε/3) (by positivity)
  refine ⟨N,fun m hm n hn => ?_⟩
  calc
    _ ≤ dist (P m y) (P m x) + dist (P m x) (P n x) +
        dist (P n x) (P n y) := dist_triangle4 _ _ _ _
    _ < ε := by
      rw [(StarAlgEquiv.isometry _).dist_eq,(StarAlgEquiv.isometry (P n)).dist_eq,
        dist_comm x y]
      linarith [hN m hm n hn]

/-- Finite-dimensional resolution spaces, including complex linear
combinations of locally measurable probes. -/
structure Boxes (A : Type*) [CStarAlgebra A] where
  box : ℕ → Submodule ℂ A
  finite : ∀ i, FiniteDimensional ℂ (box i)
  grows : Monotone box
  total : Dense {x | ∃ i, x ∈ box i}

namespace Boxes

variable (B : Boxes A) (F : Approx A)

/-- For one prescribed accuracy a bounded radius suffices at
arbitrarily large cutoffs. Both the probe and the cutoff may vary. -/
def retains (y : A) : Prop :=
  ∀ e > (0:ℝ), ∃ k : ℕ, ∃ᶠ n in atTop, ∃ x ∈ B.box k, dist y (F.model n x) < e

/-- Only the finite approximants and local readings enter this test. -/
def tight : Prop := ∀ j, ∀ y ∈ B.box j, B.retains F y

theorem compact (y : A) : B.retains F y ↔ F.covered y := by
  refine ⟨fun h => F.bounded_menu ?_,fun h e he => ?_⟩
  · intro e he
    obtain ⟨k,hk⟩ := h e he
    exact ⟨B.box k,B.finite k,hk⟩
  · obtain ⟨x,rfl⟩ := (F.attained y).mp h
    obtain ⟨z,⟨k,hk⟩,hz⟩ := B.total.exists_dist_lt x he
    have q := (tendsto_const_nhds (x := F.result x)).dist (F.point z)
    rw [F.closed.dist_eq] at q
    refine ⟨k,Eventually.frequently ?_⟩
    filter_upwards [q.eventually (gt_mem_nhds hz)] with n hn
    exact ⟨z,hk,hn⟩

theorem transfer : B.tight F ↔ Function.Bijective F.pull := by
  rw [← F.local_test _ B.total]
  exact ⟨fun h y ⟨i,hi⟩ => (B.compact _ _).mp (h i y hi),
    fun h i y hy => (B.compact _ _).mpr (h _ ⟨i,hy⟩)⟩

theorem criterion [po : PartialOrder A] [so : StarOrderedRing A] [Nontrivial A] :
    (B.tight F ↔ determines F.pull) ∧ (determines F.pull ↔ F.preserved) := by
  rw [B.transfer]
  have k := (F.criterion _ B.total).2
  exact ⟨⟨fun j => F.faithful (value _ j), F.onto⟩,k⟩

/-- A uniform causal radius, in units of the local cells, suffices.
This is a statement about control of actual support, not average speed. -/
theorem lightcone (R : ℕ)
    (bound : ∀ j, ∀ y ∈ B.box j, ∀ᶠ n in atTop,
      (F.model n).symm y ∈ B.box (j+R)) : B.tight F := by
  intro j y hy e he
  refine ⟨j+R,Eventually.frequently ?_⟩
  filter_upwards [bound j y hy] with n hn
  exact ⟨_,hn,by simp [he]⟩

end Boxes

namespace Local

variable {J : Set ℝ} [po : PartialOrder A] [so : StarOrderedRing A]
    {s t : ℝ} (P : Exposure.Record A J)

/-- One gate. Its two-way action follows from the short-step tests,
with no estimate uniform in the cutoff required. -/
def gate (hs : s ∈ J) (ht : t ∈ J) (h : s ≤ t) : A ≃⋆ₐ[ℂ] A :=
  let g : A →⋆ₐ[ℂ] A :=
    { toFun := P.P s t
      map_zero' := map_zero _
      map_one' := P.conserved hs ht h
      map_add' := map_add _
      map_mul' := P.product hs ht h
      commutes' z := by rw [Algebra.algebraMap_eq_smul_one, map_smul, P.conserved hs ht h]
      map_star' := (P.pass hs ht h).2 }
  StarAlgEquiv.ofBijective g (P.bijective hs ht h)

/-- Time-ordered pullbacks. The last operation acts first on a score. -/
def compose (f : ℕ → A ≃⋆ₐ[ℂ] A) : ℕ → A ≃⋆ₐ[ℂ] A :=
  Nat.rec (motive := fun _ => A ≃⋆ₐ[ℂ] A) (StarAlgEquiv.refl ..)
    (fun i q => (f i).trans q)

variable (B : Boxes A) (R : ℕ)

def localGate (f : A ≃⋆ₐ[ℂ] A) : Prop :=
  ∀ j, ∀ y ∈ B.box j, f.symm y ∈ B.box (j+R)

omit po so in
theorem radius (f : ℕ → A ≃⋆ₐ[ℂ] A) (h : ∀ i, localGate B R (f i))
    (n j : ℕ) (y : A) (hy : y ∈ B.box j) :
    (compose f n).symm y ∈ B.box (j+n*R) := by
  induction n with
  | zero => simpa [compose]
  | succ n ih =>
    rw [Nat.succ_mul,← Nat.add_assoc]
    exact h n _ _ ih

omit po so in
/-- No spatial tail condition is assumed for the limit. It is
deduced from the radius of a layer and a uniform bound on depth. -/
theorem circuit (f : ℕ → ℕ → A ≃⋆ₐ[ℂ] A)
    (h : ∀ n i, localGate B R (f n i)) (depth : ℕ → ℕ)
    {L : ℕ} (d : ∀ n, depth n ≤ L)
    (reg : ∀ x ∈ {x | ∃ j, x ∈ B.box j},
      CauchySeq fun n => compose (f n) (depth n) x) :
    let F : Approx A := ⟨fun n => compose (f n) (depth n),
      dense_extension _ B.total reg⟩
    B.tight F ∧ Function.Bijective F.pull ∧ determines F.pull ∧ F.preserved := by
  intro F
  have a : B.tight F := by
    apply B.lightcone F (L*R)
    intro j y hy
    exact Eventually.of_forall (fun n =>
      B.grows (Nat.add_le_add_left (Nat.mul_le_mul_right R (d n)) j)
        (radius B R (f n) (h n) (depth n) j y hy))
  have b := (B.transfer F).mp a
  have c : F.preserved := value _ b
  exact ⟨a,b,F.faithful c,c⟩

end Local

namespace Local

variable [po : PartialOrder A] [so : StarOrderedRing A]
    {s t : ℝ} {J : Set ℝ} (hs : s ∈ J) (ht : t ∈ J) (h : s ≤ t)
    (B : Boxes A) (R : ℕ)

/-- Express the finite-layer locality hypothesis without an inverse.
A score supported in cell j is read exactly at the next face using
controls from the enlarged cell j+R. -/
def support (P : Exposure.Record A J) (s t : ℝ) : Prop :=
  ∀ j, ∀ y ∈ B.box j, ∃ x ∈ B.box (j+R), P.P s t x = y

theorem short_layer (P : Exposure.Record A J) :
    localGate B R (gate P hs ht h) ↔ support B R P s t := by
  constructor
  · intro ok j y hy
    exact ⟨_,ok j y hy, (gate P hs ht h).apply_symm_apply y⟩
  · intro ok j y hy
    obtain ⟨x,hx,e⟩ := ok j y hy
    change gate P hs ht h x = y at e
    rwa [← e,StarAlgEquiv.symm_apply_apply]

/-- The finite data use only forward instruments. The output includes
both directions on the limiting joint algebra. -/
theorem isolation (P : ℕ → ℕ → Exposure.Record A J)
    (locality : ∀ n i, support B R (P n i) s t) (depth : ℕ → ℕ)
    {L : ℕ} (bound : ∀ n, depth n ≤ L)
    (settles : ∀ x ∈ {x | ∃ j, x ∈ B.box j},
      CauchySeq fun n => compose (fun i => gate (P n i) hs ht h) (depth n) x) :
    let models := fun n => compose (fun i => gate (P n i) hs ht h) (depth n)
    let F : Approx A := ⟨models, dense_extension _ B.total settles⟩
    B.tight F ∧ Function.Bijective F.pull ∧ determines F.pull ∧ F.preserved :=
  circuit B R (fun n i => gate (P n i) hs ht h)
    (fun n i => (short_layer hs ht h B R (P n i)).mpr (locality n i)) depth bound settles

end Local

namespace Scan

open MeasureTheory Intrinsic Intrinsic.Operator
open scoped ENNReal

variable {X Y Z V : Type*} [MeasurableSpace X] [MeasurableSpace Y] [MeasurableSpace Z]
    [po : PartialOrder A] [so : StarOrderedRing A]

/-- Three potentially different cutoffs and apparatus settings are
allowed at the storage event and the two scan events. Tightness at the
three events suffices. Energy calibration is a separate premise. -/
theorem whole (B : Boxes A) (F U W : Approx A)
    (fr : B.tight F) (fu : B.tight U) (fw : B.tight W)
    (a c ω : State A) (p : distinguish a c) (R : Geometry A X V)
    {J : Set ℝ} {t u : ℝ} (ht : t ∈ J) (hu : u ∈ J)
    (μ : Measure X) {G k : ℝ} (hg : 0 < G) (hk : 0 ≤ k)
    (C D : Joint.Channel A) (x l y m : ℝ)
    {ν : Measure Y} {v : Y → X} {d : Register Y}
    (me : Measurable (Coherent.panel ω R t G k)) (w : Measurable v) (cov : covers ν v μ)
    (cell : Cells ν d) (T : Y → selfAdjoint A)
    {β : Measure Z} {v' : Z → X} {d' : Register Z}
    (me' : Measurable (Coherent.panel ω R u G k)) (w' : Measurable v') (cov' : covers β v' μ)
    (cell' : Cells β d') (T' : Z → selfAdjoint A) :
    let i := gains F.pull a c ω C x l
    let first := integrate U.pull ((B.transfer U).mp fu) a c ω R t G k i d v T
    let last := integrate W.pull ((B.transfer W).mp fw) a c ω R u G k i d' v' T'
    determines U.pull ∧ determines W.pull ∧ 0 < i ∧
    i = gains U.pull a c ω D y m ∧
    (∀ z, 0 ≤ localMass ω (R.volume t z) G k (R.field t z)) ∧
    first = R.total μ G k ω t ∧ last = R.total μ G k ω u ∧
    (IsOpen J → R.fixed J → first = last) := by
  have e := value F.pull ((B.transfer F).mp fr) a c ω C x l
  have b := (B.transfer U).mp fu
  have b' := (B.transfer W).mp fw
  have i := e.symm ▸ Tomography.signal _ _ cstar p
  have f := receive U.pull b a c ω R i e me w cov cell T
  have j := receive W.pull b' a c ω R i e me' w' cov' cell' T'
  exact ⟨U.faithful (value _ b),W.faithful (value _ b'),i,
    e.trans (value _ b _ _ _ _ _ _).symm,fun _ => mass_nn ω _ hg hk _,f,j,
    fun o fixed => f.trans ((R.static μ G k ω o fixed ht hu).trans j.symm)⟩

end Scan

/-- Strength of an intervention by a distant probe. -/
def response (y z : A) : ℝ := ‖y*z - z*y‖

theorem response_bound (x y z : A) (hz : ‖z‖ ≤ 1) (h : Commute x z) :
    response y z ≤ 2 * dist y x := by
  have k : y*z - z*y = (y-x)*z - z*(y-x) := by
    rw [sub_mul,mul_sub,h.eq]
    abel
  rw [response,k,dist_eq_norm]
  refine (norm_sub_le _ _).trans ?_
  have l := (norm_mul_le (y-x) z).trans (mul_le_mul_of_nonneg_left hz (norm_nonneg _))
  have r := (norm_mul_le z (y-x)).trans (mul_le_mul_of_nonneg_right hz (norm_nonneg _))
  linarith

theorem response_move (f : A ≃⋆ₐ[ℂ] A) (y z : A) :
    response (f.symm y) z = response y (f z) := by
  rw [response,response,← StarAlgEquiv.norm_map f,map_sub,map_mul,map_mul,
    StarAlgEquiv.apply_symm_apply]

/-- A region can be infinite-dimensional. The accessible observables
are the norm closure of the local ones. Exterior operations at every
radius commute with probes in the corresponding region. -/
structure Regions (A : Type*) [CStarAlgebra A] where
  inside : ℕ → Set A
  outside : ℕ → Set A
  total : Dense {x | ∃ j, x ∈ inside j}
  separated : ∀ j, ∀ x ∈ inside j, ∀ z ∈ outside j, Commute x z
  norm : ∀ j, ∀ z ∈ outside j, ‖z‖ ≤ 1

namespace Regions

variable (B : Regions A) (F : Approx A)

/-- Upper response bound. The radius can depend on the tolerance but
must be chosen before the cutoff and the exterior control. -/
def signal (y : A) (c : ℝ) : Prop :=
  ∀ e > c, ∃ k, ∀ᶠ n in atTop, ∀ z ∈ B.outside k, response y (F.model n z) ≤ e

theorem upper (y : A) : B.signal F y (2*F.gap y) := by
  intro e he
  have a : F.gap y < e/2 := by linarith
  obtain ⟨_,⟨x,rfl⟩,d⟩ := (Metric.infDist_lt_iff (Set.range_nonempty _)).mp a
  obtain ⟨b,⟨k,hb⟩,db⟩ := B.total.exists_dist_lt x (sub_pos.mpr d)
  have small : dist y (F.result b) < e/2 := by
    have q := dist_triangle y (F.result x) (F.result b)
    rw [F.closed.dist_eq] at q
    linarith
  refine ⟨k,?_⟩
  have p := (tendsto_const_nhds (x := y)).dist (F.point b)
  filter_upwards [p.eventually (gt_mem_nhds small)] with n hn z hz
  have t := response_bound (F.model n b) y (F.model n z)
    (by rw [StarAlgEquiv.norm_map]; exact B.norm _ _ hz)
    ((B.separated k b hb z hz).map (F.model n))
  exact t.trans (by linarith)

open scoped BigOperators

def average {m : ℕ} (z : Fin m → A) (x : A) :=
  (m:ℝ)⁻¹ • ∑ i, star (z i)*x*z i

/-- Exterior controls may be chosen separately for each x. An average
of conjugations approximates an observable of the retained region. -/
def averaging : Prop :=
  ∀ j, ∀ x : A, ∀ δ > (0:ℝ),
    ∃ m : ℕ, 0 < m ∧ ∃ z : Fin m → A,
      (∀ i, z i ∈ B.outside j ∧ star (z i) * z i = 1) ∧
      ∃ b ∈ B.inside j, dist (average z x) b < δ

/-- Beyond a sufficiently large boundary the local dynamical rules
agree. No estimate for inverse maps appears in this condition. -/
def consistent : Prop :=
  ∀ j, ∃ N, ∀ m ≥ N, ∀ n ≥ N, ∀ x ∈ B.inside j, F.model n x = F.model m x

theorem local_value (h : B.consistent F) (k : ℕ) :
    ∀ᶠ n in atTop, ∀ x ∈ B.inside k, F.model n x = F.result x := by
  obtain ⟨N,hN⟩ := h k
  filter_upwards [eventually_ge_atTop N] with n hn x hx
  apply tendsto_nhds_unique (f := fun m => F.model m x) _ (F.point x)
  refine (tendsto_const_nhds (x := F.model n x)).congr' ?_
  filter_upwards [eventually_ge_atTop N] with m hm
  exact hN m hm n hn x hx

theorem deviation {m : ℕ} (hm : 0 < m) (z : Fin m → A) (x : A)
    (c : ℝ) (h : ∀ i, ‖z i‖ ≤ 1 ∧ star (z i)*z i = 1 ∧ response x (z i) ≤ c) :
    dist x (average z x) ≤ c := by
  have small (i : Fin m) : ‖x - star (z i)*x*z i‖ ≤ c := by
    obtain ⟨a,b,t⟩ := h i
    have q : x - star (z i)*x*z i = -(star (z i) * (x*z i-z i*x)) := by
      rw [mul_sub,← mul_assoc,← mul_assoc,b,one_mul,neg_sub]
    rw [q,norm_neg]
    refine (norm_mul_le _ _).trans ?_
    rw [norm_star]
    exact (mul_le_of_le_one_left (norm_nonneg _) a).trans t
  have p : (0:ℝ) < m := by exact_mod_cast hm
  have eq : x - average z x = (m:ℝ)⁻¹ • ∑ i, (x-star (z i)*x*z i) := by
    rw [Finset.sum_sub_distrib,smul_sub,Finset.sum_const,Finset.card_univ,
      Fintype.card_fin,← Nat.cast_smul_eq_nsmul ℝ,inv_smul_smul₀ p.ne']
    rfl
  rw [dist_eq_norm,eq,norm_smul,Real.norm_eq_abs,abs_of_pos (inv_pos.mpr p)]
  refine (mul_le_mul_of_nonneg_left ((norm_sum_le _ _).trans
    (Finset.sum_le_sum (fun i _ => small i))) (inv_nonneg.mpr p.le)).trans_eq ?_
  rw [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,
    inv_mul_cancel_left₀ p.ne']

theorem lower (a : B.averaging) (d : B.consistent F) (y : A) {c : ℝ}
    (h : B.signal F y c) : F.gap y ≤ c := by
  by_contra! bad
  obtain ⟨e,he,he'⟩ := exists_between bad
  obtain ⟨k,hk⟩ := h e he
  obtain ⟨n,hn,mn⟩ := (hk.and (B.local_value F d k)).exists
  let x := (F.model n).symm y
  obtain ⟨m,hm,z,hz,b,hb,db⟩ := a k x _ (sub_pos.mpr he')
  have small : dist x (average z x) ≤ e := by
    apply deviation hm z x
    intro i
    exact ⟨B.norm _ _ (hz i).1,(hz i).2,
      (response_move (F.model n) y (z i)).le.trans (hn _ (hz i).1)⟩
  have r : F.gap y ≤ dist y (F.result b) := Metric.infDist_le_dist_of_mem ⟨_,rfl⟩
  rw [← mn b hb,← (F.model n).apply_symm_apply y,(F.iso n).dist_eq,StarAlgEquiv.apply_symm_apply] at r
  have u : F.gap y ≤ dist x b := r
  linarith [dist_triangle x (average z x) b]

theorem zero_iff (a : B.averaging) (d : B.consistent F) (y : A) :
    B.signal F y 0 ↔ F.covered y := by
  rw [F.attained,F.closed.isClosedEmbedding.isClosed_range.mem_iff_infDist_zero
    (Set.range_nonempty _)]
  refine ⟨fun h => le_antisymm (B.lower _ a d y h) Metric.infDist_nonneg,fun h => ?_⟩
  have t := B.upper F y
  rwa [Approx.gap,h,mul_zero] at t

/-- Absence of signals to infinity refers to all local inputs and all
sufficiently distant exterior controls, uniformly in large cutoffs. -/
def isolated : Prop := ∀ j, ∀ y ∈ B.inside j, B.signal F y 0

theorem transfer (a : B.averaging) (d : B.consistent F) :
    B.isolated F ↔ Function.Bijective F.pull := by
  rw [← F.local_test _ B.total]
  exact ⟨fun h y ⟨j,k⟩ => (B.zero_iff F a d y).mp (h j y k),
    fun h j y k => (B.zero_iff F a d y).mpr (h _ ⟨j,k⟩)⟩

theorem criterion [po : PartialOrder A] [so : StarOrderedRing A] [Nontrivial A]
    (a : B.averaging) (d : B.consistent F) :
    (B.isolated F ↔ determines F.pull) ∧ (determines F.pull ↔ F.preserved) :=
  ⟨(B.transfer F a d).trans ⟨fun b => F.faithful (value _ b),F.onto⟩,
    (F.criterion _ B.total).2⟩

/-- Finite causal radius implies the outer signal condition even at
infinite local dimension. The radius may depend on the initial region. -/
theorem causal
    (cone : ∀ j, ∃ k, ∀ᶠ n in atTop, ∀ y ∈ B.inside j,
      ∀ z ∈ B.outside k, Commute y (F.model n z)) : B.isolated F := by
  intro j y hy e he
  obtain ⟨k,h⟩ := cone j
  refine ⟨k,?_⟩
  filter_upwards [h] with n hn z hz
  rw [response,(hn _ hy _ hz).eq,sub_self,norm_zero]
  exact he.le

end Regions

/-- Each application goes from the same preparation event to one
chosen observation event. Schedules, layer count and short-step bounds
can vary with the cutoff. -/
structure Protocol (A : Type*) [CStarAlgebra A] [PartialOrder A] where
  layers : ℕ → ℕ → Exposure.Record A (Set.univ : Set ℝ)
  depth : ℕ → ℕ
  length : ℝ
  positive : 0 ≤ length

namespace Protocol

variable [po : PartialOrder A] [so : StarOrderedRing A] (P : Protocol A) (B : Regions A)

def cut (n : ℕ) := Local.compose
  (fun i => Local.gate (P.layers n i) (Set.mem_univ _) (Set.mem_univ _) P.positive) (P.depth n)

def common : Prop :=
  ∀ j, ∃ N, ∀ m ≥ N, ∀ n ≥ N, ∀ x ∈ B.inside j, P.cut n x = P.cut m x

def bounded : Prop :=
  ∀ j, ∃ k, ∀ᶠ n in atTop, ∀ y ∈ B.inside j, ∀ z ∈ B.outside k, Commute y (P.cut n z)

/-- Forward convergence on the completed algebra is a conclusion. -/
def system (h : P.common B) : Approx A where
  model := P.cut
  regular := by
    apply dense_extension _ B.total
    rintro x ⟨j,hx⟩
    obtain ⟨N,hN⟩ := h j
    refine Metric.cauchySeq_iff.mpr fun e he => ⟨N,fun m hm n hn => ?_⟩
    rwa [hN n hn m hm x hx,dist_self]

theorem reversible (h : P.common B) (e : P.bounded B) (c : B.averaging) :
    Function.Bijective (P.system B h).pull :=
  (B.transfer (P.system B h) c h).mp (B.causal (P.system B h) e)

theorem history (h : P.common B) (e : P.bounded B) (c : B.averaging) :
    let F := P.system B h
    (∀ x, Tendsto (fun n => P.cut n x) atTop (𝓝 (F.pull x))) ∧
    determines F.pull ∧ F.preserved := by
  have q : (P.system B h).preserved := value _ (P.reversible B h e c)
  exact ⟨(P.system B h).point,Approx.faithful _ q,q⟩

open MeasureTheory Intrinsic Intrinsic.Operator
open scoped ENNReal

variable {X Y Z V : Type*} [MeasurableSpace X] [MeasurableSpace Y] [MeasurableSpace Z]

/-- Infinite-space conclusion from the finite joint tests, local rules,
exterior operations and calibrated geometric survey. The reference is
a stored gain, never an energy. -/
theorem survey (Q L : Protocol A) (h : P.common B) (e : P.bounded B)
    (j : Q.common B) (f : Q.bounded B) (b : L.common B) (g : L.bounded B)
    (c : B.averaging) (a r ω : State A) (p : distinguish a r) (R : Geometry A X V)
    {J : Set ℝ} {t u : ℝ} (ht : t ∈ J) (hu : u ∈ J)
    (μ : Measure X) {G k : ℝ} (hg : 0 < G) (hk : 0 ≤ k)
    (C D : Joint.Channel A) (x l y m : ℝ)
    {ν : Measure Y} {v : Y → X} {d : Register Y}
    (me : Measurable (Coherent.panel ω R t G k)) (w₁ : Measurable v)
    (cov : covers ν v μ) (cell : Cells ν d) (T : Y → selfAdjoint A)
    {β : Measure Z} {v' : Z → X} {d' : Register Z}
    (me' : Measurable (Coherent.panel ω R u G k)) (w₂ : Measurable v')
    (cov' : covers β v' μ) (cell' : Cells β d') (T' : Z → selfAdjoint A) :
    let i := gains (P.system B h).pull a r ω C x l
    let first := integrate (Q.system B j).pull (Q.reversible B j f c) a r ω R t G k i d v T
    let last := integrate (L.system B b).pull (L.reversible B b g c) a r ω R u G k i d' v' T'
    determines (P.system B h).pull ∧ determines (Q.system B j).pull ∧
    determines (L.system B b).pull ∧ 0 < i ∧
    i = gains (Q.system B j).pull a r ω D y m ∧
    (∀ z, 0 ≤ localMass ω (R.volume t z) G k (R.field t z)) ∧
    first = R.total μ G k ω t ∧ last = R.total μ G k ω u ∧
    (IsOpen J → R.fixed J → first = last) := by
  have old := P.history B h e c
  have one := Q.history B j f c
  have two := L.history B b g c
  have q := old.2.2 a r ω C x l
  have i := q.symm ▸ Tomography.signal _ _ cstar p
  have first := receive _ (Q.reversible B j f c) a r ω R i q me w₁ cov cell T
  have last := receive _ (L.reversible B b g c) a r ω R i q me' w₂ cov' cell' T'
  exact ⟨old.2.1,one.2.1,two.2.1,i,q.trans (one.2.2 a r ω D y m).symm,
    fun _ => mass_nn ω _ hg hk _,first,last,
    fun o fixed => first.trans ((R.static μ G k ω o fixed ht hu).trans last.symm)⟩

end Protocol

theorem response_add (x y z : A) (hz : ‖z‖ ≤ 1) :
    response y z ≤ 2*dist y x + response x z := by
  have t : y*z-z*y = ((y-x)*z-z*(y-x)) + (x*z-z*x) := by
    rw [sub_mul,mul_sub]
    abel
  have h := response_bound 0 (y-x) z hz (Commute.zero_left _)
  rw [dist_zero_right,← dist_eq_norm] at h
  unfold response at *
  rw [t]
  exact (norm_add_le _ _).trans (by gcongr)

/-- A sharp obstruction observable without fitting any limiting
state. At each fixed site the exterior operation becomes invisible. -/
theorem remote_bound (F : Approx A) (z : ℕ → A) (size : ∀ n, ‖z n‖ ≤ 1)
    (out : ∀ x : A, Tendsto (fun n => response x (z n)) atTop (𝓝 0))
    (y : A) {e : ℝ} (h : 2*F.gap y < e) :
    ∀ᶠ n in atTop, response y (F.model n (z n)) ≤ e := by
  have j : F.gap y < e/2 := by linarith
  obtain ⟨_,⟨x,rfl⟩,d⟩ := (Metric.infDist_lt_iff (Set.range_nonempty _)).mp j
  have k := ((tendsto_const_nhds (x := y)).dist (F.point x)).const_mul 2
  filter_upwards [(k.add (out x)).eventually (gt_mem_nhds
    (by linarith : 2*dist y (F.result x)+0 < e))] with n hn
  have q := response_add (F.model n x) y (F.model n (z n))
    (by rw [StarAlgEquiv.norm_map]; exact size n)
  rw [← response_move _ (F.model n x),StarAlgEquiv.symm_apply_apply] at q
  exact q.trans (le_of_lt hn)

theorem remote_of_return (F : Approx A) (z : ℕ → A) (a : A)
    (r : ∀ n, F.model n (z n) = a) (x : A) (k : Commute (F.result x) a) :
    Tendsto (fun n => response x (z n)) atTop (𝓝 0) := by
  have h := ((F.point x).mul (tendsto_const_nhds (x := a))).sub
    ((tendsto_const_nhds (x := a)).mul (F.point x))
  rw [k.eq,sub_self] at h
  have g := h.norm
  rw [norm_zero] at g
  refine g.congr' (Eventually.of_forall fun n => ?_)
  change response (F.model n x) a = _
  rw [← r n,← response_move,StarAlgEquiv.symm_apply_apply]

namespace Source

/-- Density from an absolute two-level calibration. -/
def level (z : A) (a : ℝ) := (a^2)⁻¹ • ((1+1+1:A) + z)

def data (p : State A) (z : A) (a : ℝ) : Prop :=
  let t := level z a
  p.ev t = 3/a^2 ∧ p.ev (t*t) - (p.ev t)^2 = 1/a^4 ∧
  p.ev (-(3:ℝ)⁻¹ • t) = -(1/a^2) ∧
  (2*Real.pi^2*a^3)*p.ev t = 6*Real.pi^2*a

theorem moments (p : State A) (z : A) (h : star z = z) (q : z*z = 1)
    (m : p.ev z = 0) {a : ℝ} (ha : 0 < a) : data p z a := by
  let v := (1+1+1:A) + z
  have sa : star v = v := by simp [v,h]
  have first : p.ev v = 3 := by simp [v,p.unit,m]; norm_num
  have k : p.ev (v*v) = 10 := by
    simp only [v,mul_add,add_mul,mul_one,one_mul,q,map_add,p.unit,m]
    norm_num
  have s : star (v*v) = v*v := by rw [star_mul,sa]
  have g : star (level z a) = level z a := by simp [level,h]
  have value : p.ev (level z a) = 3/a^2 := by
    rw [level,scale_sa p sa, first]
    ring
  refine ⟨value,?_,?_,?_⟩
  · rw [value,level,smul_mul_assoc,mul_smul_comm,smul_smul,scale_sa p s,k]
    field_simp
    ring
  · rw [scale_sa p g,value]; ring
  · rw [value]; field_simp; ring

end Source

open scoped InnerProductSpace ComplexConjugate

namespace Shift

/-- A single quantum particle on a countable chain. -/
abbrev H := lp (fun _ : ℕ => ℂ) 2
abbrev Op := H →L[ℂ] H

def e (j : ℕ) : H := lp.single 2 j 1

theorem norm_e (j : ℕ) : ‖e j‖ = 1 := by
  rw [e, lp.norm_single (by norm_num : (0:ENNReal) < 2), norm_one]

theorem orth (i j : ℕ) : ⟪e i, e j⟫_ℂ = if i=j then 1 else 0 := by
  by_cases h : i = j
  · subst j
    rw [inner_self_eq_norm_sq_to_K,norm_e]
    simp
  · simp [e, lp.inner_single_left,lp.single_apply,Pi.single_eq_of_ne,h]

def ket (x y : H) : Op := (innerSL ℂ y).smulRight x

theorem ket_apply (x y a : H) : ket x y a = ⟪y,a⟫_ℂ • x := rfl

theorem product (U : Op) (x y : H) :
    U * ket x y * star U = ket (U x) (U y) := by
  apply ContinuousLinearMap.ext
  intro z
  simp only [ContinuousLinearMap.mul_apply, ket_apply, Intrinsic.Exchange.move, map_smul]

theorem adjoint (x y : H) : star (ket x y) = ket y x := by
  apply ContinuousLinearMap.ext
  intro a
  refine ext_inner_left ℂ fun b => ?_
  rw [Intrinsic.Exchange.move,ket_apply,ket_apply,inner_smul_left,inner_smul_right,
    inner_conj_symm]
  ring

def mat (i j : ℕ) := ket (e i) (e j)
def edge (i : ℕ) : H := e i - e (i+1)
def swap (i : ℕ) : Op := 1 - ket (edge i) (edge i)

theorem self (i : ℕ) : star (swap i) = swap i := by
  rw [swap,star_sub,star_one,adjoint]

theorem action (i : ℕ) (x : H) :
    swap i x = x - ⟪edge i,x⟫_ℂ • edge i := rfl

theorem length (i : ℕ) : ⟪edge i,edge i⟫_ℂ = 2 := by
  simp [edge,inner_sub_left,inner_sub_right,orth]
  ring

theorem twice (i : ℕ) : swap i * swap i = 1 := by
  apply ContinuousLinearMap.ext
  intro a
  rw [ContinuousLinearMap.mul_apply,action,action,inner_sub_right,inner_smul_right,length,
    ContinuousLinearMap.one_apply]
  module

theorem sends (i : ℕ) : swap i (e i) = e (i+1) := by
  rw [action]
  simp [edge,inner_sub_left,orth]

theorem back (i : ℕ) : swap i (e (i+1)) = e i := by
  rw [← sends i,← ContinuousLinearMap.mul_apply,twice,ContinuousLinearMap.one_apply]

theorem fixed (i j : ℕ) (h : i ≠ j) (t : i+1 ≠ j) : swap i (e j) = e j := by
  simp [action,edge,inner_sub_left,orth,h,t]

theorem matrix (i : ℕ) :
    swap i = 1 - (mat i i - mat i (i+1) - mat (i+1) i + mat (i+1) (i+1)) := by
  apply ContinuousLinearMap.ext
  intro x
  simp only [action,edge,mat,ket_apply,ContinuousLinearMap.add_apply,
    ContinuousLinearMap.sub_apply,ContinuousLinearMap.one_apply,inner_sub_left]
  module

/-- Uniform closure of the algebraic local observables and scalars. -/
def D := StarAlgebra.adjoin ℂ {a : Op | ∃ i j, a = mat i j}
def M := D.topologicalClosure

instance closed_M : IsClosed (M : Set Op) := D.isClosed_topologicalClosure

instance full_M : CStarAlgebra M := StarSubalgebra.cstarAlgebra M

instance nonzero_M : Nontrivial M := by
  haveI : Nontrivial H := ⟨e 0,0,by intro h; simpa [h] using norm_e 0⟩
  exact ⟨0,1,fun h => zero_ne_one (congrArg (fun t : M => (t:Op)) h)⟩

scoped instance order_M : PartialOrder M := CStarAlgebra.spectralOrder M
scoped instance star_M : StarOrderedRing M := CStarAlgebra.spectralOrderedRing M

theorem entry (i j : ℕ) : mat i j ∈ D :=
  StarAlgebra.subset_adjoin ℂ _ ⟨i,j,rfl⟩

theorem local_swap (i : ℕ) : swap i ∈ D := by
  rw [matrix]
  exact D.sub_mem D.one_mem (D.add_mem
    (D.sub_mem (D.sub_mem (entry i i) (entry i (i+1))) (entry (i+1) i)) (entry (i+1) (i+1)))

def S (i : ℕ) : M := ⟨swap i,subset_closure (s := (D:Set Op)) (local_swap i)⟩

theorem S_adj (i : ℕ) : star (S i) = S i := Subtype.ext (self i)
theorem S_unit (i : ℕ) : S i * S i = 1 := Subtype.ext (twice i)

def pulse (i : ℕ) : Exposure.Record M univ :=
  ClosedChannel.Pulse.timed (S_adj i) (S_unit i) (fun _ _ => 0)

def step (i : ℕ) : M ≃⋆ₐ[ℂ] M :=
  Local.gate (pulse i) (s := 0) (t := Real.pi/2) trivial trivial (by positivity)

theorem implement (i : ℕ) (x : M) : step i x = S i * x * S i := by
  change ClosedChannel.Pulse.applied (S i) _ _ x = _
  rw [ClosedChannel.Pulse.end_gate,S_adj]

def stages (n : ℕ) := Local.compose step n

def path : ℕ → Op :=
  Nat.rec (motive := fun _ => Op) 1 (fun n U => U * swap n)

theorem path_step (n : ℕ) : path (n+1) = path n * swap n := rfl

theorem representation (n : ℕ) (x : M) :
    (stages n x : Op) = path n * (x:Op) * star (path n) := by
  induction n generalizing x with
  | zero =>
    change (x:Op) = (1:Op) * (x:Op) * star (1:Op)
    simp
  | succ n ih =>
    change (stages n (step n x) : Op) = _
    rw [ih,implement,path_step,star_mul,self]
    change path n * (swap n * (x:Op) * swap n) * star (path n) = _
    simp only [mul_assoc]

theorem outside {n i : ℕ} (h : n < i) : path n (e i) = e i := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [path_step,ContinuousLinearMap.mul_apply,fixed n i (by omega) (by omega),ih (by omega)]

theorem shift {n i : ℕ} (h : i < n) : path n (e i) = e (i+1) := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [path_step,ContinuousLinearMap.mul_apply]
    by_cases a : i=n
    · subst i
      rw [sends, outside (by omega)]
    · rw [fixed n i (by omega) (by omega),ih (by omega)]

theorem unitary (n : ℕ) :
    path n * star (path n) = 1 ∧ star (path n) * path n = 1 := by
  induction n with
  | zero =>
    change (1:Op)*star (1:Op) = 1 ∧ star (1:Op)*(1:Op) = 1
    simp
  | succ n ih =>
    rw [path_step,star_mul,self]
    constructor
    · rw [mul_assoc,← mul_assoc (swap n),twice,one_mul,ih.1]
    · rw [mul_assoc,← mul_assoc (star (path n)),ih.2,one_mul,twice]

def vacuum : Op := mat 0 0

theorem vacuum_star : star vacuum = vacuum := adjoint _ _

theorem skips (i j : ℕ) : Commute (mat (i+1) (j+1)) vacuum := by
  change mat _ _ * vacuum = vacuum * mat _ _
  apply ContinuousLinearMap.ext
  intro a
  simp [ContinuousLinearMap.mul_apply,vacuum,mat,ket_apply,orth]

/-- The output of every local polynomial is eventually constant
and commutes with the first-site projector. -/
def stable (x : Op) := ∃ y : Op, Commute y vacuum ∧
  ∀ᶠ n in atTop, path n * x * star (path n) = y

theorem on_entry (i j : ℕ) : stable (mat i j) := by
  refine ⟨_,skips i j,?_⟩
  filter_upwards [eventually_gt_atTop i,eventually_gt_atTop j] with n hi hj
  rw [mat,product,shift hi,shift hj]
  rfl

theorem on_scalar (z : ℂ) : stable (algebraMap ℂ Op z) := by
  refine ⟨_,Algebra.commutes z vacuum,Eventually.of_forall fun n => ?_⟩
  rw [← Algebra.commutes z, mul_assoc,(unitary n).1,mul_one]

theorem plus {x y : Op} (hx : stable x) (hy : stable y) : stable (x+y) := by
  obtain ⟨b,k,u⟩ := hx
  obtain ⟨c,l,v⟩ := hy
  refine ⟨_, k.add_left l,?_⟩
  filter_upwards [u,v] with n h e
  rw [mul_add,add_mul,h,e]

theorem times {x y : Op} (hx : stable x) (hy : stable y) : stable (x*y) := by
  obtain ⟨b,k,u⟩ := hx
  obtain ⟨c,l,v⟩ := hy
  refine ⟨_,k.mul_left l,?_⟩
  filter_upwards [u,v] with n h e
  rw [← h,← e]
  simp only [mul_assoc]
  rw [← mul_assoc (star (path n)) (path n),(unitary n).2,one_mul]

theorem adj {x : Op} (hx : stable x) : stable (star x) := by
  obtain ⟨b,k,u⟩ := hx
  have e : Commute (star b) vacuum := by
    have h := congrArg star k.eq.symm
    rwa [star_mul,star_mul,vacuum_star] at h
  refine ⟨_,e,?_⟩
  filter_upwards [u] with n hn
  rw [← hn,star_mul,star_mul,star_star,mul_assoc]

theorem stable_local (x : Op) (hx : x ∈ D) : stable x := by
  refine StarAlgebra.adjoin_induction (p := fun a _ => stable a) ?_ on_scalar
    (fun _ _ _ _ => plus) (fun _ _ _ _ => times) (fun _ _ => adj) hx
  rintro _ ⟨i,j,rfl⟩
  exact on_entry i j

def source : Set M := {x | (x:Op) ∈ D}

theorem dense : Dense source := by
  intro x
  apply Metric.mem_closure_iff.mpr
  intro ε he
  obtain ⟨y,hy,h⟩ := Metric.mem_closure_iff.mp
    (show (x:Op) ∈ closure (D:Set Op) from x.property) ε he
  exact ⟨⟨y,D.le_topologicalClosure hy⟩,hy,h⟩

theorem stabilizes (x : M) (hx : x ∈ source) :
    ∃ y : M, Commute (y:Op) vacuum ∧ ∀ᶠ n in atTop, stages n x = y := by
  obtain ⟨y,k,h⟩ := stable_local x hx
  obtain ⟨i,hi⟩ := h.exists
  have q : (stages i x : Op) = y := (representation i x).trans hi
  refine ⟨stages i x,by rwa [q],?_⟩
  filter_upwards [h] with n hn
  exact Subtype.ext (((representation n x).trans hn).trans q.symm)

def system : Approx M where
  model := stages
  regular := by
    apply dense_extension _ dense
    intro x hx
    obtain ⟨y,_,h⟩ := stabilizes x hx
    exact Tendsto.cauchySeq ((tendsto_const_nhds (x := y)).congr' (h.mono fun _ hz => hz.symm))

theorem stable_value (x : M) (hx : x ∈ source) :
    Commute (system.result x : Op) vacuum := by
  obtain ⟨y,k,h⟩ := stabilizes x hx
  have e : system.result x = y :=
    tendsto_nhds_unique (system.point _) ((tendsto_const_nhds (x := y)).congr' (h.mono fun _ hz => hz.symm))
  rwa [e]

theorem misses (x : M) : Commute (system.result x : Op) vacuum := by
  have c : Continuous fun y : M => (system.result y : Op) :=
    continuous_subtype_val.comp system.closed.continuous
  have k : IsClosed {y : M | (system.result y : Op)*vacuum =
      vacuum*(system.result y : Op)} :=
    isClosed_eq (c.mul continuous_const) (continuous_const.mul c)
  exact closure_minimal (s := source) (fun y hy => (stable_value y hy).eq) k (dense x)

open Intrinsic.Exchange (Ray ray)

def phase : Op := 1 - (vacuum + vacuum)

theorem projected : vacuum * vacuum = vacuum := by
  apply ContinuousLinearMap.ext
  intro a
  simp [ContinuousLinearMap.mul_apply,vacuum,mat,ket_apply,orth]

theorem phase_star : star phase = phase := by rw [phase,star_sub,star_one,star_add,vacuum_star]

theorem phase_twice : phase * phase = 1 := by
  simp only [phase,sub_mul,add_mul,mul_sub,mul_add,projected,one_mul,mul_one]
  abel

theorem phase_norm (x : H) : ‖phase x‖ = ‖x‖ := by
  have h := Intrinsic.Exchange.move phase x (phase x)
  rw [phase_star,← ContinuousLinearMap.mul_apply,phase_twice,ContinuousLinearMap.one_apply] at h
  have a := congrArg Complex.re h
  simp only [Intrinsic.Exchange.square] at a
  nlinarith [norm_nonneg x,norm_nonneg (phase x)]

theorem plus_norm : ‖e 0 + e 1‖ = Real.sqrt 2 := by
  have a := norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero (e 0) (e 1)
    (𝕜 := ℂ) (by simp [orth])
  rw [norm_e,norm_e] at a
  nlinarith [Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2),Real.sqrt_nonneg 2,
    norm_nonneg (e 0+e 1)]

def u : Ray H := ⟨((Real.sqrt 2 : ℂ)⁻¹) • (e 0 + e 1), by
  rw [norm_smul, norm_inv,Complex.norm_real,Real.norm_eq_abs,
    abs_of_nonneg (Real.sqrt_nonneg _),plus_norm,inv_mul_cancel₀ (by positivity)]⟩

def w : Ray H := ⟨phase u,(phase_norm _).trans u.property⟩

theorem phase_effect : phase (e 0 + e 1) = e 1 - e 0 := by
  simp [phase,vacuum,mat,ket_apply,inner_add_right,orth]

theorem good : swap 0 u = (u:H) := by
  simp only [u,map_smul,map_add,sends,back]
  rw [add_comm]

theorem bad : swap 0 w = -(w:H) := by
  simp only [w,u,map_smul,phase_effect,map_sub,back,sends]
  rw [← neg_sub,smul_neg]

def read (r : Ray H) : State M where
  ev := (ray r).ev.comp M.subtype.toAddMonoidHom
  unit := (ray r).unit
  positive x := (ray r).positive x

theorem expected (r : Ray H) (x : M) :
    (read r).ev x = (⟪(r:H),(x:Op) r⟫_ℂ).re := rfl

theorem same (x : M) : (read u).ev (system.pull x) = (read w).ev (system.pull x) := by
  let y := (system.result x : Op)
  have a : y*phase = phase*y := by
    have k : y*vacuum = vacuum*y := (misses x).eq
    rw [phase,mul_sub,sub_mul,add_mul,mul_add,k,mul_one,one_mul]
  change (⟪(u:H),y u⟫_ℂ).re = (⟪phase u,y (phase u)⟫_ℂ).re
  rw [← Intrinsic.Exchange.move,phase_star,← ContinuousLinearMap.mul_apply,
    ← ContinuousLinearMap.mul_apply (phase * y),← a,mul_assoc,phase_twice,mul_one]

theorem contrast : (read u).ev (S 0) - (read w).ev (S 0) = 2 := by
  change (⟪(u:H),swap 0 u⟫_ℂ).re - (⟪(w:H),swap 0 w⟫_ℂ).re = _
  rw [good,bad,inner_neg_right,Intrinsic.Exchange.value,Intrinsic.Exchange.value]
  norm_num

/-- Use the general C*-algebra instances directly on the closed
subalgebra. This avoids a large search through ambient operator instances. -/
theorem starScalar (B : Type*) [CStarAlgebra B] : StarModule ℝ B := inferInstance
theorem normUnit (B : Type*) [CStarAlgebra B] [Nontrivial B] :
    NormOneClass B := inferInstance
def realAction (B : Type*) [CStarAlgebra B] : Module ℝ (selfAdjoint B) := inferInstance

local instance (priority := high) : StarModule ℝ M := starScalar M
local instance (priority := high) : NormOneClass M := normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := realAction M

def meter : selfAdjoint M := ⟨S 0,S_adj _⟩

theorem initial : (observe (read u) (read w)).I = 1/2 := by
  have a : ((read u).trial (read w)).gain meter = 1 := by
    change 2 * (((read u).ev (S 0) - (read w).ev (S 0))/2) -
      ((read u).ev (S 0 * S 0) + (read w).ev (S 0 * S 0))/2 = 1
    rw [contrast,S_unit,State.unit,State.unit]
    norm_num
  apply le_antisymm (Experiment.bounds _).2
  change 1/2 ≤ ((read u).trial (read w)).total / 2
  linarith [((read u).trial (read w)).universal meter]

theorem lost : agree system.pull (read u) (read w) := fun x => same x

theorem separation_fails : ¬ determines system.pull := by
  intro r
  have k : (read u).ev (S 0) = (read w).ev (S 0) := r _ _ lost meter
  have h := contrast
  rw [k,sub_self] at h
  norm_num at h

theorem norm_first : ‖S 0‖ = 1 := by
  have h := CStarRing.norm_star_mul_self (x := S 0)
  rw [S_adj,S_unit,norm_one] at h
  nlinarith [norm_nonneg (S 0)]

theorem gap : system.gap (S 0) = 1 := by
  have a := system.upper meter _ _ lost
  change (read u).ev (S 0) - (read w).ev (S 0) ≤ 2 * system.gap (S 0) at a
  rw [contrast] at a
  have b : system.gap (S 0) ≤ dist (S 0) 0 :=
    Metric.infDist_le_dist_of_mem ⟨0,map_zero system.pull⟩
  rw [dist_zero_right,norm_first] at b
  linarith

theorem escape : system.excluded (S 0) 1 := (system.separation _ _).mpr gap.ge

def finiteReading (n : ℕ) : M →⋆ₐ[ℝ] M :=
  StarAlgHom.restrictScalars ℝ (stages n : M →⋆ₐ[ℂ] M)

theorem equality (n : ℕ) : Function.Bijective (finiteReading n) := (stages n).bijective

theorem finite_gain (n : ℕ) (ω : State M) (C : Joint.Channel M) (x l : ℝ) :
    gains (finiteReading n) (read u) (read w) ω C x l = 1/2 :=
  (value _ (equality n) _ _ _ _ _ _).trans initial

theorem terminal_gain (ω : State M) (C : Joint.Channel M) (x l : ℝ) :
    gains system.pull (read u) (read w) ω C x l = 0 :=
  (Joint.formulas _ _ _ _ _).2.2.trans (Tomography.invisible lost)

/-- A record can leave every compact family of controls even when
every finite run consists solely of the tested reversible pulses. -/
theorem counterexample (ω : State M) (C : Joint.Channel M) (x l : ℝ) :
    (∀ n, determines (finiteReading n) ∧
      gains (finiteReading n) (read u) (read w) ω C x l = 1/2) ∧
    (∀ y, Tendsto (fun n => finiteReading n y) atTop (𝓝 (system.pull y))) ∧
    ¬ determines system.pull ∧
    gains system.pull (read u) (read w) ω C x l = 0 ∧ system.excluded (S 0) 1 :=
  ⟨fun n => ⟨necessary _ (scores _ (equality n)),finite_gain n _ _ _ _⟩,system.point,
    separation_fails,terminal_gain _ _ _ _,escape⟩

theorem last_site (n : ℕ) : path n (e n) = e 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [path_step,ContinuousLinearMap.mul_apply,back,ih]

def far (n : ℕ) : M :=
  ⟨1 - (mat n n + mat n n), D.le_topologicalClosure
    (D.sub_mem D.one_mem (D.add_mem (entry n n) (entry n n)))⟩

theorem returns (n : ℕ) : stages n (far n) = far 0 := by
  apply Subtype.ext
  rw [representation]
  change path n * (1-(ket (e n) (e n)+ket (e n) (e n))) * star (path n) =
    1-(ket (e 0) (e 0)+ket (e 0) (e 0))
  rw [mul_sub,mul_one,sub_mul,mul_add,add_mul,(unitary n).1,product,last_site]

theorem zero_phase : (far 0 : Op) = phase := rfl

theorem phase_size (n : ℕ) : ‖far n‖ = 1 := by
  rw [← StarAlgEquiv.norm_map (stages n),returns]
  letI : Nontrivial H := ⟨e 0,0,by intro h; simpa [h] using norm_e 0⟩
  change ‖phase‖ = 1
  have h := CStarRing.norm_star_mul_self (x := phase)
  rw [phase_star,phase_twice,norm_one] at h
  nlinarith [norm_nonneg phase]

theorem remote (x : M) : Tendsto (fun n => response x (far n)) atTop (𝓝 0) := by
  have k : Commute (system.result x) (far 0) := by
    change system.result x * far 0 = far 0 * system.result x
    apply Subtype.ext
    change (system.result x:Op)*phase = phase*(system.result x:Op)
    rw [phase,mul_sub,sub_mul,add_mul,mul_add,(misses x).eq,mul_one,one_mul]
  exact remote_of_return system far _ returns x k

theorem phase_start : phase (e 0) = -e 0 := by
  simp [phase,vacuum,mat,ket_apply,orth]
theorem phase_next : phase (e 1) = e 1 := by
  simp [phase,vacuum,mat,ket_apply,orth]

theorem remote_response (n : ℕ) : response (S 0) (stages n (far n)) = 2 := by
  rw [returns]
  apply le_antisymm
  · have k := response_bound 0 (S 0) (far 0) (phase_size _).le (Commute.zero_left _)
    rwa [dist_zero_right,norm_first,mul_one] at k
  · change 2 ≤ ‖swap 0 * phase - phase * swap 0‖
    have q := (swap 0 * phase - phase * swap 0).le_opNorm (e 0)
    rw [ContinuousLinearMap.sub_apply,ContinuousLinearMap.mul_apply,ContinuousLinearMap.mul_apply,
      phase_start,map_neg,sends,phase_next,norm_e,mul_one] at q
    rw [show -e 1 - e 1 = (-2:ℂ) • e 1 by module,norm_smul,norm_e,mul_one] at q
    norm_num at q
    exact q

theorem saturation :
    (∀ n, ‖far n‖ ≤ 1) ∧
    (∀ x, Tendsto (fun n => response x (far n)) atTop (𝓝 0)) ∧
    (∀ n, response (S 0) (system.model n (far n)) = 2 * system.gap (S 0)) ∧
    (∀ y e, 2*system.gap y < e →
      ∀ᶠ n in atTop, response y (system.model n (far n)) ≤ e) := by
  have b : ∀ n, ‖far n‖ ≤ 1 := fun n => (phase_size n).le
  exact ⟨b,remote,fun n => (remote_response n).trans (by rw [gap,mul_one]),
    fun y _ => remote_bound system far b remote y⟩

/-- The two states have the same longitudinal moments at every cutoff.
These are source data at the measurement events. No stress tensor for
unboundedly many controls is inferred from these identities. -/
def Z : M := far 0

theorem Z_adj : star Z = Z := Subtype.ext phase_star
theorem Z_unit : Z * Z = 1 := Subtype.ext phase_twice

theorem opposite : ⟪(u:H),(w:H)⟫_ℂ = 0 := by
  have a := Intrinsic.Exchange.move (swap 0) (u:H) (w:H)
  rw [self,good,bad,inner_neg_right] at a
  apply (mul_eq_zero.mp (show (2:ℂ)*⟪(u:H),(w:H)⟫_ℂ = 0 by
    rw [two_mul,← neg_eq_iff_add_eq_zero]
    exact a)).resolve_left (by norm_num)

theorem unbiased : (read u).ev Z = 0 ∧ (read w).ev Z = 0 := by
  have a : (read u).ev Z = 0 := by
    change (⟪(u:H),(w:H)⟫_ℂ).re = 0
    rw [opposite,Complex.zero_re]
  have b : (read w).ev Z = 0 := by
    change (⟪(w:H),phase (phase u)⟫_ℂ).re = 0
    rw [← ContinuousLinearMap.mul_apply,phase_twice,ContinuousLinearMap.one_apply,
      ← inner_conj_symm,opposite]
    simp
  exact ⟨a,b⟩

theorem mapped (n : ℕ) : stages (n+1) Z = far 1 := by
  apply Subtype.ext
  rw [representation]
  change path (n+1) * (1-(ket (e 0) (e 0)+ket (e 0) (e 0))) * star (path (n+1)) =
    1-(ket (e 1) (e 1)+ket (e 1) (e 1))
  rw [mul_sub,mul_one,sub_mul,mul_add,add_mul,(unitary _).1,product,
    shift (Nat.succ_pos n)]

theorem measured : system.pull Z = far 1 := by
  refine tendsto_nhds_unique (system.point Z) ((tendsto_const_nhds (x := far 1)).congr' ?_)
  filter_upwards [eventually_gt_atTop 0] with n hn
  cases n with
  | zero => omega
  | succ m => exact (mapped m).symm

theorem still : (read u).ev (far 1) = 0 ∧ (read w).ev (far 1) = 0 := by
  have a : far 1 = S 0 * Z * S 0 := (mapped 0).symm.trans (implement 0 Z)
  have b : (read u).ev (far 1) = 0 := by
    rw [a,expected]
    change (⟪(u:H),(swap 0 * phase * swap 0) u⟫_ℂ).re = 0
    rw [ContinuousLinearMap.mul_apply,good,ContinuousLinearMap.mul_apply]
    change (⟪(u:H),swap 0 w⟫_ℂ).re = 0
    rw [bad,inner_neg_right,opposite]
    simp
  exact ⟨b,(congrArg (read w).ev measured.symm).trans
    ((same Z).symm.trans ((congrArg (read u).ev measured).trans b))⟩

theorem balance (n : ℕ) :
    (read u).ev (finiteReading n Z) = 0 ∧ (read w).ev (finiteReading n Z) = 0 := by
  cases n with
  | zero => exact unbiased
  | succ n =>
    change (read u).ev (stages (n+1) Z) = 0 ∧ (read w).ev (stages (n+1) Z) = 0
    rw [mapped]
    exact still

theorem stress {a : ℝ} (ha : 0 < a) (n : ℕ) :
    Source.data (restrictState (read u) (finiteReading n)) Z a ∧
    Source.data (restrictState (read w) (finiteReading n)) Z a ∧
    Source.data (restrictState (read u) system.pull) Z a ∧
    Source.data (restrictState (read w) system.pull) Z a := by
  have hu : (read u).ev (system.pull Z) = 0 := by rw [measured]; exact still.1
  have hw : (read w).ev (system.pull Z) = 0 := by rw [measured]; exact still.2
  exact ⟨Source.moments _ _ Z_adj Z_unit (balance n).1 ha,
    Source.moments _ _ Z_adj Z_unit (balance n).2 ha,
    Source.moments _ _ Z_adj Z_unit hu ha,
    Source.moments _ _ Z_adj Z_unit hw ha⟩

end Shift

end SymmetryOrder.SpatialLimit

#print axioms SymmetryOrder.SpatialLimit.Approx.point
#print axioms SymmetryOrder.SpatialLimit.Approx.unit
#print axioms SymmetryOrder.SpatialLimit.Approx.maps_star
#print axioms SymmetryOrder.SpatialLimit.Approx.maps_smul
#print axioms SymmetryOrder.SpatialLimit.Approx.iso
#print axioms SymmetryOrder.SpatialLimit.Approx.closed
#print axioms SymmetryOrder.SpatialLimit.Approx.compact_test
#print axioms SymmetryOrder.SpatialLimit.Approx.separation
#print axioms SymmetryOrder.SpatialLimit.Approx.attained
#print axioms SymmetryOrder.SpatialLimit.Approx.local_test
#print axioms SymmetryOrder.SpatialLimit.Approx.bounded_menu
#print axioms SymmetryOrder.SpatialLimit.Approx.inverse
#print axioms SymmetryOrder.SpatialLimit.Witness.span
#print axioms SymmetryOrder.SpatialLimit.Witness.rule
#print axioms SymmetryOrder.SpatialLimit.Witness.positiveExtension
#print axioms SymmetryOrder.SpatialLimit.Approx.witness
#print axioms SymmetryOrder.SpatialLimit.Approx.detected
#print axioms SymmetryOrder.SpatialLimit.Approx.mean_upper
#print axioms SymmetryOrder.SpatialLimit.Approx.upper
#print axioms SymmetryOrder.SpatialLimit.Approx.sharp
#print axioms SymmetryOrder.SpatialLimit.Approx.onto
#print axioms SymmetryOrder.SpatialLimit.Approx.faithful
#print axioms SymmetryOrder.SpatialLimit.Approx.criterion
#print axioms SymmetryOrder.SpatialLimit.dense_extension
#print axioms SymmetryOrder.SpatialLimit.Boxes.compact
#print axioms SymmetryOrder.SpatialLimit.Boxes.transfer
#print axioms SymmetryOrder.SpatialLimit.Boxes.criterion
#print axioms SymmetryOrder.SpatialLimit.Boxes.lightcone
#print axioms SymmetryOrder.SpatialLimit.Local.radius
#print axioms SymmetryOrder.SpatialLimit.Local.circuit
#print axioms SymmetryOrder.SpatialLimit.Local.short_layer
#print axioms SymmetryOrder.SpatialLimit.Local.isolation
#print axioms SymmetryOrder.SpatialLimit.Scan.whole
#print axioms SymmetryOrder.SpatialLimit.response_bound
#print axioms SymmetryOrder.SpatialLimit.response_move
#print axioms SymmetryOrder.SpatialLimit.Regions.upper
#print axioms SymmetryOrder.SpatialLimit.Regions.local_value
#print axioms SymmetryOrder.SpatialLimit.Regions.deviation
#print axioms SymmetryOrder.SpatialLimit.Regions.lower
#print axioms SymmetryOrder.SpatialLimit.Regions.zero_iff
#print axioms SymmetryOrder.SpatialLimit.Regions.transfer
#print axioms SymmetryOrder.SpatialLimit.Regions.criterion
#print axioms SymmetryOrder.SpatialLimit.Regions.causal
#print axioms SymmetryOrder.SpatialLimit.Protocol.reversible
#print axioms SymmetryOrder.SpatialLimit.Protocol.history
#print axioms SymmetryOrder.SpatialLimit.Protocol.survey
#print axioms SymmetryOrder.SpatialLimit.response_add
#print axioms SymmetryOrder.SpatialLimit.remote_bound
#print axioms SymmetryOrder.SpatialLimit.remote_of_return
#print axioms SymmetryOrder.SpatialLimit.Source.moments
#print axioms SymmetryOrder.SpatialLimit.Shift.norm_e
#print axioms SymmetryOrder.SpatialLimit.Shift.orth
#print axioms SymmetryOrder.SpatialLimit.Shift.ket_apply
#print axioms SymmetryOrder.SpatialLimit.Shift.product
#print axioms SymmetryOrder.SpatialLimit.Shift.adjoint
#print axioms SymmetryOrder.SpatialLimit.Shift.self
#print axioms SymmetryOrder.SpatialLimit.Shift.action
#print axioms SymmetryOrder.SpatialLimit.Shift.length
#print axioms SymmetryOrder.SpatialLimit.Shift.twice
#print axioms SymmetryOrder.SpatialLimit.Shift.sends
#print axioms SymmetryOrder.SpatialLimit.Shift.back
#print axioms SymmetryOrder.SpatialLimit.Shift.fixed
#print axioms SymmetryOrder.SpatialLimit.Shift.matrix
#print axioms SymmetryOrder.SpatialLimit.Shift.entry
#print axioms SymmetryOrder.SpatialLimit.Shift.local_swap
#print axioms SymmetryOrder.SpatialLimit.Shift.S_adj
#print axioms SymmetryOrder.SpatialLimit.Shift.S_unit
#print axioms SymmetryOrder.SpatialLimit.Shift.implement
#print axioms SymmetryOrder.SpatialLimit.Shift.path_step
#print axioms SymmetryOrder.SpatialLimit.Shift.representation
#print axioms SymmetryOrder.SpatialLimit.Shift.outside
#print axioms SymmetryOrder.SpatialLimit.Shift.shift
#print axioms SymmetryOrder.SpatialLimit.Shift.unitary
#print axioms SymmetryOrder.SpatialLimit.Shift.vacuum_star
#print axioms SymmetryOrder.SpatialLimit.Shift.skips
#print axioms SymmetryOrder.SpatialLimit.Shift.on_entry
#print axioms SymmetryOrder.SpatialLimit.Shift.on_scalar
#print axioms SymmetryOrder.SpatialLimit.Shift.plus
#print axioms SymmetryOrder.SpatialLimit.Shift.times
#print axioms SymmetryOrder.SpatialLimit.Shift.adj
#print axioms SymmetryOrder.SpatialLimit.Shift.stable_local
#print axioms SymmetryOrder.SpatialLimit.Shift.dense
#print axioms SymmetryOrder.SpatialLimit.Shift.stabilizes
#print axioms SymmetryOrder.SpatialLimit.Shift.stable_value
#print axioms SymmetryOrder.SpatialLimit.Shift.misses
#print axioms SymmetryOrder.SpatialLimit.Shift.projected
#print axioms SymmetryOrder.SpatialLimit.Shift.phase_star
#print axioms SymmetryOrder.SpatialLimit.Shift.phase_twice
#print axioms SymmetryOrder.SpatialLimit.Shift.phase_norm
#print axioms SymmetryOrder.SpatialLimit.Shift.plus_norm
#print axioms SymmetryOrder.SpatialLimit.Shift.phase_effect
#print axioms SymmetryOrder.SpatialLimit.Shift.good
#print axioms SymmetryOrder.SpatialLimit.Shift.bad
#print axioms SymmetryOrder.SpatialLimit.Shift.expected
#print axioms SymmetryOrder.SpatialLimit.Shift.same
#print axioms SymmetryOrder.SpatialLimit.Shift.contrast
#print axioms SymmetryOrder.SpatialLimit.Shift.starScalar
#print axioms SymmetryOrder.SpatialLimit.Shift.normUnit
#print axioms SymmetryOrder.SpatialLimit.Shift.initial
#print axioms SymmetryOrder.SpatialLimit.Shift.lost
#print axioms SymmetryOrder.SpatialLimit.Shift.separation_fails
#print axioms SymmetryOrder.SpatialLimit.Shift.norm_first
#print axioms SymmetryOrder.SpatialLimit.Shift.gap
#print axioms SymmetryOrder.SpatialLimit.Shift.escape
#print axioms SymmetryOrder.SpatialLimit.Shift.equality
#print axioms SymmetryOrder.SpatialLimit.Shift.finite_gain
#print axioms SymmetryOrder.SpatialLimit.Shift.terminal_gain
#print axioms SymmetryOrder.SpatialLimit.Shift.counterexample
#print axioms SymmetryOrder.SpatialLimit.Shift.last_site
#print axioms SymmetryOrder.SpatialLimit.Shift.returns
#print axioms SymmetryOrder.SpatialLimit.Shift.zero_phase
#print axioms SymmetryOrder.SpatialLimit.Shift.phase_size
#print axioms SymmetryOrder.SpatialLimit.Shift.remote
#print axioms SymmetryOrder.SpatialLimit.Shift.phase_start
#print axioms SymmetryOrder.SpatialLimit.Shift.phase_next
#print axioms SymmetryOrder.SpatialLimit.Shift.remote_response
#print axioms SymmetryOrder.SpatialLimit.Shift.saturation
#print axioms SymmetryOrder.SpatialLimit.Shift.Z_adj
#print axioms SymmetryOrder.SpatialLimit.Shift.Z_unit
#print axioms SymmetryOrder.SpatialLimit.Shift.opposite
#print axioms SymmetryOrder.SpatialLimit.Shift.unbiased
#print axioms SymmetryOrder.SpatialLimit.Shift.mapped
#print axioms SymmetryOrder.SpatialLimit.Shift.measured
#print axioms SymmetryOrder.SpatialLimit.Shift.still
#print axioms SymmetryOrder.SpatialLimit.Shift.balance
#print axioms SymmetryOrder.SpatialLimit.Shift.stress
