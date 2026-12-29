import SymmetryOrder

/-!
# What short-time tests imply for a joint quantum apparatus

The first argument uses smooth two-parameter transport on a unital
C*-algebra. The second (Exposure.Record) starts from short instruments
and does not require a generator, smoothness or an inverse. Neither
uses energy or stationarity. The calibration and access assumptions
for the joint measurements are separate premises.

Run from verification after building formal/SymmetryOrder.
  python check_channel.py --lean
-/

noncomputable section
open Set Filter Topology Real

namespace SymmetryOrder.ClosedChannel

open Prediction Rate Rate.Tomography Reaction

set_option autoImplicit false

variable {A : Type*} [CStarAlgebra A] {J : Set ℝ}

abbrev MapA (A : Type*) [CStarAlgebra A] := A →L[ℂ] A

/-- P s t pulls a reading at t back to the preparation at s.
Only the triangle s ≤ t has physical content. No inverse is specified. -/
structure Evolution (A : Type*) [CStarAlgebra A] (J : Set ℝ) where
  P : ℝ → ℝ → MapA A
  D : ℝ → MapA A
  region : IsOpen J
  interval : IsPreconnected J
  diagonal : ∀ t ∈ J, P t t = 1
  star_step : ∀ s ∈ J, ∀ t ∈ J, s ≤ t → ∀ x, P s t (star x) = star (P s t x)
  join : ∀ s ∈ J, ∀ t ∈ J, ∀ u ∈ J, s ≤ t → t ≤ u → P s t * P t u = P s u
  later : ∀ s ∈ J, ∀ t ∈ J, s ≤ t →
    HasDerivWithinAt (P s) (P s t * D t) (Ici s) t
  earlier : ∀ s ∈ J, ∀ t ∈ J, s ≤ t →
    DifferentiableWithinAt ℝ (fun r => P r t) (Iic t) s

/-- Evaluate the squared change of a probe across the short channel.
For a finite Kraus list this will be the sum of commutator squares. -/
def kick (Q : MapA A) (x : A) :=
  Q (star x * x) - Q (star x) * x - star x * Q x + star x * Q 1 * x

namespace Evolution

variable (E : Evolution A J) {s t u : ℝ}

/-- The right derivative of the unit effect is minus the outgoing port. -/
def shut : Prop := ∀ s ∈ J, E.D s 1 = 0

/-- A right-hand short-time experiment, allowing a new setting at each instant. -/
def quiet : Prop := ∀ s ∈ J, ∀ x : A,
  HasDerivWithinAt (fun t => kick (E.P s t) x) 0 (Ici s) s

/-- Being a unit as a linear operator need not imply a positive inverse. -/
theorem product_unit {x y : MapA A} (h : IsUnit y) :
    IsUnit (x*y) ↔ IsUnit x := by
  rcases h with ⟨w,rfl⟩
  refine ⟨fun r => ?_,fun r => r.mul w.isUnit⟩
  simpa [mul_assoc] using r.mul (w⁻¹).isUnit

theorem close_unit (hu : u ∈ J) :
    (∀ᶠ r in 𝓝 u, u ≤ r → IsUnit (E.P u r)) ∧
    (∀ᶠ r in 𝓝 u, r ≤ u → IsUnit (E.P r u)) := by
  have q : {z : MapA A | IsUnit z} ∈ 𝓝 (E.P u u) := by
    rw [E.diagonal _ hu]
    exact Units.isOpen.mem_nhds isUnit_one
  exact ⟨eventually_nhdsWithin_iff.mp ((E.later u hu u hu le_rfl).continuousWithinAt q),
    eventually_nhdsWithin_iff.mp
      ((E.earlier u hu u hu le_rfl).continuousWithinAt q)⟩

/-- A short interval needs only norm continuity at its diagonal.
Chaining such intervals gives a bounded linear inverse throughout. -/
theorem unit (hs : s ∈ J) (ht : t ∈ J) (h : s ≤ t) : IsUnit (E.P s t) := by
  have sub : Icc s t ⊆ J := E.interval.ordConnected.out hs ht
  let R := fun x y => IsUnit (E.P s x) ↔ IsUnit (E.P s y)
  have near : ∀ x ∈ Icc s t, ∀ᶠ y in 𝓝[Icc s t] x, R x y := by
    intro x hx
    obtain ⟨a,b⟩ := E.close_unit (sub hx)
    filter_upwards [self_mem_nhdsWithin,mem_nhdsWithin_of_mem_nhds a,
      mem_nhdsWithin_of_mem_nhds b] with y hy ay by'
    dsimp only [R]
    rcases le_total x y with e|e
    · rw [← E.join s hs x (sub hx) y (sub hy) hx.1 e, product_unit (ay e)]
    · rw [← E.join s hs y (sub hy) x (sub hx) hy.1 e, product_unit (by' e)]
  have v : R s t := isPreconnected_Icc.induction₂ R near
    (fun _ _ _ _ _ _ a b => a.trans b) (fun _ _ _ _ a => a.symm)
    (left_mem_Icc.mpr h) (right_mem_Icc.mpr h)
  exact v.mp (by rw [E.diagonal s hs]; exact isUnit_one)

theorem bijective (hs : s ∈ J) (ht : t ∈ J) (h : s ≤ t) :
    Function.Bijective (E.P s t) := by
  rcases E.unit hs ht h with ⟨w,e⟩
  rw [← e]
  have l : Function.LeftInverse (⇑(w⁻¹ : (MapA A)ˣ).val) (⇑w.val) :=
    fun x => by change ((w⁻¹).val * w.val) x = x; simp
  have r : Function.RightInverse (⇑(w⁻¹ : (MapA A)ˣ).val) (⇑w.val) :=
    fun x => by change (w.val * (w⁻¹).val) x = x; simp
  exact ⟨l.injective,r.surjective⟩

/-- Restriction of scalars for differentiating in real time. -/
theorem applied {P : ℝ → MapA A} {Q : MapA A} {f : ℝ → A} {v : A}
    {W : Set ℝ} (p : HasDerivWithinAt P Q W s) (q : HasDerivWithinAt f v W s) :
    HasDerivWithinAt (fun r => P r (f r)) (Q (f s) + P s v) W s := by
  have d := (ContinuousLinearMap.restrictScalarsL ℂ A A ℝ ℝ).hasFDerivAt
    |>.comp_hasDerivWithinAt s p
  exact d.clm_apply q

theorem at_probe {P : ℝ → MapA A} {Q : MapA A} {W : Set ℝ}
    (p : HasDerivWithinAt P Q W s) (x : A) :
    HasDerivWithinAt (fun r => P r x) (Q x) W s := by
  simpa only [map_zero,add_zero] using applied p (hasDerivWithinAt_const s W x)

theorem slope (hs : s ∈ J) (x : A) :
    HasDerivWithinAt (fun t => E.P s t x) (E.D s x) (Ici s) s := by
  have d := E.later s hs s hs le_rfl
  rw [E.diagonal s hs,one_mul] at d
  exact at_probe d x

/-- First derivative of the directly tested mean square. -/
theorem kick_slope (hs : s ∈ J) (x : A) :
    HasDerivWithinAt (fun t => kick (E.P s t) x) (kick (E.D s) x) (Ici s) s := by
  exact (((E.slope hs (star x*x)).sub ((E.slope hs (star x)).mul_const x)).sub
    ((E.slope hs x).const_mul (star x))).add
      (((E.slope hs 1).const_mul (star x)).mul_const x)

theorem vanishes (q : E.quiet) (hs : s ∈ J) (x : A) : kick (E.D s) x = 0 :=
  ((E.kick_slope hs x).derivWithin (uniqueDiffWithinAt_Ici _)).symm.trans
    ((q s hs x).derivWithin (uniqueDiffWithinAt_Ici _))

/-- This mixed difference is complex bilinear. -/
def error (D : MapA A) (x y : A) := D (x*y) - D x * y - x * D y

theorem square (p : E.shut) (q : E.quiet) (hs : s ∈ J) (x : A) :
    error (E.D s) (star x) x = 0 := by
  simpa only [kick,p s hs,mul_zero,zero_mul,add_zero,error] using E.vanishes q hs x

theorem plus (D : MapA A) (x y : A) :
    error D (star (x+y)) (x+y) = error D (star x) x + error D (star y) y +
      (error D (star x) y + error D (star y) x) := by
  simp only [error,star_add,add_mul,mul_add,map_add]
  abel

theorem mixed (p : E.shut) (q : E.quiet) (hs : s ∈ J) (x y : A) :
    error (E.D s) (star x) y + error (E.D s) (star y) x = 0 := by
  have d := plus (E.D s) x y
  rw [E.square p q hs,E.square p q hs,E.square p q hs,zero_add,zero_add] at d
  exact d.symm

theorem leibniz (p : E.shut) (q : E.quiet) (hs : s ∈ J) (x y : A) :
    E.D s (x*y) = E.D s x * y + x * E.D s y := by
  have h := E.mixed p q hs (star x) y
  rw [star_star] at h
  have v := E.mixed p q hs (star x) (Complex.I • y)
  have a : star Complex.I = -Complex.I := Complex.conj_I
  have y1 : ∀ x y, error (E.D s) x (Complex.I • y) =
      Complex.I • error (E.D s) x y := by
    intro x y
    simp only [error,mul_smul_comm,map_smul,smul_sub]
  have y2 : ∀ x y, error (E.D s) (-Complex.I • x) y =
      (-Complex.I) • error (E.D s) x y := by
    intro x y
    simp only [error,smul_mul_assoc,map_smul,smul_sub]
  rw [star_star,star_smul,a,y1,y2,neg_smul,← sub_eq_add_neg,← smul_sub] at v
  have e := sub_eq_zero.mp ((smul_eq_zero.mp v).resolve_left Complex.I_ne_zero)
  rw [← e,← two_smul ℝ] at h
  have k := (smul_eq_zero.mp h).resolve_left two_ne_zero
  unfold error at k
  exact sub_eq_iff_eq_add'.mp (sub_eq_zero.mp k)

/-- Differentiate the composition law. The derivative with respect
to the earlier time follows from the forward law. -/
theorem backward (hs : s ∈ J) (ht : t ∈ J) (h : s < t) (hu : u ∈ Icc s t) :
    HasDerivWithinAt (fun r => E.P r t) (-(E.D u * E.P u t)) (Icc s t) u := by
  have sub : Icc s t ⊆ J := E.interval.ordConnected.out hs ht
  have j := sub hu
  have x := (E.later s hs u j hu.1).mono (Icc_subset_Ici_self (b := t))
  have y := (E.earlier u j t ht hu.2).hasDerivWithinAt.mono (Icc_subset_Iic_self (a := s))
  have z := x.mul y
  have e : EqOn (fun r => E.P s r * E.P r t) (fun _ => E.P s t) (Icc s t) :=
    fun r hr => E.join s hs r (sub hr) t ht hr.1 hr.2
  have b := (hasDerivWithinAt_const u (Icc s t) (E.P s t)).congr e (e hu)
  have f := (z.derivWithin (uniqueDiffOn_Icc h _ hu)).symm.trans
    (b.derivWithin (uniqueDiffOn_Icc h _ hu))
  apply y.congr_deriv
  have r : E.P s u * (E.D u * E.P u t +
      derivWithin (fun r => E.P r t) (Iic t) u) = E.P s u * 0 := by
    simp only [mul_add,← mul_assoc,mul_zero]
    exact f
  exact eq_neg_of_add_eq_zero_left (add_comm _ _ |>.trans ((E.unit hs j hu.1).mul_left_cancel r))

/-- A calculus lemma on the closed physical segment, including both endpoints. -/
theorem segment {f : ℝ → A} (h : s < t)
    (d : ∀ u ∈ Icc s t, HasDerivWithinAt f 0 (Icc s t) u) : f t = f s := by
  have a : DifferentiableOn ℝ f (Icc s t) := fun u hu => (d u hu).differentiableWithinAt
  have b : ∀ u ∈ Icc s t, ‖derivWithin f (Icc s t) u‖ ≤ 0 := by
    intro u hu
    rw [(d u hu).derivWithin (uniqueDiffOn_Icc h _ hu),norm_zero]
  have e := Convex.norm_image_sub_le_of_norm_derivWithin_le a b (convex_Icc s t)
    (left_mem_Icc.mpr h.le) (right_mem_Icc.mpr h.le)
  rw [zero_mul] at e
  exact sub_eq_zero.mp (norm_le_zero_iff.mp e)

theorem unital (p : E.shut) (hs : s ∈ J) (ht : t ∈ J) (h : s ≤ t) :
    E.P s t 1 = 1 := by
  rcases h.eq_or_lt with rfl|h
  · rw [E.diagonal _ hs,ContinuousLinearMap.one_apply]
  have sub : Icc s t ⊆ J := E.interval.ordConnected.out hs ht
  have d (u) (hu : u ∈ Icc s t) :
      HasDerivWithinAt (fun r => E.P s r 1) 0 (Icc s t) u := by
    have w := at_probe ((E.later s hs u (sub hu) hu.1).mono (Icc_subset_Ici_self (b := t))) (1:A)
    simpa only [ContinuousLinearMap.mul_apply,p u (sub hu),map_zero] using w
  rw [segment h d,E.diagonal s hs,ContinuousLinearMap.one_apply]

def bridge (s t : ℝ) (x y : A) (r : ℝ) :=
  E.P s r (E.P r t x * E.P r t y)

theorem zero_change (p : E.shut) (q : E.quiet) (hs : s ∈ J) (ht : t ∈ J)
    (h : s < t) (hu : u ∈ Icc s t) (x y : A) :
    HasDerivWithinAt (E.bridge s t x y) 0 (Icc s t) u := by
  have j := E.interval.ordConnected.out hs ht hu
  have d := E.backward hs ht h hu
  have e := applied ((E.later s hs u j hu.1).mono (Icc_subset_Ici_self (b := t)))
    ((at_probe d x).mul (at_probe d y))
  refine e.congr_deriv ?_
  simp only [Pi.mul_apply,ContinuousLinearMap.mul_apply,ContinuousLinearMap.neg_apply,neg_mul,mul_neg,
    E.leibniz p q j,map_add,map_neg]
  abel

theorem product (p : E.shut) (q : E.quiet) (hs : s ∈ J) (ht : t ∈ J)
    (h : s ≤ t) (x y : A) : E.P s t (x*y) = E.P s t x * E.P s t y := by
  rcases h.eq_or_lt with rfl|h
  · simp [E.diagonal _ hs]
  have a := segment h (fun _ hu => E.zero_change p q hs ht h hu x y)
  simpa only [bridge,E.diagonal _ hs,E.diagonal _ ht,ContinuousLinearMap.one_apply] using a

/-- The channel now preserves the entire joint observable algebra. -/
def pull (p : E.shut) (q : E.quiet) (hs : s ∈ J) (ht : t ∈ J) (h : s ≤ t) :
    A →⋆ₐ[ℝ] A where
  toFun := E.P s t
  map_zero' := map_zero _
  map_one' := E.unital p hs ht h
  map_add' := map_add _
  map_mul' := E.product p q hs ht h
  commutes' := by
    intro r
    rw [Algebra.algebraMap_eq_smul_one,ContinuousLinearMap.map_smul_of_tower,
      E.unital p hs ht h]
  map_star' := E.star_step _ hs _ ht h

/-- The reference is a preparation at s. Global reversibility of the
joint tests follows from the local tests. -/
def equivalence (p : E.shut) (q : E.quiet) (hs : s ∈ J) (ht : t ∈ J)
    (h : s ≤ t) : A ≃⋆ₐ[ℝ] A :=
  StarAlgEquiv.ofBijective (E.pull p q hs ht h) (E.bijective hs ht h)

end Evolution

section Scores

variable (j : A →⋆ₐ[ℝ] A) (b : Function.Bijective j)

include b in
theorem exists_score (X : selfAdjoint A) :
    ∃ Y : selfAdjoint A, Test.lift j Y = X := by
  obtain ⟨y,e⟩ := b.2 (X : A)
  have k : IsSelfAdjoint y := b.1 (by
    rw [map_star,e]
    exact X.property)
  exact ⟨⟨y,k⟩,Subtype.ext e⟩

def carry (X : selfAdjoint A) : selfAdjoint A := Classical.choose (exists_score j b X)

theorem recovery (X : selfAdjoint A) : Test.lift j (carry j b X) = X :=
  Classical.choose_spec (exists_score j b X)

include b in
theorem scores : Test.law j := by
  apply (Test.iff_all _).2
  intro p x ε h
  refine ⟨carry j b x,?_⟩
  rw [recovery,sub_self]
  simpa [Test.noise] using h

def experiment (a c : State A) := observe (restrictState a j) (restrictState c j)

include b in
theorem index (a c : State A) : (experiment j a c).I = (observe a c).I :=
  ((experiment j a c).panel 0).symm.trans
    (((scores j b a c 0 0).symm).trans ((observe a c).panel 0))

def gains (a c ω : State A) (C : Joint.Channel A) (x l : ℝ) :=
  Joint.S (restrictState ω j) C (experiment j a c) x l +
    Joint.O (restrictState ω j) C (experiment j a c) x l

include b in
theorem value (a c ω : State A) (C : Joint.Channel A) (x l : ℝ) :
    gains j a c ω C x l = (observe a c).I :=
  (Joint.formulas _ _ _ _ _).2.2.trans (index j b a c)

end Scores

namespace Evolution

variable (E : Evolution A J) (p : E.shut) (q : E.quiet) {s t u : ℝ}

theorem information (hs : s ∈ J) (ht : t ∈ J) (hu : u ∈ J) (h : s ≤ t) (g : s ≤ u)
    (a c ω : State A) (C D : Joint.Channel A) (x l y m : ℝ) :
    determines (E.pull p q hs ht h) ∧
    gains (E.pull p q hs ht h) a c ω C x l =
      gains (E.pull p q hs hu g) a c ω D y m := by
  have bt : Function.Bijective (E.pull p q hs ht h) := E.bijective hs ht h
  have bu : Function.Bijective (E.pull p q hs hu g) := E.bijective hs hu g
  exact ⟨necessary _ (scores _ bt),(value _ bt _ _ _ _ _ _).trans
    (value _ bu _ _ _ _ _ _).symm⟩

end Evolution

section Geometry

open MeasureTheory Intrinsic Intrinsic.Operator
open Directional.Axes (Six)
open scoped ENNReal

variable {X Y Z V : Type*} [MeasurableSpace X] [MeasurableSpace Y] [MeasurableSpace Z]
    (j : A →⋆ₐ[ℝ] A) (b : Function.Bijective j) (a c ω : State A)
    (R : Geometry A X V)

/-- The stress setting is a local input and may change between observations. -/
def localRead (D : A) (k G i : ℝ) (B : Six (selfAdjoint A)) (T : selfAdjoint A) :=
  Joint.read (restrictState ω j) (experiment j a c)
    (carry j b (Coherent.net D k B)) T i / (8*π*G)

theorem local_value (D : A) (k G i : ℝ) (B : Six (selfAdjoint A)) (T : selfAdjoint A)
    (hi : 0 < i) (r : i = (observe a c).I) :
    localRead j b a c ω D k G i B T = localMass ω D G k B := by
  rw [localRead,Joint.read,Joint.transfer _ _ _ hi (r.trans (index j b a c).symm)]
  change ω.ev ((Test.lift j (carry j b (Coherent.net D k B)) : selfAdjoint A) : A) / _ = _
  rw [recovery,Coherent.expect]

def integrate (t G k i : ℝ) (d : Register Y) (v : Y → X) (T : Y → selfAdjoint A) :=
  d (fun y => ENNReal.ofReal (localRead j b a c ω (R.volume t (v y)) k G i
    (R.field t (v y)) (T y)))

theorem receive {t k G i : ℝ} (hi : 0 < i) (r : i = (observe a c).I)
    {μ : Measure X} {ν : Measure Y} {v : Y → X} {d : Register Y}
    (m : Measurable (Coherent.panel ω R t G k)) (w : Measurable v) (cover : covers ν v μ)
    (l : Cells ν d) (T : Y → selfAdjoint A) :
    integrate j b a c ω R t G k i d v T = R.total μ G k ω t := by
  have e : (fun y => ENNReal.ofReal (localRead j b a c ω (R.volume t (v y)) k G i
      (R.field t (v y)) (T y))) = Coherent.panel ω R t G k ∘ v := by
    funext y
    rw [local_value _ _ _ _ _ _ _ _ _ _ _ hi r]
    rfl
  rw [integrate,e]
  exact scan w cover l m

namespace Evolution

variable (E : Evolution A J) (p : E.shut) (q : E.quiet)
    [po : PartialOrder A] [so : StarOrderedRing A] (h : distinguish a c)
    {s r t u : ℝ} (hs : s ∈ J) (hr : r ∈ J) (ht : t ∈ J) (hu : u ∈ J)
    (ar : s ≤ r) (at' : s ≤ t) (au : s ≤ u)
    (μ : Measure X) {G k : ℝ} (hg : 0 < G) (hk : 0 ≤ k)
    (C : Joint.Channel A) (x l : ℝ)

def reading (i : ℝ) (d : Register Y) (v : Y → X) (T : Y → selfAdjoint A) :=
  integrate (E.pull p q hs ht at') (E.bijective hs ht at') a c ω R t G k i d v T

include po so h hg hk

/-- A stored value calibrates the geometric receiver on a moving slice. -/
theorem measured {ν : Measure Y} {v : Y → X} {d : Register Y}
    (m : Measurable (Coherent.panel ω R t G k)) (w : Measurable v) (cover : covers ν v μ)
    (cell : Cells ν d) (T : Y → selfAdjoint A) :
    let i := gains (E.pull p q hs hr ar) a c ω C x l
    determines (E.pull p q hs ht at') ∧ 0 < i ∧
    (∀ z, 0 ≤ localMass ω (R.volume t z) G k (R.field t z)) ∧
    E.reading a c ω R p q hs ht at' (G := G) (k := k) i d v T = R.total μ G k ω t := by
  have e := value (E.pull p q hs hr ar) (E.bijective hs hr ar) a c ω C x l
  have z := Tomography.signal _ _ cstar h
  refine ⟨(E.information p q hs ht ht at' at' a c ω C C x l x l).1, e.symm ▸ z,
    fun _ => mass_nn ω _ hg hk _,?_⟩
  exact receive _ _ _ _ _ _ (e.symm ▸ z) e m w cover cell T

theorem stationary (f : R.fixed J)
    {ν : Measure Y} {v : Y → X} {d : Register Y}
    (m : Measurable (Coherent.panel ω R t G k)) (w : Measurable v) (cov : covers ν v μ)
    (cell : Cells ν d) (T : Y → selfAdjoint A)
    {β : Measure Z} {v' : Z → X} {d' : Register Z}
    (m' : Measurable (Coherent.panel ω R u G k)) (w' : Measurable v') (cov' : covers β v' μ)
    (cell' : Cells β d') (T' : Z → selfAdjoint A) :
    let i := gains (E.pull p q hs hr ar) a c ω C x l
    E.reading a c ω R p q hs ht at' (G := G) (k := k) i d v T =
    E.reading a c ω R p q hs hu au (G := G) (k := k) i d' v' T' := by
  have v₁ := E.measured a c ω R p q h hs hr ht ar at' μ hg hk C x l m w cov cell T
  have v₂ := E.measured a c ω R p q h hs hr hu ar au μ hg hk C x l m' w' cov' cell' T'
  exact v₁.2.2.2.trans ((R.static μ G k ω E.region f ht hu).trans v₂.2.2.2.symm)

end Evolution

end Geometry

/-- Quadratic change in each short probe experiment. The constant
can depend on the event and the probe. There is no time homogeneity. -/
def finiteSpeed (E : Evolution A J) := ∀ s ∈ J, ∀ x : A, ∃ C : ℝ,
  ∀ᶠ t in 𝓝[≥] s, ‖kick (E.P s t) x‖ ≤ C * (t-s)^2

theorem resting (x : A) : kick 1 x = 0 := by simp [kick]

theorem no_linear_noise (E : Evolution A J) (b : finiteSpeed E) : E.quiet := by
  intro s hs x
  obtain ⟨C,bc⟩ := b s hs x
  have w : Tendsto (fun t => C*(t-s)) (𝓝[Ici s \ {s}] s) (𝓝 0) := by
    simpa using (((continuous_const.mul (continuous_id.sub continuous_const)) :
      Continuous (fun t => C*(t-s))).continuousAt.tendsto.mono_left
        (nhdsWithin_le_nhds (a := s) (s := Ici s \ {s})))
  rw [hasDerivWithinAt_iff_tendsto_slope]
  apply squeeze_zero_norm' _ w
  filter_upwards [self_mem_nhdsWithin,bc.filter_mono
    (nhdsWithin_mono s (diff_subset (s := Ici s) (t := {s})))] with t ht h
  have v : 0 < t-s :=
    sub_pos.mpr (lt_of_le_of_ne ht.1 (Ne.symm (show t ≠ s from ht.2)))
  rw [slope_def_module,E.diagonal _ hs,resting,sub_zero,norm_smul,Real.norm_eq_abs,
    abs_of_pos (inv_pos.mpr v),inv_mul_le_iff₀ v]
  exact h.trans_eq (by ring)

section Instrument

variable {ι : Type*} [Fintype ι]

def diffProbe (x w : A) := x*w-w*x

def implements (W : ι → A) (Q : MapA A) :=
  ∀ x, Q x = ∑ j, star (W j) * x * W j

theorem single (x w : A) :
    star (diffProbe x w) * diffProbe x w =
      star w * (star x * x) * w - star w * star x * w * x -
        star x * (star w * x * w) + star x * (star w * 1 * w) * x := by
  simp only [diffProbe,star_sub,star_mul,sub_mul,mul_sub,mul_one,mul_assoc]
  abel

theorem recorded {W : ι → A} {Q : MapA A} (d : implements W Q) (x : A) :
    kick Q x = ∑ j, star (diffProbe x (W j)) * diffProbe x (W j) := by
  simp only [kick,d _,single,Finset.sum_sub_distrib,Finset.sum_add_distrib,
    Finset.sum_mul,Finset.mul_sum]

theorem bounded {W : ι → A} {Q : MapA A} (d : implements W Q) (x : A) :
    ‖kick Q x‖ ≤ ∑ j, ‖diffProbe x (W j)‖^2 := by
  rw [recorded d]
  refine (norm_sum_le _ _).trans_eq ?_
  simp only [CStarRing.norm_star_mul_self,pow_two]

/-- Each fine step may use its own number of Kraus operators. -/
def response (E : Evolution A J) := ∀ s ∈ J, ∀ x : A, ∃ C : ℝ,
  ∀ᶠ t in 𝓝[≥] s, ∃ n : ℕ, ∃ W : Fin n → A, implements W (E.P s t) ∧
    ∑ j, ‖diffProbe x (W j)‖^2 ≤ C * (t-s)^2

theorem speed (E : Evolution A J) (b : response E) : finiteSpeed E := by
  intro s hs x
  obtain ⟨C,h⟩ := b s hs x
  refine ⟨C,?_⟩
  filter_upwards [h] with t e
  obtain ⟨n,W,d,f⟩ := e
  exact (bounded d x).trans f

end Instrument

/-- Conservative here refers only to probability, as measured on the unit. -/
def probability (E : Evolution A J) :=
  ∀ s ∈ J, ∀ t ∈ J, s ≤ t → E.P s t 1 = 1

theorem probability_iff (E : Evolution A J) : probability E ↔ E.shut := by
  constructor
  · intro h s hs
    have p : (fun t => E.P s t 1) =ᶠ[𝓝[≥] s] fun _ => (1:A) := by
      filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (E.region.mem_nhds hs)]
        with t ht hj
      exact h s hs t hj ht
    have a := (hasDerivWithinAt_const s (Ici s) (1:A)).congr_of_eventuallyEq
      p (h s hs s hs le_rfl)
    exact ((E.slope hs 1).derivWithin (uniqueDiffWithinAt_Ici s)).symm.trans
      (a.derivWithin (uniqueDiffWithinAt_Ici s))
  · exact fun h _ hs _ ht e => E.unital h hs ht e

def products (E : Evolution A J) :=
  ∀ s ∈ J, ∀ t ∈ J, s ≤ t → ∀ x y : A, E.P s t (x*y) = E.P s t x * E.P s t y

theorem square_change (E : Evolution A J) (p : E.shut) (q : products E)
    {s t : ℝ} (hs : s ∈ J) (ht : t ∈ J) (h : s ≤ t) (x : A) :
    kick (E.P s t) x = star (E.P s t x - x) * (E.P s t x - x) := by
  rw [kick,q _ hs _ ht h, E.unital p hs ht h, E.star_step _ hs _ ht h]
  simp only [star_sub,sub_mul,mul_sub,mul_one]
  abel

theorem quadratic (E : Evolution A J) (p : E.shut) (q : products E) : finiteSpeed E := by
  intro s hs x
  obtain ⟨C,h⟩ := Asymptotics.isBigO_iff.mp (E.slope hs x).hasFDerivWithinAt.isBigO_sub
  refine ⟨C^2,?_⟩
  filter_upwards [h,self_mem_nhdsWithin,mem_nhdsWithin_of_mem_nhds (E.region.mem_nhds hs)]
    with t a e ht
  rw [E.diagonal _ hs,ContinuousLinearMap.one_apply] at a
  rw [square_change E p q hs ht e,CStarRing.norm_star_mul_self,← sq]
  calc
    _ ≤ (C * ‖t-s‖)^2 := pow_le_pow_left₀ (norm_nonneg _) a _
    _ = _ := by rw [mul_pow,Real.norm_eq_abs,sq_abs]

/-- The local noise test is sharp for multiplicative transport. -/
theorem criterion (E : Evolution A J) (p : E.shut) :
    (finiteSpeed E ↔ E.quiet) ∧ (E.quiet ↔ products E) := by
  have d : E.quiet → products E := fun q _ hs _ ht h => E.product p q hs ht h
  exact ⟨⟨no_linear_noise E,fun q => quadratic E p (d q)⟩,
    d,fun r => no_linear_noise E (quadratic E p r)⟩

section RegularInstrument

/-- An independent microscopic regularity test. There is no common
amplitude, no postulated normalization at positive times and no
assumed scalar form of the operators at the initial instant. -/
def regular (E : Evolution A J) := ∀ s ∈ J, ∃ n : ℕ, ∃ W : ℝ → Fin n → A,
  (∀ᶠ t in 𝓝[≥] s, implements (W t) (E.P s t)) ∧
  ∀ j, DifferentiableWithinAt ℝ (fun t => W t j) (Ici s) s

theorem no_first_square {f : ℝ → A} {s : ℝ} (d : DifferentiableWithinAt ℝ f (Ici s) s)
    (z : f s = 0) : HasDerivWithinAt (fun t => star (f t) * f t) 0 (Ici s) s := by
  have h := d.hasDerivWithinAt
  have k := (starL' ℝ).hasFDerivAt.comp_hasDerivWithinAt s h
  exact (k.mul h).congr_deriv (by simp [Function.comp,z])

variable [po : PartialOrder A] [so : StarOrderedRing A]

include po so

theorem initial_center {n : ℕ} {W : Fin n → A} (d : implements W 1) (x : A) (j : Fin n) :
    diffProbe x (W j) = 0 := by
  have total := (recorded d x).symm.trans (resting x)
  have e := (Finset.sum_eq_zero_iff_of_nonneg
    (fun i _ => star_mul_self_nonneg (diffProbe x (W i)))).mp total j (Finset.mem_univ j)
  have t := congrArg norm e
  rw [CStarRing.norm_star_mul_self,norm_zero] at t
  exact norm_eq_zero.mp (mul_self_eq_zero.mp t)

theorem no_linear_term (E : Evolution A J) (r : regular E) : E.quiet := by
  intro s hs x
  obtain ⟨n,W,m,d⟩ := r s hs
  have z := m.self_of_nhdsWithin (mem_Ici.mpr le_rfl)
  have a : implements (W s) (1 : MapA A) := by rw [← E.diagonal _ hs]; exact z
  let F := fun (j : Fin n) (t : ℝ) => diffProbe x (W t j)
  have b (j) : DifferentiableWithinAt ℝ (F j) (Ici s) s :=
    (d j).const_mul x |>.sub ((d j).mul_const x)
  have each : ∀ j ∈ (Finset.univ : Finset (Fin n)),
      HasDerivWithinAt (fun t => star (F j t) * F j t) 0 (Ici s) s :=
    fun j _ => no_first_square (b j) (initial_center a x j)
  have all := HasDerivWithinAt.fun_sum each
  rw [Finset.sum_const_zero] at all
  refine all.congr_of_eventuallyEq ?_ (recorded z x)
  filter_upwards [m] with t h
  exact recorded h x

/-- Arbitrary input states, including states correlated with the apparatus.
The only closed-port assumption is normalization of the unit effect. -/
theorem complete_test (E : Evolution A J) (f : probability E) (r : regular E)
    {s t u : ℝ} (hs : s ∈ J) (ht : t ∈ J) (hu : u ∈ J) (h : s ≤ t) (g : s ≤ u)
    (a c ω : State A) (C D : Joint.Channel A) (x l y m : ℝ) :
    let j := E.pull ((probability_iff E).mp f) (no_linear_term E r) hs ht h
    let k := E.pull ((probability_iff E).mp f) (no_linear_term E r) hs hu g
    determines j ∧ gains j a c ω C x l = gains k a c ω D y m :=
  E.information _ _ hs ht hu h g a c ω C D x l y m

end RegularInstrument

/-! ## A probability-preserving dissipative control -/

namespace Dephasing

/-- Mix the identity and conjugation by a self-adjoint involution. -/
def reflect (Z : A) : MapA A := ContinuousLinearMap.mulLeftRight ℂ A Z Z

def twist (Z : A) (d : ℝ) : MapA A :=
  ((1+d)/2) • (1 : MapA A) + ((1-d)/2) • reflect Z

def weight (s t : ℝ) := Real.exp (s-t)
def drift (Z : A) : MapA A := (1/2:ℝ) • (reflect Z - 1)

variable {Z : A}

theorem involution (i : Z*Z = 1) : reflect Z * reflect Z = 1 := by
  ext x
  change Z * (Z*x*Z) * Z = x
  simp only [mul_assoc]
  rw [i,mul_one,← mul_assoc,i,one_mul]

theorem double (i : Z*Z = 1) (x : A) : reflect Z (reflect Z x) = x := by
  change (reflect Z * reflect Z) x = x
  rw [involution i,ContinuousLinearMap.one_apply]

theorem composition (i : Z*Z = 1) (a b : ℝ) :
    twist Z a * twist Z b = twist Z (a*b) := by
  ext x
  simp only [twist,ContinuousLinearMap.mul_apply,ContinuousLinearMap.add_apply,
    ContinuousLinearMap.smul_apply,ContinuousLinearMap.one_apply,
    map_add,ContinuousLinearMap.map_smul_of_tower,double i]
  module

theorem present (Z : A) : twist Z 1 = 1 := by
  ext x
  simp only [twist,ContinuousLinearMap.add_apply,ContinuousLinearMap.smul_apply]
  module

theorem unital (i : Z*Z = 1) (d : ℝ) : twist Z d 1 = 1 := by
  simp only [twist,ContinuousLinearMap.add_apply,ContinuousLinearMap.smul_apply,
    ContinuousLinearMap.one_apply,reflect,ContinuousLinearMap.mulLeftRight_apply,
    mul_one,i,← add_smul]
  rw [show (1+d)/2+(1-d)/2 = 1 by ring,one_smul]

theorem adjoint (a : star Z = Z) (d : ℝ) (x : A) :
    twist Z d (star x) = star (twist Z d x) := by
  simp only [twist,ContinuousLinearMap.add_apply,ContinuousLinearMap.smul_apply,
    ContinuousLinearMap.one_apply,reflect,ContinuousLinearMap.mulLeftRight_apply,
    star_add,star_smul,star_mul,a,star_trivial,mul_assoc]

theorem coeffD (s t : ℝ) : HasDerivAt (weight s) (-(weight s t)) t := by
  simpa [weight,Function.comp_def] using
    (Real.hasDerivAt_exp _).comp t ((hasDerivAt_id' t).const_sub s)

theorem derivative (i : Z*Z = 1) (s t : ℝ) :
    HasDerivAt (fun r => twist Z (weight s r)) (twist Z (weight s t) * drift Z) t := by
  have v := coeffD s t
  have a := (((v.const_add 1).div_const 2).smul_const (1:MapA A)).add
    (((v.const_sub 1).div_const 2).smul_const (reflect Z))
  refine a.congr_deriv ?_
  ext x
  simp only [twist,drift,ContinuousLinearMap.mul_apply,ContinuousLinearMap.sub_apply,
    ContinuousLinearMap.add_apply,ContinuousLinearMap.smul_apply,ContinuousLinearMap.one_apply,
    map_sub,ContinuousLinearMap.map_smul_of_tower,double i]
  module

def process (a : star Z = Z) (i : Z*Z = 1) : Evolution A univ where
  P := fun s t => twist Z (weight s t)
  D := fun _ => drift Z
  region := isOpen_univ
  interval := isPreconnected_univ
  diagonal := by intro t _; simpa [weight] using present Z
  star_step := fun _ _ _ _ _ x => adjoint a _ x
  join := by
    intro s _ t _ u _ _ _
    rw [composition i,weight,weight,weight,← Real.exp_add]
    ring_nf
  later := fun s _ t _ _ => (derivative i s t).hasDerivWithinAt
  earlier := by
    intro s _ t _ _
    unfold twist weight
    exact (by fun_prop : Differentiable ℝ (fun r : ℝ =>
      ((1+Real.exp (r-t))/2) • (1:MapA A) +
        ((1-Real.exp (r-t))/2) • reflect Z)).differentiableAt.differentiableWithinAt

theorem normalized (a : star Z = Z) (i : Z*Z = 1) :
    probability (process a i) :=
  fun _ _ _ _ _ => unital i _

end Dephasing

namespace Dephasing

variable {Z : A}

def two (Z : A) (d : ℝ) (j : Bool) : A :=
  if j then Real.sqrt ((1-d)/2) • Z else Real.sqrt ((1+d)/2) • (1:A)

/-- Two explicit branches show complete positivity of the model.
The rare branch starts at order square root of elapsed time. -/
theorem kraus (a : star Z = Z) {s t : ℝ} (h : s ≤ t) :
    implements (two Z (weight s t)) (twist Z (weight s t)) := by
  intro x
  have hp : 0 ≤ (1+weight s t)/2 :=
    div_nonneg (add_nonneg zero_le_one (Real.exp_pos _).le) (by norm_num)
  have hm : 0 ≤ (1-weight s t)/2 :=
    div_nonneg (sub_nonneg.mpr (Real.exp_le_one_iff.mpr (sub_nonpos.mpr h))) (by norm_num)
  rw [Fintype.sum_bool,add_comm]
  simp only [two,if_true,if_false,Bool.false_eq_true,star_smul,star_trivial,a,
    star_one,smul_mul_assoc,mul_smul_comm,one_mul,mul_one,smul_smul,
    Real.mul_self_sqrt hp,Real.mul_self_sqrt hm,twist,reflect,
    ContinuousLinearMap.add_apply,ContinuousLinearMap.smul_apply,
    ContinuousLinearMap.one_apply,ContinuousLinearMap.mulLeftRight_apply]

theorem process_noise (a : star Z = Z) {s t : ℝ} (h : s ≤ t) (x : A) :
    kick (twist Z (weight s t)) x =
      ((1-weight s t)/2) • (star (diffProbe x Z) * diffProbe x Z) := by
  have hm : 0 ≤ (1-weight s t)/2 :=
    div_nonneg (sub_nonneg.mpr (Real.exp_le_one_iff.mpr (sub_nonpos.mpr h))) (by norm_num)
  rw [recorded (kraus a h),Fintype.sum_bool]
  simp only [two,if_true,if_false,Bool.false_eq_true,diffProbe,mul_smul_comm,smul_mul_assoc,
    mul_one,one_mul,← smul_sub,sub_self,mul_zero,add_zero,star_smul,star_trivial,
    smul_smul,Real.mul_self_sqrt hm]

theorem rate (a : star Z = Z) (s : ℝ) (x : A) :
    HasDerivWithinAt (fun t => kick (twist Z (weight s t)) x)
      ((1/2:ℝ) • (star (diffProbe x Z) * diffProbe x Z)) (Ici s) s := by
  have d := (((coeffD s s).const_sub 1).div_const 2).smul_const
    (star (diffProbe x Z) * diffProbe x Z)
  rw [show weight s s = 1 by simp [weight], neg_neg] at d
  exact d.hasDerivWithinAt.congr_of_eventuallyEq
    (eventually_of_mem self_mem_nhdsWithin fun t h => process_noise a h x)
    (process_noise a le_rfl x)

theorem failure (a : star Z = Z) (i : Z*Z = 1) {x : A}
    (v : diffProbe x Z ≠ 0) : ¬ (process a i).quiet := by
  intro q
  have e := ((rate a 0 x).derivWithin (uniqueDiffWithinAt_Ici _)).symm.trans
    ((q 0 (mem_univ _) x).derivWithin (uniqueDiffWithinAt_Ici _))
  have b := congrArg norm ((smul_eq_zero.mp e).resolve_left (by norm_num))
  rw [CStarRing.norm_star_mul_self,norm_zero] at b
  exact v (norm_eq_zero.mp (mul_self_eq_zero.mp b))

end Dephasing

/-! ## A dephased source in the round geometry -/

namespace Fringe

open Pauli Dephasing Matrix
open scoped Matrix.Norms.L2Operator MatrixOrder

local instance : CStarAlgebra Q where
  toCompleteSpace := FiniteDimensional.complete ℂ Q

def Z := op 0 (0,0,1)
def X := op 0 (1,0,0)

theorem sign_adj : star Z = Z := hermitian _ _

theorem sign_mul : Z*Z = 1 := by
  apply Matrix.ext
  intro i j
  fin_cases i <;> fin_cases j <;> norm_num [Z,op,Matrix.mul_apply,Fin.sum_univ_two,
    Matrix.one_apply]

theorem crossing : diffProbe X Z ≠ 0 := by
  intro e
  have h := congrArg (fun M : Q => M 0 1) e
  norm_num [diffProbe,X,Z,op,Matrix.mul_apply,Fin.sum_univ_two] at h

def device := process sign_adj sign_mul

theorem deficient : probability device ∧ ¬ device.quiet ∧ ¬ regular device ∧
    ¬ finiteSpeed device := by
  have h : ¬ device.quiet := failure sign_adj sign_mul crossing
  exact ⟨normalized sign_adj sign_mul,h,mt (no_linear_term device) h,mt (no_linear_noise device) h⟩

/-- The two transverse coordinates attenuate. The longitudinal one is fixed. -/
def attenuate (d : ℝ) (r : Tri) : Tri := (d*r.1,d*r.2.1,r.2.2)

theorem action (d a : ℝ) (r : Tri) :
    twist Z d (op a r) = op a (attenuate d r) := by
  apply Matrix.ext
  intro i j
  simp only [twist,reflect,ContinuousLinearMap.add_apply,ContinuousLinearMap.smul_apply,
    ContinuousLinearMap.one_apply,ContinuousLinearMap.mulLeftRight_apply]
  fin_cases i <;> fin_cases j <;>
    simp [Z,attenuate,op,Complex.real_smul] <;> ring

theorem admissible {s t : ℝ} (h : s ≤ t) {r : Tri} (p : ball r) :
    ball (attenuate (weight s t) r) := by
  have e : weight s t ≤ 1 := Real.exp_le_one_iff.mpr (sub_nonpos.mpr h)
  have i := pow_le_pow_left₀ (Real.exp_pos (s-t)).le e 2
  rw [one_pow] at i
  change weight s t ^ 2 ≤ 1 at i
  unfold ball at *
  rw [sq_components,attenuate] at *
  simp only [mul_pow]
  nlinarith [mul_le_mul_of_nonneg_right i (sq_nonneg r.1),
    mul_le_mul_of_nonneg_right i (sq_nonneg r.2.1)]

theorem symmetry (d : ℝ) (r : Tri) :
    attenuate d (mirror r) = mirror (attenuate d r) := by
  simp [attenuate,mirror]

theorem strength {s t : ℝ} (h : s ≤ t) {r : Tri} (p : ball r) :
    (Reaction.contrast (attenuate (weight s t) r) (admissible h p)).I =
      (weight s t)^2 * (Reaction.contrast r p).I := by
  rw [mixed,mixed]
  simp only [attenuate]
  ring

theorem strict_loss {s t : ℝ} (h : s < t) {r : Tri} (p : ball r)
    (v : 0 < (Reaction.contrast r p).I) (c d : Sample) (x l b y m w : ℝ) :
    0 < Reaction.total (Reaction.contrast (attenuate (weight s t) r)
      (admissible h.le p)) d y m w ∧
    Reaction.total (Reaction.contrast (attenuate (weight s t) r)
      (admissible h.le p)) d y m w < Reaction.total (Reaction.contrast r p) c x l b := by
  rw [Reaction.sum,Reaction.sum,strength h.le p]
  have z : 0 < weight s t := Real.exp_pos _
  have u : weight s t < 1 := Real.exp_lt_one_iff.mpr (sub_neg.mpr h)
  exact ⟨by positivity,mul_lt_of_lt_one_left v (by nlinarith)⟩

/-- The channel is self-adjoint for the trace pairing on all matrix observables. -/
theorem duality (u v : Q) (d : ℝ) : trace (u * twist Z d v) = trace (twist Z d u * v) := by
  have h : trace (u * (Z*v*Z)) = trace ((Z*u*Z) * v) := by
    rw [← mul_assoc,Matrix.trace_mul_cycle]
    simp only [mul_assoc]
  simp only [twist,ContinuousLinearMap.add_apply,ContinuousLinearMap.smul_apply,
    ContinuousLinearMap.one_apply,reflect,ContinuousLinearMap.mulLeftRight_apply,mul_add,add_mul,
    mul_smul_comm,smul_mul_assoc,Matrix.trace_add,Matrix.trace_smul,h]

theorem output {s t : ℝ} (h : s ≤ t) {r : Tri} (p : ball r) (M : Q) :
    (prepare r p).ev (device.P s t M) =
      (prepare (attenuate (weight s t) r) (admissible h p)).ev M := by
  change (trace (stateMatrix r * twist Z (weight s t) M)).re =
    (trace (stateMatrix _ * M)).re
  rw [duality,stateMatrix,ContinuousLinearMap.map_smul_of_tower,action]
  rfl

theorem injective {s t : ℝ} (a b : State Q) (h : s ≤ t)
    (e : ∀ M : Q, a.ev (device.P s t M) = b.ev (device.P s t M)) :
    ∀ N : Q, a.ev N = b.ev N := by
  intro N
  obtain ⟨M,rfl⟩ := (device.bijective (mem_univ _) (mem_univ _) h).2 N
  exact e _

theorem blind_axis (a b d : ℝ) (r : Tri) :
    (axis a b).mean (attenuate d r) = (axis a b).mean r ∧
    (axis a b).dispersion (attenuate d r) = (axis a b).dispersion r := by
  simp [axis,Meter.mean,Meter.dispersion,inner3,attenuate]


section Sphere

open Reaction.Spectrum

variable {j : Bool} (P : Radius j J) {s t : ℝ}

/-- A dissipative trajectory on the same coupled geometry, in physical time. -/
def damped (s t : ℝ) := attenuate (weight s t) (P.live t)
def drag (v : Tri) : Tri := (-v.1,-v.2.1,0)

theorem motion (ht : t ∈ J) (s : ℝ) :
    HasDerivAt (damped P s)
      (turn (generator (curve j) (P.a t)).v (damped P s t) + drag (damped P s t)) t := by
  have d := P.spinD ht
  have f := coeffD s t
  refine ((f.mul d.fst).prodMk ((f.mul d.snd.fst).prodMk d.snd.snd)).congr_deriv ?_
  ext <;> simp [drag,damped,attenuate,turn,wedge,generator,Closed.K,axis] <;> ring

theorem field (ht : t ∈ J) (s : ℝ) :
    let ρ := (P.probe t).mean (damped P s t)
    let w := (P.force t).mean (damped P s t)
    Closed.atJet (P.a t) (Spectrum.speed j (P.a t)) (P.acceleration t) =
      Directional.Berger.diagonal ρ w w := by
  dsimp only [damped,Radius.probe,Radius.force,density,stress]
  rw [(blind_axis ..).1,(blind_axis ..).1]
  exact P.field ht

theorem source (ht : t ∈ J) (s : ℝ) :
    let ρ := (P.probe t).mean (damped P s t)
    let w := (P.force t).mean (damped P s t)
    0 < ρ ∧ -ρ/3 ≤ w ∧ w < 0 ∧ 0 < (P.probe t).dispersion (damped P s t) := by
  dsimp only [damped,Radius.probe,Radius.force,density,stress]
  rw [(blind_axis ..).1,(blind_axis ..).1,(blind_axis ..).2]
  have q := P.active ht
  exact ⟨q.1,q.2.1,q.2.2.1,q.2.2.2.1⟩

theorem energy (ht : t ∈ J) (s : ℝ) {G k : ℝ} (g : 8*π*G = 1) (hk : 0 ≤ k) :
    P.path.totalValue G k t =
      (generator (curve j) (P.a t)).mean (damped P s t) := by
  rw [P.calibrated ht g hk,(values ..).2.2]
  change _ = Closed.V * curve j (P.a t) * (3 + 3/4)
  ring

def trial (ht : t ∈ J) (h : s ≤ t) : Sample :=
  { P.path.sample t ht with r := damped P s t, legal := admissible h (P.pure t).le }

theorem same_cost (ht : t ∈ J) (h : s ≤ t) (x l b : ℝ) :
    (trial P ht h).price x l b = (P.path.sample t ht).price x l b := by
  simp [trial,Sample.price,Sample.trace,Sample.shearCost,Sample.B,Path.sample,Radius.path,
    density,axis,Meter.raw,inner3,damped,attenuate]

def signal (ht : t ∈ J) (h : s ≤ t) (x l b : ℝ) :=
  Reaction.total (Reaction.contrast (damped P s t) (admissible h (P.pure t).le))
    (trial P ht h) x l b

theorem rate (ht : t ∈ J) (h : s ≤ t) (x l b : ℝ) :
    signal P ht h x l b = weight s t ^ 2 * (7/32) := by
  rw [signal,Reaction.sum]
  refine (strength h (r := P.live t) (P.pure t).le).trans ?_
  rw [← P.measured ht x l b,Path.measured,Reaction.sum]
  rfl

end Sphere
end Fringe

namespace Fringe
open Dephasing Reaction.Spectrum
variable {j : Bool} (P : Radius j J) {s t : ℝ}

/-- The contemporaneous purity measurement compensates the loss exactly. -/
theorem purity (ht : t ∈ J) (h : s ≤ t) (x l b : ℝ) :
    norm2 (damped P s t) - 2*signal P ht h x l b = (3/4:ℝ)^2 := by
  rw [signal,Reaction.sum,mixed,sq_components]
  change _ + (3/4:ℝ)^2 - _ = _
  ring

theorem altered (ht : t ∈ J) (h : s < t) (x l b : ℝ) :
    0 < signal P ht h.le x l b ∧ signal P ht h.le x l b < 7/32 ∧
      norm2 (damped P s t) < 1 := by
  have a := purity P ht h.le x l b
  have d : 0 < weight s t := Real.exp_pos _
  have e : weight s t < 1 := Real.exp_lt_one_iff.mpr (sub_neg.mpr h)
  have f : weight s t ^ 2 < 1 := by nlinarith
  rw [rate] at a ⊢
  exact ⟨by positivity,by linarith,by linarith⟩

theorem calibrated_again (ht : t ∈ J) (h : s ≤ t) (x l b : ℝ)
    {G k : ℝ} (g : 8*π*G = 1) (hk : 0 ≤ k) :
    Closed.V * curve j (P.a t) * (3 + √(norm2 (damped P s t) - 2*signal P ht h x l b)) =
      P.path.totalValue G k t := by
  rw [purity,Real.sqrt_sq (by norm_num : (0:ℝ) ≤ 3/4),P.calibrated ht g hk]
  ring

/-- Substitution of the original purity at a later event overestimates the total. -/
theorem mismatch (ht : t ∈ J) (h : s < t) (x l b : ℝ)
    {G k : ℝ} (g : 8*π*G = 1) (hk : 0 ≤ k) :
    P.path.totalValue G k t <
      Closed.V * curve j (P.a t) * (3 + √(1 - 2*signal P ht h.le x l b)) := by
  rw [← calibrated_again P ht h.le x l b g hk,purity]
  have z := (altered P ht h x l b).2.1
  have a : 0 < curve j (P.a t) := (level j (P.size t ht)).1
  have b' : 0 < Closed.V := by unfold Closed.V; positivity
  apply mul_lt_mul_of_pos_left _ (mul_pos b' a)
  apply add_lt_add_left
  apply Real.sqrt_lt_sqrt (sq_nonneg _)
  linarith

/-- One trajectory with full spatial source, positive variance, falling gains
and unchanged geometric calibration exists in each smooth sector. -/
theorem witness (j : Bool) (x l b : ℝ) {G k : ℝ} (g : 8*π*G = 1) (hk : 0 ≤ k) :
    ∃ J : Set ℝ, ∃ P : Radius j J, ∃ t : ℝ, ∃ ht : t ∈ J, ∃ h : 0 < t,
      let r := damped P 0 t
      let w := (P.force t).mean r
      Closed.atJet (P.a t) (Spectrum.speed j (P.a t)) (P.acceleration t) =
        Directional.Berger.diagonal ((P.probe t).mean r) w w ∧
      0 < (P.probe t).dispersion r ∧
      (trial P ht h.le).price x l b = (P.path.sample t ht).price x l b ∧
      0 < signal P ht h.le x l b ∧ signal P ht h.le x l b < P.path.measured t ht x l b ∧
      P.path.totalValue G k t = (generator (curve j) (P.a t)).mean r ∧
      P.path.totalValue G k t <
        Closed.V * curve j (P.a t) * (3 + √(1 - 2*signal P ht h.le x l b)) := by
  obtain ⟨a,ha,⟨Q⟩⟩ := Radius.exist j
  have ht : a/2 ∈ Ioo (-a) a := ⟨by linarith,by linarith⟩
  have h := half_pos ha
  have v := altered Q ht h x l b
  exact ⟨_,Q,_,ht,h,field Q ht 0,(source Q ht 0).2.2.2,same_cost Q ht h.le x l b,
    v.1,v.2.1.trans_eq (Q.measured ht x l b).symm,energy Q ht 0 g hk,
    mismatch Q ht h x l b g hk⟩
end Fringe

/-! ## Finite intervals without derivatives -/

namespace Exposure

variable {Q : MapA A}
    {ι : Type*} [Fintype ι] {W : ι → A}

def spread (Q : MapA A) (x : A) := Q (star x * x) - star (Q x) * Q x

theorem adjoint (d : implements W Q) (x : A) : Q (star x) = star (Q x) := by
  simp only [d _,star_sum,star_mul,star_star,mul_assoc]

theorem residual (d : implements W Q) (x y : A) :
    ∑ i, star (x*W i - W i*y) * (x*W i - W i*y) =
      Q (star x*x) - Q (star x) * y - star y * Q x + star y * Q 1 * y := by
  simp only [d _,Finset.sum_mul,Finset.mul_sum,← Finset.sum_sub_distrib,
    ← Finset.sum_add_distrib,star_sub,star_mul,sub_mul,mul_sub,mul_assoc,one_mul]
  apply Finset.sum_congr rfl
  intro i _
  abel

variable [po : PartialOrder A] [so : StarOrderedRing A]
include po so

theorem schwarz (d : implements W Q) (h : Q 1 ≤ 1) (x : A) :
    0 ≤ spread Q x := by
  have e := residual d x (Q x)
  rw [adjoint d] at e
  have a := conjugate_nonneg (sub_nonneg.mpr h) (Q x)
  have z : 0 ≤ ∑ i, star (x*W i - W i*Q x) * (x*W i - W i*Q x) :=
    Finset.sum_nonneg (fun _ _ => star_mul_self_nonneg _)
  have b := add_nonneg z a
  rw [e,mul_sub,mul_one,sub_mul] at b
  apply b.trans_eq
  unfold spread
  abel

end Exposure

namespace Exposure

/-- Concatenate any sufficiently short pieces of a real time segment.
This argument does not invoke a generator or a limit of inverse maps. -/
theorem extend {s t δ : ℝ} (h : s ≤ t) (b : 0 < δ) (p : ℝ → ℝ → Prop)
    (base : ∀ u v, s ≤ u → u ≤ v → v ≤ t → v-u ≤ δ → p u v)
    (glue : ∀ u w v, s ≤ u → u ≤ w → w ≤ v → v ≤ t → p u w → p w v → p u v) : p s t := by
  have chain (n : ℕ) : ∀ u v, s ≤ u → u ≤ v → v ≤ t → v-u ≤ (2:ℝ)^n * δ → p u v := by
    induction n with
    | zero => simpa using base
    | succ n ih =>
      intro u v a e i f
      rw [pow_succ] at f
      exact glue u ((u+v)/2) v a (by linarith) (by linarith) i
        (ih u _ a (by linarith) (by linarith) (by linarith))
        (ih _ v (by linarith) (by linarith) i (by linarith))
  obtain ⟨n,e⟩ := pow_unbounded_of_one_lt ((t-s)/δ) (by norm_num : (1:ℝ) < 2)
  exact chain n s t le_rfl h le_rfl (div_lt_iff₀ b |>.mp e).le

theorem vanish {s t d : ℝ} (b : ∀ ε > (0 : ℝ), d ≤ ε * (t-s)) : d ≤ 0 := by
  have w : Tendsto (fun ε : ℝ => ε * (t-s)) (𝓝[>] 0) (𝓝 0) := by
    simpa using (tendsto_nhdsWithin_of_tendsto_nhds
      (s := Ioi 0) (tendsto_id : Tendsto (fun v : ℝ => v) (𝓝 0) (𝓝 0))).mul_const (t-s)
  exact ge_of_tendsto w (eventually_mem_nhdsWithin.mono b)

/-! ## A local detector test -/

/-- One test on a single step. The budget may be different at each mesh. -/
structure Check [PartialOrder A] (Q : MapA A) (r : ℝ) : Prop where
  noGain : Q 1 ≤ 1
  left : ‖Q 1 - 1‖ ≤ r
  adj : ∀ x, Q (star x) = star (Q x)
  positive : ∀ x, 0 ≤ spread Q x
  cost : ∀ x, ‖kick Q x‖ ≤ r * ‖x‖^2

variable [po : PartialOrder A] [so : StarOrderedRing A] {Q : MapA A}
    {ι : Type*} [Fintype ι] {W : ι → A}

theorem instrument {r : ℝ} (d : implements W Q) (m : Q 1 ≤ 1)
    (l : ‖Q 1 - 1‖ ≤ r) (b : ∀ x : A, ∑ i, ‖diffProbe x (W i)‖^2 ≤ r * ‖x‖^2) :
    Check Q r :=
  ⟨m,l,adjoint d,schwarz d m,fun x => (bounded d x).trans (b x)⟩

/-- A microscopic sufficient condition. The reference can vary with the
step and each branch. It only has to commute with all joint test operators. -/
theorem branches {r : ℝ} (d : implements W Q) (m : Q 1 ≤ 1)
    (l : ‖Q 1 - 1‖ ≤ r) (Z : ι → A) (z : ∀ x i, x*Z i = Z i*x)
    (e : 4 * ∑ i, ‖W i-Z i‖^2 ≤ r) : Check Q r := by
  apply instrument d m l
  intro x
  calc
    _ ≤ ∑ i, (2*‖x‖*‖W i-Z i‖)^2 := by
      apply Finset.sum_le_sum
      intro i _
      apply pow_le_pow_left₀ (norm_nonneg _)
      have a : diffProbe x (W i) = x*(W i-Z i)-(W i-Z i)*x := by
        rw [diffProbe,mul_sub,sub_mul,z]
        abel
      rw [a]
      exact (norm_sub_le _ _).trans (((add_le_add (norm_mul_le _ _) (norm_mul_le _ _))).trans_eq
        (by ring))
    _ = 4 * (∑ i, ‖W i-Z i‖^2) * ‖x‖^2 := by
      simp only [Finset.mul_sum,Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro i _
      ring
    _ ≤ r * ‖x‖^2 := mul_le_mul_of_nonneg_right e (sq_nonneg _)

end Exposure

namespace Exposure

/-- No smoothness of the channel is assumed. The test is uniform on each
compact time segment. The two budgets per unit time can be made as small
as desired on sufficiently short steps. Only the chronological triangle
is used. -/
structure Record (A : Type*) [CStarAlgebra A] [PartialOrder A] (J : Set ℝ) where
  P : ℝ → ℝ → MapA A
  interval : IsPreconnected J
  join : ∀ s ∈ J, ∀ t ∈ J, ∀ u ∈ J, s ≤ t → t ≤ u → P s t * P t u = P s u
  check : ∀ s ∈ J, ∀ t ∈ J, s ≤ t → ∀ ε > (0:ℝ), ∃ δ > (0:ℝ),
    ∀ u v, s ≤ u → u ≤ v → v ≤ t → v-u ≤ δ → Check (P u v) (ε*(v-u))

variable [po : PartialOrder A] [so : StarOrderedRing A] {Q : MapA A} {r : ℝ}

include po so
theorem Check.contraction (h : Check Q r) : ‖Q‖ ≤ 1 := by
  have b : ‖Q‖ ≤ √‖Q‖ := by
    refine Q.opNorm_le_bound (Real.sqrt_nonneg _) ?_
    intro x
    apply (sq_le_sq₀ (norm_nonneg _) (by positivity)).mp
    rw [mul_pow,Real.sq_sqrt (norm_nonneg _)]
    have e := CStarAlgebra.norm_le_norm_of_nonneg_of_le (star_mul_self_nonneg _)
      (sub_nonneg.mp (h.positive x))
    simpa only [CStarRing.norm_star_mul_self,pow_two] using e.trans (Q.le_opNorm _)
  nlinarith [Real.sq_sqrt (norm_nonneg Q)]

omit so in
theorem Check.decompose (h : Check Q r) (u : Q 1 = 1) (x : A) :
    kick Q x = spread Q x + star (Q x - x) * (Q x - x) := by
  rw [kick,h.adj,u,mul_one,spread,star_sub,sub_mul,mul_sub,mul_sub]
  abel

theorem Check.both (h : Check Q r) (u : Q 1 = 1) (x : A) :
    ‖spread Q x‖ ≤ r * ‖x‖^2 ∧ ‖Q x - x‖^2 ≤ r * ‖x‖^2 := by
  have e := h.cost x
  rw [h.decompose u] at e
  have a := h.positive x
  have b := star_mul_self_nonneg (Q x - x)
  have f := (CStarAlgebra.norm_le_norm_of_nonneg_of_le b (le_add_of_nonneg_left a)).trans e
  rw [CStarRing.norm_star_mul_self,← sq] at f
  exact ⟨(CStarAlgebra.norm_le_norm_of_nonneg_of_le a (le_add_of_nonneg_right b)).trans e,f⟩

theorem Check.unit (h : Check Q r) (u : Q 1 = 1) (b : r ≤ 1/4) : IsUnit Q := by
  have z : ‖(1:MapA A)-Q‖ ≤ 1/2 := by
    refine ContinuousLinearMap.opNorm_le_bound _ (by norm_num) (fun x => ?_)
    rw [ContinuousLinearMap.sub_apply,ContinuousLinearMap.one_apply,norm_sub_rev]
    apply (sq_le_sq₀ (norm_nonneg _) (by positivity)).mp
    exact (h.both u x).2.trans ((mul_le_mul_of_nonneg_right b (sq_nonneg _)).trans_eq
      (by ring))
  have e := (Units.oneSub (1-Q) (show ‖1-Q‖ < 1 by linarith)).isUnit
  rwa [Units.val_oneSub,sub_sub_cancel] at e

namespace Record
variable (F : Record A J) {s t : ℝ}

theorem pass (hs : s ∈ J) (ht : t ∈ J) (e : s ≤ t) :
    ‖F.P s t‖ ≤ 1 ∧ ∀ x, F.P s t (star x) = star (F.P s t x) := by
  obtain ⟨δ,b,h⟩ := F.check s hs t ht e 1 one_pos
  have sub : Icc s t ⊆ J := F.interval.ordConnected.out hs ht
  refine extend e b (fun u v =>
    ‖F.P u v‖ ≤ 1 ∧ ∀ x, F.P u v (star x) = star (F.P u v x)) ?_ ?_
  · exact fun u v a c d m => ⟨(h u v a c d m).contraction,(h u v a c d m).adj⟩
  · intro u w v a c d g x y
    rw [← F.join u (sub ⟨a,c.trans (d.trans g)⟩) w (sub ⟨a.trans c,d.trans g⟩)
      v (sub ⟨a.trans (c.trans d),g⟩) c d]
    refine ⟨(norm_mul_le _ _).trans (mul_le_one₀ x.1 (norm_nonneg _) y.1),?_⟩
    intro i
    rw [ContinuousLinearMap.mul_apply,ContinuousLinearMap.mul_apply,y.2,x.2]

end Record
end Exposure

namespace Exposure.Record

variable [po : PartialOrder A] [so : StarOrderedRing A] (F : Record A J) {s t : ℝ}
include po so

theorem shrink (hs : s ∈ J) (ht : t ∈ J) (e : s ≤ t) (x : A) : ‖F.P s t x‖ ≤ ‖x‖ :=
  ((F.P s t).le_opNorm x).trans
    ((mul_le_mul_of_nonneg_right (F.pass hs ht e).1 (norm_nonneg x)).trans_eq (one_mul _))

/-- An arbitrarily small rate of uncollected probability implies exact
normalization on every finite segment. -/
theorem conserved (hs : s ∈ J) (ht : t ∈ J) (e : s ≤ t) : F.P s t 1 = 1 := by
  apply sub_eq_zero.mp
  apply norm_le_zero_iff.mp
  apply vanish (s := s) (t := t)
  intro ε k
  obtain ⟨δ,b,h⟩ := F.check s hs t ht e ε k
  have sub : Icc s t ⊆ J := F.interval.ordConnected.out hs ht
  refine extend e b (fun u v => ‖F.P u v 1 - 1‖ ≤ ε * (v-u)) ?_ ?_
  · exact fun u v a c d m => (h u v a c d m).left
  · intro u w v a c d g x y
    have hu := sub (show u ∈ Icc s t from ⟨a,c.trans (d.trans g)⟩)
    have hw := sub (show w ∈ Icc s t from ⟨a.trans c,d.trans g⟩)
    have hv := sub (show v ∈ Icc s t from ⟨a.trans (c.trans d),g⟩)
    have z := (F.shrink hu hw c (F.P w v 1 - 1)).trans y
    rw [map_sub] at z
    rw [← F.join u hu w hw v hv c d,ContinuousLinearMap.mul_apply]
    exact (norm_sub_le_norm_sub_add_norm_sub _ (F.P u w 1) _).trans
      ((add_le_add z x).trans_eq (by ring))

theorem unit (hs : s ∈ J) (ht : t ∈ J) (e : s ≤ t) : IsUnit (F.P s t) := by
  obtain ⟨δ,b,h⟩ := F.check s hs t ht e 1 one_pos
  have sub : Icc s t ⊆ J := F.interval.ordConnected.out hs ht
  refine extend e (lt_min b (by norm_num : (0:ℝ)<1/4)) (fun u v => IsUnit (F.P u v)) ?_ ?_
  · intro u v a c d m
    exact (h u v a c d (le_min_iff.mp m).1).unit
      (F.conserved (sub ⟨a,c.trans d⟩) (sub ⟨a.trans c,d⟩) c)
      (by simpa only [one_mul] using (le_min_iff.mp m).2)
  · intro u w v a c d g x y
    rw [← F.join u (sub ⟨a,c.trans (d.trans g)⟩) w (sub ⟨a.trans c,d.trans g⟩)
      v (sub ⟨a.trans (c.trans d),g⟩) c d]
    exact x.mul y

omit po so in
theorem expand (Q R : MapA A) (x : A) :
    spread (Q*R) x = Q (spread R x) + spread Q (R x) := by
  simp only [spread,map_sub,ContinuousLinearMap.mul_apply]
  abel

theorem transported (hs : s ∈ J) (ht : t ∈ J) (e : s ≤ t) (x : A) :
    spread (F.P s t) x = 0 := by
  apply norm_le_zero_iff.mp
  have z (ε : ℝ) (k : 0 < ε) :
      ∀ y : A, ‖spread (F.P s t) y‖ ≤ ε * (t-s) * ‖y‖^2 := by
    obtain ⟨δ,b,h⟩ := F.check s hs t ht e ε k
    have sub : Icc s t ⊆ J := F.interval.ordConnected.out hs ht
    refine extend e b (fun u v => ∀ y : A, ‖spread (F.P u v) y‖ ≤ ε * (v-u) * ‖y‖^2) ?_ ?_
    · intro u v a c d m y
      exact ((h u v a c d m).both (F.conserved (sub ⟨a,c.trans d⟩) (sub ⟨a.trans c,d⟩) c) y).1
    · intro u w v a c d g l r y
      have hu := sub (show u ∈ Icc s t from ⟨a,c.trans (d.trans g)⟩)
      have hw := sub (show w ∈ Icc s t from ⟨a.trans c,d.trans g⟩)
      have hv := sub (show v ∈ Icc s t from ⟨a.trans (c.trans d),g⟩)
      have q := (F.shrink hu hw c _).trans (r y)
      have i := (l (F.P w v y)).trans (mul_le_mul_of_nonneg_left
        (pow_le_pow_left₀ (norm_nonneg _) (F.shrink hw hv d y) 2)
        (mul_nonneg k.le (sub_nonneg.mpr c)))
      rw [← F.join u hu w hw v hv c d,expand]
      exact (norm_add_le _ _).trans ((add_le_add q i).trans_eq (by ring))
  apply vanish (s := 0) (t := (t-s) * ‖x‖^2)
  intro ε k
  exact (z ε k x).trans_eq (by ring)

end Exposure.Record

namespace Exposure.Record

variable [po : PartialOrder A] [so : StarOrderedRing A] (F : Record A J) {s t u : ℝ}

/-- The complex polarization step needs arbitrary joint probes. -/
def gap (Q : MapA A) (x y : A) := Q (x*y) - Q x * Q y

include po so

theorem diagonal_gap (hs : s ∈ J) (ht : t ∈ J) (h : s ≤ t) (x : A) :
    gap (F.P s t) (star x) x = 0 := by
  rw [gap,(F.pass hs ht h).2]
  exact F.transported hs ht h x

omit po so in
theorem plus (Q : MapA A) (x y : A) :
    gap Q (star (x+y)) (x+y) = gap Q (star x) x + gap Q (star y) y +
      (gap Q (star x) y + gap Q (star y) x) := by
  simp only [gap,star_add,add_mul,mul_add,map_add]
  abel

theorem mixed (hs : s ∈ J) (ht : t ∈ J) (h : s ≤ t) (x y : A) :
    gap (F.P s t) (star x) y + gap (F.P s t) (star y) x = 0 := by
  have d := plus (F.P s t) x y
  rw [F.diagonal_gap hs ht h,F.diagonal_gap hs ht h,F.diagonal_gap hs ht h,zero_add,zero_add] at d
  exact d.symm

theorem product (hs : s ∈ J) (ht : t ∈ J) (e : s ≤ t) (x y : A) :
    F.P s t (x*y) = F.P s t x * F.P s t y := by
  have h := F.mixed hs ht e (star x) y
  rw [star_star] at h
  have v := F.mixed hs ht e (star x) (Complex.I • y)
  have a : star Complex.I = -Complex.I := Complex.conj_I
  have y1 : ∀ x y, gap (F.P s t) x (Complex.I • y) =
      Complex.I • gap (F.P s t) x y := by
    intro x y
    simp only [gap,mul_smul_comm,map_smul,smul_sub]
  have y2 : ∀ x y, gap (F.P s t) (-Complex.I • x) y =
      (-Complex.I) • gap (F.P s t) x y := by
    intro x y
    simp only [gap,smul_mul_assoc,map_smul,smul_sub]
  rw [star_star,star_smul,a,y1,y2,neg_smul,← sub_eq_add_neg,← smul_sub] at v
  have e := sub_eq_zero.mp ((smul_eq_zero.mp v).resolve_left Complex.I_ne_zero)
  rw [← e,← two_smul ℝ] at h
  have k := (smul_eq_zero.mp h).resolve_left two_ne_zero
  exact sub_eq_zero.mp k

theorem bijective (hs : s ∈ J) (ht : t ∈ J) (h : s ≤ t) :
    Function.Bijective (F.P s t) := by
  rcases F.unit hs ht h with ⟨w,e⟩
  rw [← e]
  have l : Function.LeftInverse (⇑(w⁻¹ : (MapA A)ˣ).val) (⇑w.val) :=
    fun x => by change ((w⁻¹).val * w.val) x = x; simp
  have r : Function.RightInverse (⇑(w⁻¹ : (MapA A)ˣ).val) (⇑w.val) :=
    fun x => by change (w.val * (w⁻¹).val) x = x; simp
  exact ⟨l.injective,r.surjective⟩

def pull (hs : s ∈ J) (ht : t ∈ J) (h : s ≤ t) : A →⋆ₐ[ℝ] A :=
     { toFun := F.P s t
       map_zero' := map_zero _
       map_one' := F.conserved hs ht h
       map_add' := map_add _
       map_mul' := F.product hs ht h
       commutes' := by
         intro r
         rw [Algebra.algebraMap_eq_smul_one,ContinuousLinearMap.map_smul_of_tower,
           F.conserved hs ht h]
       map_star' := (F.pass hs ht h).2 }

def equivalence (hs : s ∈ J) (ht : t ∈ J) (h : s ≤ t) : A ≃⋆ₐ[ℝ] A :=
  StarAlgEquiv.ofBijective (F.pull hs ht h) (F.bijective hs ht h)

theorem exact_test (hs : s ∈ J) (ht : t ∈ J) (hu : u ∈ J) (e : s ≤ t) (f : s ≤ u)
    (a c ω : State A) (C D : Joint.Channel A) (x l y m : ℝ) :
    let j := (F.pull hs ht e)
    let k := (F.pull hs hu f)
    determines j ∧ Test.law j ∧ gains j a c ω C x l = gains k a c ω D y m := by
  have r := scores (F.pull hs ht e) (F.bijective hs ht e)
  exact ⟨necessary _ r,r,(value (F.pull hs ht e) (F.bijective hs ht e) _ _ _ _ _ _).trans
    (value (F.pull hs hu f) (F.bijective hs hu f) _ _ _ _ _ _).symm⟩

end Exposure.Record

namespace Exposure.Record

variable [po : PartialOrder A] [so : StarOrderedRing A] (F : Record A J)
    {s t r u : ℝ} (hs : s ∈ J) (ht : t ∈ J) (h : s ≤ t)

include po so

/-- One complete terminal set of expectations determines all the earlier
expectations for the same process. This refers to ensembles. -/
theorem past (a c : State A) :
    agree (F.pull hs ht h) a c ↔
      ∀ v, ∀ hv : v ∈ J, ∀ f : s ≤ v, v ≤ t → agree (F.pull hs hv f) a c := by
  refine ⟨fun e v hv f _ X => ?_,fun all => all t ht h le_rfl⟩
  have z := necessary (F.pull hs ht h) (scores _ (F.bijective hs ht h))
  exact z a c e (Test.lift (F.pull hs hv f) X)

open MeasureTheory Intrinsic Intrinsic.Operator
open scoped ENNReal

variable {X Y Z V : Type*} [MeasurableSpace X] [MeasurableSpace Y] [MeasurableSpace Z]

/-- Two scans may use different registers and different stress settings.
Static equality follows only after identifying the recorded geometric
field by its independent spatial calibration. -/
theorem full_chain (a c ω : State A) (p : distinguish a c) (R : Geometry A X V)
    (hr : r ∈ J) (hu : u ∈ J) (ar : s ≤ r) (au : s ≤ u)
    (μ : Measure X) {G k : ℝ} (hg : 0 < G) (hk : 0 ≤ k)
    (C D : Joint.Channel A) (x l y m : ℝ)
    {ν : Measure Y} {v : Y → X} {d : Register Y}
    (me : Measurable (Coherent.panel ω R t G k)) (w : Measurable v) (cov : covers ν v μ)
    (cell : Cells ν d) (T : Y → selfAdjoint A)
    {β : Measure Z} {v' : Z → X} {d' : Register Z}
    (me' : Measurable (Coherent.panel ω R u G k)) (w' : Measurable v') (cov' : covers β v' μ)
    (cell' : Cells β d') (T' : Z → selfAdjoint A) :
    let i := gains (F.pull hs hr ar) a c ω C x l
    let first := integrate (F.pull hs ht h) (F.bijective hs ht h) a c ω R t G k i d v T
    let last := integrate (F.pull hs hu au) (F.bijective hs hu au) a c ω R u G k i d' v' T'
    determines (F.pull hs ht h) ∧ 0 < i ∧
    i = gains (F.pull hs ht h) a c ω D y m ∧
    (∀ z, 0 ≤ localMass ω (R.volume t z) G k (R.field t z)) ∧
    first = R.total μ G k ω t ∧ last = R.total μ G k ω u ∧
    (IsOpen J → R.fixed J → first = last) := by
  have e := value (F.pull hs hr ar) (F.bijective hs hr ar) a c ω C x l
  have i := e.symm ▸ Tomography.signal _ _ cstar p
  have f := receive (F.pull hs ht h) (F.bijective hs ht h) a c ω R i e me w cov cell T
  have j := receive (F.pull hs hu au) (F.bijective hs hu au) a c ω R i e me' w' cov' cell' T'
  exact ⟨(F.exact_test hs ht ht h h a c ω C D x l y m).1,i,
    (F.exact_test hs hr ht ar h a c ω C D x l y m).2.2,fun _ => mass_nn ω _ hg hk _,f,j,
    fun o fixed => f.trans ((R.static μ G k ω o fixed ht hu).trans j.symm)⟩

end Exposure.Record

/-! ## An explicit reciprocal interaction -/

namespace Pulse

/-- The clock starts at a corner. No time-translation law holds across it. -/
def clock (t : ℝ) := max t 0

def gate (Z : A) (q : ℝ) :=
  (cos q : ℂ) • (1:A) + (Complex.I * (sin q : ℂ)) • Z

def applied (Z : A) (s t : ℝ) : MapA A :=
  let w := gate Z (clock t - clock s)
  ContinuousLinearMap.mulLeftRight ℂ A (star w) w

variable {Z : A}

theorem reverse (a : star Z = Z) (q : ℝ) : star (gate Z q) = gate Z (-q) := by
  simp only [gate,star_add,star_smul,star_one,star_mul,a,Real.cos_neg,Real.sin_neg,
    Complex.ofReal_neg,Complex.star_def,Complex.conj_ofReal,Complex.conj_I,mul_neg,neg_mul,mul_comm]

theorem add (i : Z*Z = 1) (p q : ℝ) : gate Z p * gate Z q = gate Z (p+q) := by
  simp only [gate,add_mul,mul_add,smul_mul_assoc,mul_smul_comm,one_mul,mul_one,
    smul_add,smul_smul,i,Real.cos_add,Real.sin_add,Complex.ofReal_sub,Complex.ofReal_mul,
    Complex.ofReal_add]
  rw [show Complex.I * (sin q : ℂ) * (Complex.I * (sin p : ℂ)) =
    -((sin p:ℂ)*(sin q:ℂ)) by
      calc
        _ = Complex.I^2 * ((sin p:ℂ)*(sin q:ℂ)) := by ring
        _ = _ := by rw [Complex.I_sq,neg_one_mul]]
  module

theorem normalized (a : star Z = Z) (i : Z*Z = 1) (s t : ℝ) :
    applied Z s t 1 = 1 := by
  simp only [applied,ContinuousLinearMap.mulLeftRight_apply,mul_one,reverse a,add i,
    neg_add_cancel]
  simp [gate]

theorem nested (i : Z*Z = 1) (s t u : ℝ) :
    applied Z s t * applied Z t u = applied Z s u := by
  ext x
  have k := add i (clock u-clock t) (clock t-clock s)
  rw [sub_add_sub_cancel] at k
  simp only [applied,ContinuousLinearMap.mul_apply,ContinuousLinearMap.mulLeftRight_apply]
  rw [← k,star_mul]
  simp only [mul_assoc]

end Pulse

namespace Pulse

open Exposure

variable {Z : A}

/-- Even a discontinuous choice of the two detector labels is allowed. -/
def split (p : ℝ) (b : Bool) := if b then Real.sin p else Real.cos p

theorem two (Z : A) (s t p : ℝ) :
    implements (fun b => split p b • gate Z (clock t-clock s)) (applied Z s t) := by
  intro x
  simp only [Fintype.sum_bool,split,if_true,if_false,Bool.false_eq_true,star_smul,star_trivial,
    smul_mul_assoc,mul_smul_comm,smul_smul,← add_smul,← sq,Real.sin_sq_add_cos_sq,one_smul]
  rfl

variable [po : PartialOrder A] [so : StarOrderedRing A] [Nontrivial A]

theorem finite (a : star Z = Z) (i : Z*Z = 1) (s t p : ℝ) :
    Check (applied Z s t) (4*(t-s)^2) := by
  let u := clock t-clock s
  let y := (cos u : ℂ) • (1:A)
  have g := normalized a i s t
  apply branches (two Z s t p) g.le (by rw [g,sub_self,norm_zero]; positivity)
    (fun b => split p b • y)
  · intro x b
    simp only [y,mul_smul_comm,smul_mul_assoc,mul_one,one_mul]
  have n : ‖Z‖ = 1 :=
    CStarRing.norm_of_mem_unitary (unitary.mem_iff.mpr (by rw [a,i]; exact ⟨rfl,rfl⟩))
  have k : ‖gate Z u - y‖ ≤ |t-s| := by
    rw [gate,show (cos u : ℂ) • (1:A) = y from rfl,add_sub_cancel_left,
      norm_smul,norm_mul,n,Complex.norm_I,one_mul,mul_one,Complex.norm_real,Real.norm_eq_abs]
    exact (show |sin u| ≤ |u| from Real.abs_sin_le_abs).trans (abs_max_sub_max_le_abs t s 0)
  have b := pow_le_pow_left₀ (norm_nonneg _) k 2
  rw [sq_abs] at b
  simp only [Fintype.sum_bool,split,if_true,if_false,Bool.false_eq_true,
    ← smul_sub,norm_smul,Real.norm_eq_abs,mul_pow,sq_abs,← add_mul,
    Real.sin_sq_add_cos_sq,one_mul]
  exact mul_le_mul_of_nonneg_left b (by norm_num)

def timed (a : star Z = Z) (i : Z*Z = 1) (p : ℝ → ℝ → ℝ) : Record A univ where
  P := applied Z
  interval := isPreconnected_univ
  join := fun _ _ _ _ _ _ _ _ => nested i _ _ _
  check := by
    intro _ _ _ _ _ ε h
    refine ⟨ε/4,by positivity,?_⟩
    intro s t _ e _ w
    have k := finite a i s t (p s t)
    have b : 4*(t-s)^2 ≤ ε*(t-s) := by
      nlinarith [mul_le_mul_of_nonneg_right w (sub_nonneg.mpr e)]
    exact ⟨k.noGain,k.left.trans b,k.adj,k.positive,
      fun x => (k.cost x).trans (mul_le_mul_of_nonneg_right b (sq_nonneg _))⟩

omit po so [Nontrivial A] in
theorem end_gate (Z x : A) :
    applied Z 0 (π/2) x = star Z * x * Z := by
  have e : clock (π/2) - clock 0 = π/2 := by
    simp [clock,max_eq_left (show 0 ≤ π/2 by positivity)]
  simp only [applied,ContinuousLinearMap.mulLeftRight_apply,e,gate,Real.cos_pi_div_two,
    Real.sin_pi_div_two,Complex.ofReal_one,Complex.ofReal_zero,zero_smul,zero_add,
    mul_one,star_smul,smul_mul_assoc,mul_smul_comm,smul_smul,Complex.star_def,Complex.conj_I,
    mul_neg,Complex.I_mul_I,neg_neg,one_smul]

end Pulse

namespace Pulse

open scoped Matrix.Norms.L2Operator MatrixOrder

local instance four : CStarAlgebra Kick.A where
  toCompleteSpace := FiniteDimensional.complete ℂ Kick.A

def coupled (phase : ℝ → ℝ → ℝ) :=
  timed (Kick.hermitian Kick.undo) (Kick.involution Kick.undo) phase

theorem readout (p : ℝ → ℝ → ℝ) (x : Kick.A) :
    (coupled p).P 0 (π/2) x = Kick.move x :=
  end_gate _ _

theorem two_way (p : ℝ → ℝ → ℝ) :
    (coupled p).P 0 (π/2) (Kick.Z Prod.snd) = Kick.Z Prod.fst * Kick.Z Prod.snd ∧
    (coupled p).P 0 (π/2) (Kick.op Kick.flipD) = Kick.op Kick.flipD * Kick.op Kick.flipG := by
  rw [readout,readout]
  exact ⟨Kick.source_to_geometry,Kick.recoil⟩

theorem early (p : ℝ → ℝ → ℝ) (x : Kick.A) :
    (coupled p).P (-(π/2)) 0 x = x := by
  have e : clock 0 - clock (-(π/2)) = 0 := by
    simp [clock,max_eq_right (show -(π/2) ≤ 0 by have := Real.pi_pos; linarith)]
  change applied (Kick.op Kick.action) _ _ _ = _
  simp [applied,e,gate]

/-- Equal time differences have observably different effects. -/
theorem clock_test (p : ℝ → ℝ → ℝ) :
    (coupled p).P (-(π/2)) 0 ≠ (coupled p).P 0 (π/2) := by
  intro a
  have f := early p (Kick.Z Prod.snd)
  rw [a,readout] at f
  have u := congrArg (fun M : Kick.A => M (true,false) (true,false)) f
  norm_num [Kick.pull,Kick.action,Kick.Z,Kick.value] at u

/-- Combining the reciprocal device coupling with joint history recovery.
The comparison is across the corner in the clock. -/
theorem run (p : ℝ → ℝ → ℝ) (a c ω : State Kick.A)
    (C D : Joint.Channel Kick.A) (x l y m : ℝ) :
    let F := coupled p
    let s := -(π/2)
    let j := F.pull (mem_univ s) (mem_univ 0)
      (show s ≤ 0 by dsimp [s]; have := Real.pi_pos; linarith)
    let k := F.pull (mem_univ s) (mem_univ (π/2))
      (show s ≤ π/2 by dsimp [s]; have := Real.pi_pos; linarith)
    F.P s 0 ≠ F.P 0 (π/2) ∧ determines k ∧
      gains j a c ω C x l = gains k a c ω D y m := by
  have f : -(π/2) ≤ 0 := by have := Real.pi_pos; linarith
  have g : -(π/2) ≤ π/2 := by have := Real.pi_pos; linarith
  have r := (coupled p).exact_test (mem_univ _) (mem_univ _) (mem_univ _) g f a c ω D C y m x l
  exact ⟨clock_test p,r.1,r.2.2.symm⟩

end Pulse

namespace Dephasing

variable [po : PartialOrder A] [so : StarOrderedRing A] {Z : A}

/-- No refinement or alternative instrument for the same observable maps
can restore the two short-step bounds for this process. -/
theorem impossible (a : star Z = Z) (i : Z*Z = 1) {x : A} (v : diffProbe x Z ≠ 0)
    (F : Exposure.Record A univ) :
    ¬ (∀ s t, s ≤ t → F.P s t = (process a i).P s t) := by
  intro same
  apply failure a i v
  apply ((criterion _ ((probability_iff _).mp (normalized a i))).2).mpr
  intro s hs t ht h y w
  rw [← same s t h]
  exact F.product hs ht h y w

end Dephasing

end SymmetryOrder.ClosedChannel
end

/- Machine-readable axiom reports for each named theorem. -/
#print axioms SymmetryOrder.ClosedChannel.Evolution.product_unit
#print axioms SymmetryOrder.ClosedChannel.Evolution.close_unit
#print axioms SymmetryOrder.ClosedChannel.Evolution.unit
#print axioms SymmetryOrder.ClosedChannel.Evolution.bijective
#print axioms SymmetryOrder.ClosedChannel.Evolution.applied
#print axioms SymmetryOrder.ClosedChannel.Evolution.at_probe
#print axioms SymmetryOrder.ClosedChannel.Evolution.slope
#print axioms SymmetryOrder.ClosedChannel.Evolution.kick_slope
#print axioms SymmetryOrder.ClosedChannel.Evolution.vanishes
#print axioms SymmetryOrder.ClosedChannel.Evolution.square
#print axioms SymmetryOrder.ClosedChannel.Evolution.plus
#print axioms SymmetryOrder.ClosedChannel.Evolution.mixed
#print axioms SymmetryOrder.ClosedChannel.Evolution.leibniz
#print axioms SymmetryOrder.ClosedChannel.Evolution.backward
#print axioms SymmetryOrder.ClosedChannel.Evolution.segment
#print axioms SymmetryOrder.ClosedChannel.Evolution.unital
#print axioms SymmetryOrder.ClosedChannel.Evolution.zero_change
#print axioms SymmetryOrder.ClosedChannel.Evolution.product
#print axioms SymmetryOrder.ClosedChannel.exists_score
#print axioms SymmetryOrder.ClosedChannel.recovery
#print axioms SymmetryOrder.ClosedChannel.scores
#print axioms SymmetryOrder.ClosedChannel.index
#print axioms SymmetryOrder.ClosedChannel.value
#print axioms SymmetryOrder.ClosedChannel.Evolution.information
#print axioms SymmetryOrder.ClosedChannel.local_value
#print axioms SymmetryOrder.ClosedChannel.receive
#print axioms SymmetryOrder.ClosedChannel.Evolution.measured
#print axioms SymmetryOrder.ClosedChannel.Evolution.stationary
#print axioms SymmetryOrder.ClosedChannel.resting
#print axioms SymmetryOrder.ClosedChannel.no_linear_noise
#print axioms SymmetryOrder.ClosedChannel.single
#print axioms SymmetryOrder.ClosedChannel.recorded
#print axioms SymmetryOrder.ClosedChannel.bounded
#print axioms SymmetryOrder.ClosedChannel.speed
#print axioms SymmetryOrder.ClosedChannel.probability_iff
#print axioms SymmetryOrder.ClosedChannel.square_change
#print axioms SymmetryOrder.ClosedChannel.quadratic
#print axioms SymmetryOrder.ClosedChannel.criterion
#print axioms SymmetryOrder.ClosedChannel.no_first_square
#print axioms SymmetryOrder.ClosedChannel.initial_center
#print axioms SymmetryOrder.ClosedChannel.no_linear_term
#print axioms SymmetryOrder.ClosedChannel.complete_test
#print axioms SymmetryOrder.ClosedChannel.Dephasing.involution
#print axioms SymmetryOrder.ClosedChannel.Dephasing.double
#print axioms SymmetryOrder.ClosedChannel.Dephasing.composition
#print axioms SymmetryOrder.ClosedChannel.Dephasing.present
#print axioms SymmetryOrder.ClosedChannel.Dephasing.unital
#print axioms SymmetryOrder.ClosedChannel.Dephasing.adjoint
#print axioms SymmetryOrder.ClosedChannel.Dephasing.coeffD
#print axioms SymmetryOrder.ClosedChannel.Dephasing.derivative
#print axioms SymmetryOrder.ClosedChannel.Dephasing.normalized
#print axioms SymmetryOrder.ClosedChannel.Dephasing.kraus
#print axioms SymmetryOrder.ClosedChannel.Dephasing.process_noise
#print axioms SymmetryOrder.ClosedChannel.Dephasing.rate
#print axioms SymmetryOrder.ClosedChannel.Dephasing.failure
#print axioms SymmetryOrder.ClosedChannel.Fringe.sign_adj
#print axioms SymmetryOrder.ClosedChannel.Fringe.sign_mul
#print axioms SymmetryOrder.ClosedChannel.Fringe.crossing
#print axioms SymmetryOrder.ClosedChannel.Fringe.deficient
#print axioms SymmetryOrder.ClosedChannel.Fringe.action
#print axioms SymmetryOrder.ClosedChannel.Fringe.admissible
#print axioms SymmetryOrder.ClosedChannel.Fringe.symmetry
#print axioms SymmetryOrder.ClosedChannel.Fringe.strength
#print axioms SymmetryOrder.ClosedChannel.Fringe.strict_loss
#print axioms SymmetryOrder.ClosedChannel.Fringe.duality
#print axioms SymmetryOrder.ClosedChannel.Fringe.output
#print axioms SymmetryOrder.ClosedChannel.Fringe.injective
#print axioms SymmetryOrder.ClosedChannel.Fringe.blind_axis
#print axioms SymmetryOrder.ClosedChannel.Fringe.motion
#print axioms SymmetryOrder.ClosedChannel.Fringe.field
#print axioms SymmetryOrder.ClosedChannel.Fringe.source
#print axioms SymmetryOrder.ClosedChannel.Fringe.energy
#print axioms SymmetryOrder.ClosedChannel.Fringe.same_cost
#print axioms SymmetryOrder.ClosedChannel.Fringe.rate
#print axioms SymmetryOrder.ClosedChannel.Fringe.purity
#print axioms SymmetryOrder.ClosedChannel.Fringe.altered
#print axioms SymmetryOrder.ClosedChannel.Fringe.calibrated_again
#print axioms SymmetryOrder.ClosedChannel.Fringe.mismatch
#print axioms SymmetryOrder.ClosedChannel.Fringe.witness
#print axioms SymmetryOrder.ClosedChannel.Exposure.adjoint
#print axioms SymmetryOrder.ClosedChannel.Exposure.residual
#print axioms SymmetryOrder.ClosedChannel.Exposure.schwarz
#print axioms SymmetryOrder.ClosedChannel.Exposure.extend
#print axioms SymmetryOrder.ClosedChannel.Exposure.vanish
#print axioms SymmetryOrder.ClosedChannel.Exposure.instrument
#print axioms SymmetryOrder.ClosedChannel.Exposure.branches
#print axioms SymmetryOrder.ClosedChannel.Exposure.Check.contraction
#print axioms SymmetryOrder.ClosedChannel.Exposure.Check.decompose
#print axioms SymmetryOrder.ClosedChannel.Exposure.Check.both
#print axioms SymmetryOrder.ClosedChannel.Exposure.Check.unit
#print axioms SymmetryOrder.ClosedChannel.Exposure.Record.pass
#print axioms SymmetryOrder.ClosedChannel.Exposure.Record.shrink
#print axioms SymmetryOrder.ClosedChannel.Exposure.Record.conserved
#print axioms SymmetryOrder.ClosedChannel.Exposure.Record.unit
#print axioms SymmetryOrder.ClosedChannel.Exposure.Record.expand
#print axioms SymmetryOrder.ClosedChannel.Exposure.Record.transported
#print axioms SymmetryOrder.ClosedChannel.Exposure.Record.diagonal_gap
#print axioms SymmetryOrder.ClosedChannel.Exposure.Record.plus
#print axioms SymmetryOrder.ClosedChannel.Exposure.Record.mixed
#print axioms SymmetryOrder.ClosedChannel.Exposure.Record.product
#print axioms SymmetryOrder.ClosedChannel.Exposure.Record.bijective
#print axioms SymmetryOrder.ClosedChannel.Exposure.Record.exact_test
#print axioms SymmetryOrder.ClosedChannel.Exposure.Record.past
#print axioms SymmetryOrder.ClosedChannel.Exposure.Record.full_chain
#print axioms SymmetryOrder.ClosedChannel.Pulse.reverse
#print axioms SymmetryOrder.ClosedChannel.Pulse.add
#print axioms SymmetryOrder.ClosedChannel.Pulse.normalized
#print axioms SymmetryOrder.ClosedChannel.Pulse.nested
#print axioms SymmetryOrder.ClosedChannel.Pulse.two
#print axioms SymmetryOrder.ClosedChannel.Pulse.finite
#print axioms SymmetryOrder.ClosedChannel.Pulse.end_gate
#print axioms SymmetryOrder.ClosedChannel.Pulse.readout
#print axioms SymmetryOrder.ClosedChannel.Pulse.two_way
#print axioms SymmetryOrder.ClosedChannel.Pulse.early
#print axioms SymmetryOrder.ClosedChannel.Pulse.clock_test
#print axioms SymmetryOrder.ClosedChannel.Pulse.run
#print axioms SymmetryOrder.ClosedChannel.Dephasing.impossible
