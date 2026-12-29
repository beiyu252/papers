import ClockAxes

/-!
# Causal reach and the size of a spatial escape

Two independent mechanisms limit a serial chain. One uses the
measured strengths. The other uses actual signal delays and spatial
localization, allowing arbitrary growth of local contact strengths at
infinity. A common time coordinate need not equal any local proper time.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Profile
variable (P : Profile)

theorem estimate (E : Finset ℕ) :
    (E.card : ℝ)^2 ≤ E.sum P.W * E.sum P.delay := by
  by_cases h : E.Nonempty
  · have a : 0 < E.sum P.delay := Finset.sum_pos (fun n _ => P.positive n) h
    let c : ℝ := E.card
    let t := E.sum P.delay
    have e (i : ℕ) : 2*t*c ≤ t^2*P.W i + c^2*P.delay i := by
      have p := P.pos i
      rw [delay,← div_eq_mul_inv,← sub_le_iff_le_add',le_div_iff₀ p]
      linarith [sq_nonneg (t*P.W i-c)]
    have q := Finset.sum_le_sum (s := E) (fun i _ => e i)
    rw [Finset.sum_add_distrib,← Finset.mul_sum _ _ (t^2),← Finset.mul_sum _ _ (c^2),Finset.sum_const,nsmul_eq_mul] at q
    apply le_of_mul_le_mul_left _ a
    dsimp only [t,c] at q
    linarith
  · simp [Finset.not_nonempty_iff_eq_empty.mp h]

/-- Escape requires superquadratic growth of the integrated site
envelope. No bound on individual outliers or monotonicity is used. -/
theorem growth (h : Summable P.delay) (C : ℝ) (p : 0 < C) :
    ∀ᶠ m : ℕ in atTop, C * (m:ℝ)^2 < (Finset.range m).sum P.W := by
  obtain ⟨N,hN⟩ := Metric.cauchySeq_iff.mp h.hasSum.tendsto_sum_nat.cauchySeq
    (1/(4*C)) (by positivity)
  filter_upwards [eventually_gt_atTop (2*N)] with m hm
  let E := Finset.Ico N m
  have a : E.sum P.delay < 1/(4*C) := by
    have e := hN m (by omega) N le_rfl
    rw [Real.dist_eq] at e
    unfold E
    rw [Finset.sum_Ico_eq_sub _ (by omega)]
    exact lt_of_le_of_lt (le_abs_self _) e
  have ne : E.Nonempty := Finset.nonempty_Ico.mpr (by omega)
  have b : 0 < E.sum P.W := Finset.sum_pos (fun i _ => P.pos i) ne
  have r : (m:ℝ)^2 ≤ (2*(E.card:ℝ))^2 := by
    apply pow_le_pow_left₀ (by positivity)
    exact_mod_cast (show m ≤ 2*E.card from by unfold E;rw [Nat.card_Ico];omega)
  have u : E.sum P.W ≤ (Finset.range m).sum P.W :=
    Finset.sum_le_sum_of_subset_of_nonneg
      (fun _ hi => Finset.mem_range.mpr (Finset.mem_Ico.mp hi).2) (fun i _ _ => (P.pos i).le)
  have q := mul_lt_mul_of_pos_left ((lt_div_iff₀ (by positivity : 0 < 4*C)).mp a) b
  refine lt_of_lt_of_le ?_ u
  nlinarith only [q,mul_le_mul_of_nonneg_left (P.estimate E) p.le,
    mul_le_mul_of_nonneg_left r p.le]

end Profile

namespace Profile
variable (P : Profile)

def modest := ∃ C : ℝ, 0 < C ∧
    ∃ᶠ m : ℕ in atTop, (Finset.range m).sum P.W ≤ C * (m:ℝ)^2

theorem recurrent (a : P.modest) : ¬Summable P.delay := by
  obtain ⟨c,h,f⟩ := a
  intro b
  obtain ⟨_,u,v⟩ := (f.and_eventually (P.growth b c h)).exists
  exact u.not_gt v

theorem finite (h : Summable P.W) : ¬Summable P.delay := by
  let t := ∑' n, P.W n
  have a (i : ℕ) : P.W i ≤ t := h.le_tsum i (fun j _ => (P.pos j).le)
  have w := (P.pos 0).trans_le (a 0)
  exact P.linear w (fun i => (a i).trans (by nlinarith [(Nat.cast_nonneg (α := ℝ) i)]))

end Profile

namespace Line
variable {u : ℝ} (D : Line A u) [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
  (hu : 0 < u) (port : D.closed) {P : Profile} (g : D.reads P)
include hu port g

/-- A converse for the chosen local readings, independent of the
shift witness. A single pair erased in the limit suffices. -/
theorem necessary (F : Approx A) (link : ∀ l, F.model l = Route.run D.wire.gate (steps l))
    (fail : ¬determines F.pull) :
    Summable P.delay ∧ ¬Summable P.W ∧
      ∀ c : ℝ, 0 < c → ∀ᶠ m : ℕ in atTop, c*(m:ℝ)^2 < (Finset.range m).sum P.W := by
  have a : Summable P.delay := by
    by_contra slow
    let W := D.windows hu port g slow
    have f : F.pull = W.system.pull := by
      ext x
      change F.result x = W.system.result x
      apply tendsto_nhds_unique (F.point _)
      simp only [link]
      exact W.system.point _
    exact fail (f.symm ▸ W.history.1)
  exact ⟨a,fun b => P.finite b a,P.growth a⟩

end Line

namespace Ticks
variable (T : Ticks)

def span := Icc (T.stamp 0) T.stop

theorem stamp_mem (i : ℕ) : T.stamp i ∈ T.span := ⟨T.mono (Nat.zero_le _),T.before i⟩

/-- Local peak values are obtained on each compact time interval.
No spatial maximum or uniform control in the site index is used. -/
def peak (f : ℝ → ℝ) := max 1 (sSup (f '' T.span))

theorem positive (f : ℝ → ℝ) : 0 < T.peak f :=
  zero_lt_one.trans_le (le_max_left ..)

theorem maximum {f : ℝ → ℝ} (h : ContinuousOn f T.span) {t : ℝ} (a : t ∈ T.span) :
    f t ≤ T.peak f :=
  (le_csSup (isCompact_Icc.bddAbove_image h) ⟨t,a,rfl⟩).trans (le_max_right ..)

def step (i : ℕ) := T.stamp (i+1)-T.stamp i

theorem step_nn (i : ℕ) : 0 ≤ T.step i := sub_nonneg.mpr (T.mono (Nat.le_succ _))

theorem total (l : ℕ) : (Finset.range l).sum T.step ≤ T.length := by
  unfold step
  rw [Finset.sum_range_sub]
  exact sub_le_sub (T.before _) le_rfl

end Ticks

/-- A sequence of ordered contacts in a clock chart. The redshift
factor is an average lapse on a contact. Every site may use a different
continuous instrument envelope and a different lapse. -/
structure Chart (A : Type*) [CStarAlgebra A] (u : ℝ) where
  inlet : ℕ → Contact A u
  address : ℕ → ℕ
  T : Ticks
  N : ℕ → ℝ
  future : ∀ i, 0 < N i
  tick : ∀ i, (inlet i).h = N i*T.step i
  far : ∀ i l, address l+1 < address i → Commute (inlet i).source.B (inlet l).source.B
  lab : ℕ → ℝ → ℝ
  lapse : ℕ → ℝ → ℝ
  regular : ∀ n, ContinuousOn (lab n) T.span ∧ ContinuousOn (lapse n) T.span
  meter : ∀ i, (inlet i).cell.mass ≤ lab (address i) (T.stamp i)
  reader : ∀ i, N i ≤ lapse (address i) (T.stamp i)
  access : Dense {x : A | ∃ j, ∀ i, j ≤ address i → Commute x (inlet i).source.B}

namespace Chart
variable {u : ℝ} (C : Chart A u)

def profile : Profile where
  W n := C.T.peak (C.lab n) * C.T.peak (C.lapse n)
  pos _ := mul_pos (C.T.positive _) (C.T.positive _)

def silent := ∀ i, (C.inlet i).port = 0

theorem normal (i : ℕ) :
    (C.inlet i).cell.mass ≤ C.T.peak (C.lab (C.address i)) :=
  (C.meter i).trans (C.T.maximum (C.regular _).1 (C.T.stamp_mem _))

theorem factor (i : ℕ) : C.N i ≤ C.T.peak (C.lapse (C.address i)) :=
  (C.reader i).trans (C.T.maximum (C.regular _).2 (C.T.stamp_mem _))

end Chart

namespace Chart
variable {u : ℝ} (C : Chart A u)
variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A]


def wire : Wire A where
  atEdge := C.address
  gate i := (C.inlet i).turn.act
  size i := 2*(C.inlet i).turn.angle
  positive i := mul_nonneg (by norm_num) (C.inlet i).turn.positive
  effect i x := by rw [Turn.compute]; exact Turn.jump _ _
  far i j h x := by
    have e : (C.inlet j).turn.act (C.inlet i).turn.z = (C.inlet i).turn.z := by
      rw [Turn.compute]
      exact Turn.fixes _ (signed_commute _ _ (C.far i j h))
    rw [Turn.compute,Turn.compute (C.inlet i).turn]
    exact Turn.switches _ _ e x

theorem full_gate (i : ℕ) (x : A) : C.wire.gate i x =
    star (C.inlet i).pulse * x * (C.inlet i).pulse := by
  change (C.inlet i).turn.act x = _
  rw [Turn.compute,Contact.read_pulse]

theorem probes : Dense {x | ∃ j, C.wire.near j x} :=
  C.access.mono (by
    rintro x ⟨j,h⟩
    refine ⟨j,fun i hi => ?_⟩
    change (C.inlet i).turn.act x = x
    rw [Turn.compute]
    exact Turn.fixes _ (local_commute _ (h i hi)))


variable (hu : 0 < u) (h : C.silent)
include hu h

omit [Nontrivial A] [PartialOrder A] [StarOrderedRing A] in
theorem local_bound (i : ℕ) :
    |(C.inlet i).frequency| ≤ C.T.peak (C.lab (C.address i))/u ∧
    |(C.inlet i).frequency| * C.N i ≤ C.profile.W (C.address i)/u := by
  have a := ((C.inlet i).velocity hu (h i)).trans
    (div_le_div_of_nonneg_right (C.normal i) hu.le)
  exact ⟨a,(mul_le_mul a (C.factor i) (C.future i).le
    (div_nonneg (C.T.positive _).le hu.le)).trans_eq (by rw [div_mul_eq_mul_div];rfl)⟩

theorem allowance (i : ℕ) :
    C.wire.size i ≤ (2/u)*C.profile.W (C.address i)*C.T.step i := by
  change 2*(|(C.inlet i).frequency| * (C.inlet i).h) ≤ _
  rw [C.tick,← mul_assoc |(C.inlet i).frequency|]
  have p := mul_le_mul_of_nonneg_right (C.local_bound hu h i).2 (C.T.step_nn i)
  exact (mul_le_mul_of_nonneg_left p (by norm_num : (0:ℝ) ≤ 2)).trans_eq (by ring)

theorem budget : C.wire.charged C.profile.delay ((2/u)*C.T.length) := by
  refine C.wire.charge C.T (by positivity) _ (fun i => ?_)
  refine (mul_le_mul_of_nonneg_left (C.allowance hu h i)
    (C.profile.positive (C.address i)).le).trans_eq ?_
  change (C.profile.W (C.address i))⁻¹ * _ = _
  have b := C.profile.pos (C.address i)
  rw [Ticks.step]
  field_simp

theorem finite (n : ℕ) :
    tuned (fun l => Route.run (C.wire.first n) (steps l)) := by
  obtain ⟨b,pos,a⟩ := C.profile.before n
  apply C.T.resolution _ (show 0 ≤ 2/u*b by positivity)
  intro l x
  dsimp only
  rw [Route.next,(StarAlgEquiv.isometry _).dist_eq,Wire.first]
  split
  · rename_i z
    refine (C.wire.effect _ _).trans (mul_le_mul_of_nonneg_right ?_ (norm_nonneg x))
    have e := mul_le_mul_of_nonneg_left (a (C.address l) z) (by positivity : 0 ≤ 2/u)
    exact (C.allowance hu h l).trans (mul_le_mul_of_nonneg_right e (C.T.step_nn l))
  · change dist x x ≤ _
    rw [dist_self]
    exact mul_nonneg (mul_nonneg (by positivity) (C.T.step_nn _)) (norm_nonneg _)

end Chart

namespace Chart
variable {u : ℝ} (C : Chart A u)
variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A]

variable (hu : 0 < u) (h : C.silent) (a : ¬Summable C.profile.delay)

def windows : Windows A where
  wire := C.wire
  probes := C.probes
  r := C.profile.delay
  price := C.profile.positive
  amount := 2/u*C.T.length
  budget := C.budget hu h
  long := a
  short := C.finite hu h

include hu h

theorem history (d : C.profile.modest) :
    let W := C.windows hu h (C.profile.recurrent d)
    determines W.system.pull ∧ W.system.preserved :=
  (C.windows hu h _).history

theorem consequence (F : Approx A) (link : ∀ n, F.model n = Route.run C.wire.gate (steps n))
    (bad : ¬determines F.pull) :
    Summable C.profile.delay ∧
      ∀ c : ℝ, 0 < c → ∀ᶠ n : ℕ in atTop, c*(n:ℝ)^2 < (Finset.range n).sum C.profile.W := by
  have x : Summable C.profile.delay := by
    by_contra slow
    let W := C.windows hu h slow
    have e : F.pull = W.system.pull := by
      ext u
      change F.result u = W.system.result u
      apply tendsto_nhds_unique (F.point _)
      simp only [link]
      exact W.system.point _
    exact bad (e.symm ▸ W.history.1)
  exact ⟨x,C.profile.growth x⟩

end Chart

namespace Cone

/-- A single-frequency contact has a quadratic expression for the
inverse readout, without an invertibility test on any local sector. -/
theorem reverse {u v : A} {z : ℂ} (c : u+v = z • (1:A)) (e : v*u = 1)
    (f : u*v = 1) (x : A) :
    u*x*v = v*(v*x*u)*u - (z^2-1) • (v*x*u-x) := by
  have a : v*v = z • v - 1 := by
    rw [eq_sub_iff_add_eq,← e,← mul_add,add_comm v u,c,mul_smul_comm,mul_one]
  have b : u*u = z • u - 1 := by
    rw [eq_sub_iff_add_eq,← f,← mul_add,c,mul_smul_comm,mul_one]
  have k : u*x*v = (z • (1:A) - v)*x*(z • (1:A)-u) := by
    rw [← c,add_sub_cancel_right,add_sub_cancel_left]
  have m : v*(v*x*u)*u = v*v*x*(u*u) := by simp only [mul_assoc]
  rw [m,a,b,k]
  simp only [sub_mul,mul_sub,smul_mul_assoc,mul_smul_comm,one_mul,mul_one,smul_sub]
  module

variable (B : Turn A)
def scalar : ℂ := 2*(Real.cos B.angle:ℂ)

theorem sum : B.rotor + star B.rotor = scalar B • (1:A) := by
  rw [Turn.rotor,ClosedChannel.Pulse.reverse B.self]
  simp only [ClosedChannel.Pulse.gate,Real.sin_neg,Real.cos_neg,Complex.ofReal_neg,scalar]
  module

theorem unit : B.rotor * star B.rotor = 1 := by
  rw [Turn.rotor,ClosedChannel.Pulse.reverse B.self,ClosedChannel.Pulse.add B.twice]
  simp [ClosedChannel.Pulse.gate]

variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A]

theorem back (x : A) :
    B.act.symm x = B.act (B.act x) - ((scalar B)^2-1) • (B.act x-x) := by
  have e : B.act.symm x = B.rotor*x*star B.rotor := by
    apply (StarAlgEquiv.isometry B.act).injective
    rw [StarAlgEquiv.apply_symm_apply,Turn.compute,Turn.read,← mul_assoc,
      ← mul_assoc,B.star_left,one_mul,mul_assoc,B.star_left,mul_one]
  rw [e,reverse (sum B) B.star_left (unit B),Turn.compute,Turn.compute]
  rfl

end Cone

namespace Cone
variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- A causal traversal in optical coordinates. Along the path,
m lower bounds the proper length of a unit coordinate displacement.
N is the lapse in this chart, with the limiting light speed set to one. -/
def crosses (T : Ticks) (i : ℕ) (a b : X) :=
  ∃ (f d : ℝ → X) (m N : ℝ → ℝ),
    f (T.stamp i) = a ∧ f (T.stamp (i+1)) = b ∧
    ∀ t ∈ Icc (T.stamp i) (T.stamp (i+1)),
      HasDerivWithinAt f (d t) (Icc (T.stamp i) (T.stamp (i+1))) t ∧
      0 < N t ∧ N t ≤ m t ∧ m t*‖d t‖ ≤ N t

theorem time {T : Ticks} {i : ℕ} {a b : X} (h : crosses T i a b) :
    dist a b ≤ T.step i := by
  obtain ⟨f,d,m,N,p,q,e⟩ := h
  have l : ∀ t ∈ Ico (T.stamp i) (T.stamp (i+1)), ‖d t‖ ≤ 1 := by
    intro t ht
    obtain ⟨_,r,z,k⟩ := e t (Ico_subset_Icc_self ht)
    exact le_of_mul_le_mul_left (by rw [mul_one];exact k.trans z) (r.trans_le z)
  have g := norm_image_sub_le_of_norm_deriv_le_segment' (fun t v => (e t v).1) l _
    (right_mem_Icc.mpr (T.mono (Nat.le_succ i)))
  rw [p,q,one_mul,← dist_eq_norm,dist_comm] at g
  exact g

theorem cut {Y : Type*} [MetricSpace Y] (T : Ticks) (addr : ℕ → ℕ)
    (a : ℕ → Y) {j n : ℕ} (p : T.length < dist (a j) (a (j+n))) :
    ∃ k, j ≤ k ∧ k < j+n ∧ ∀ i, addr i = k → T.step i < dist (a k) (a (k+1)) := by
  by_contra! h
  have w : ∀ k ∈ Finset.range n, ∃ i, addr i = j+k ∧
      dist (a (j+k)) (a (j+k+1)) ≤ T.step i :=
    fun k v => h _ (by omega) (by have m := Finset.mem_range.mp v;omega)
  choose! f hf g using w
  have t : InjOn f (↑(Finset.range n) : Set ℕ) := by
    intro x hx y hy e
    exact Nat.add_left_cancel ((hf x hx).symm.trans ((congrArg addr e).trans (hf y hy)))
  let E := (Finset.range n).image f
  let m := E.sup id+1
  have u : E ⊆ Finset.range m := by
    intro i hi
    exact Finset.mem_range.mpr (Nat.lt_succ_of_le (Finset.le_sup (f := id) hi))
  have v : E.sum T.step ≤ T.length :=
    (Finset.sum_le_sum_of_subset_of_nonneg u (fun i _ _ => T.step_nn i)).trans (T.total m)
  unfold E at v
  rw [Finset.sum_image t] at v
  have z := dist_le_range_sum_dist (fun k => a (j+k)) n
  simp only [Nat.add_zero,← Nat.add_assoc] at z
  exact p.not_ge ((z.trans (Finset.sum_le_sum g)).trans v)

end Cone

namespace Cone

def inside (S : Set A) (x : A) := ∀ b ∈ S, Commute x b

theorem rev (S : Set A) (B : Turn A) [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
    (p : ∀ x, inside S x → inside S (B.act x)) {x : A} (q : inside S x) :
    inside S (B.act.symm x) := by
  rw [back]
  intro b hb
  have u := p _ q
  exact (p _ u b hb).sub_left (((u b hb).sub_left (q b hb)).smul_left _)

theorem inert (S : Set A) (B : Turn A) [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
    (p : inside S B.z) (x : A) (hx : inside S x) : inside S (B.act x) := by
  intro b hb
  have e : B.act b = b := by rw [Turn.compute]; exact Turn.fixes _ (p _ hb).symm
  have y := (hx _ hb).map B.act
  rwa [e] at y

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- Operational locality at a link. If a formerly interior observable
develops a detectable exterior commutator, there must be a causal path
across that link during the contact. Only the forward readout is tested. -/
structure Relay {u : ℝ} (C : Chart A u) [Nontrivial A] [PartialOrder A]
    [StarOrderedRing A] (X : Type*) [NormedAddCommGroup X] [NormedSpace ℝ X] where
  site : ℕ → X
  outside : ℕ → Set A
  menu : Dense {x : A | ∃ j, ∀ n ≥ j, inside (outside n) x}
  left : ∀ i n, C.address i < n → inside (outside n) (C.inlet i).turn.z
  right : ∀ i n, n < C.address i → (C.inlet i).turn.z ∈ outside n
  physical : ∀ i x, inside (outside (C.address i)) x →
    ¬ inside (outside (C.address i)) (C.wire.gate i x) →
    crosses C.T i (site (C.address i)) (site (C.address i+1))

end Cone

namespace Cone
open Route
variable {u : ℝ} {C : Chart A u} [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
namespace Relay
variable (N : Relay C X)

def blocked (n : ℕ) := ∀ i, C.address i = n →
  C.T.step i < dist (N.site n) (N.site (n+1))

theorem cone {j b : ℕ} (h : C.T.length < dist (N.site j) (N.site (j+b))) :
    ∃ n, j ≤ n ∧ n < j+b ∧ N.blocked n := cut _ C.address _ h

def spaced := ∀ K : Set X, IsCompact K → (N.site ⁻¹' K).Finite

def separates := ∀ j, ∃ n, j ≤ n ∧ N.blocked n

theorem barrier [ProperSpace X] (discrete : N.spaced) : N.separates := by
  intro j
  obtain ⟨k,b⟩ := (discrete _ (isCompact_closedBall (N.site j) C.T.length)).bddAbove
  have h : C.T.length < dist (N.site j) (N.site (j+(k+1))) := by
    by_contra! e
    have p := b (show j+(k+1) ∈ N.site ⁻¹' Metric.closedBall (N.site j) C.T.length
      from Metric.mem_closedBall.mpr (by rwa [dist_comm]))
    omega
  obtain ⟨n,r,_,w⟩ := N.cone h
  exact ⟨n,r,w⟩

theorem one {n : ℕ} (h : N.blocked n) (i : ℕ) (x : A)
    (p : inside (N.outside n) x) :
    inside (N.outside n) (C.wire.gate i x) := by
  rcases lt_trichotomy (C.address i) n with l|r|w
  · exact inert _ (C.inlet i).turn (N.left _ _ l) x p
  · subst n
    by_contra e
    exact (h i rfl).not_ge (time (N.physical i x p e))
  · have q : C.wire.gate i x = x := by
      change (C.inlet i).turn.act x = _
      rw [Turn.compute]
      exact Turn.fixes _ (p _ (N.right i n w))
    rwa [q]

theorem stay {n : ℕ} (h : N.blocked n) (w : List ℕ) {x : A}
    (p : inside (N.outside n) x) :
    inside (N.outside n) (run C.wire.gate w x) ∧
    inside (N.outside n) ((run C.wire.gate w).symm x) := by
  induction w generalizing x with
  | nil => exact ⟨p,p⟩
  | cons i w ih =>
    have y : inside (N.outside n) ((C.wire.gate i).symm x) :=
      rev _ (C.inlet i).turn (N.one h i) p
    exact ⟨N.one h i _ (ih p).1,(ih y).2⟩

end Relay
end Cone

namespace Cone
open Route
variable {u : ℝ} {C : Chart A u} [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
namespace Relay
variable (N : Relay C X)

theorem equality {n m : ℕ} (h : N.blocked n) (l : n < m)
    (w : List ℕ) {x : A} (p : inside (N.outside n) x) :
    run C.wire.gate w x = run (C.wire.first m) w x ∧
    (run C.wire.gate w).symm x = (run (C.wire.first m) w).symm x := by
  induction w generalizing x with
  | nil => exact ⟨rfl,rfl⟩
  | cons i w ih =>
    have e {a : A} (s : inside (N.outside n) a) :
        C.wire.gate i a = C.wire.first m i a ∧
        (C.wire.gate i).symm a = (C.wire.first m i).symm a := by
      rw [Wire.first]
      split
      · exact ⟨rfl,rfl⟩
      · rename_i k
        have g : n < C.address i := l.trans_le (le_of_not_gt k)
        have q : C.wire.gate i a = a := by
          change (C.inlet i).turn.act a = _
          rw [Turn.compute]
          exact Turn.fixes _ (s _ (N.right _ _ g))
        exact ⟨q,(congrArg (C.wire.gate i).symm q).symm.trans
          (StarAlgEquiv.symm_apply_apply _ _)⟩
    have a : inside (N.outside n) ((C.wire.gate i).symm x) :=
      rev _ (C.inlet i).turn (N.one h i) p
    constructor
    · rw [cons,cons,(e (N.stay h w p).1).1,(ih p).1]
    · change (run C.wire.gate w).symm ((C.wire.gate i).symm x) =
        (run (C.wire.first m) w).symm ((C.wire.first m i).symm x)
      rw [(ih a).2,(e p).2]

theorem precise {j b : ℕ} (h : C.T.length < dist (N.site j) (N.site (j+b)))
    (w : List ℕ) {x : A} (g : ∀ n ≥ j, inside (N.outside n) x) :
    run C.wire.gate w x = run (C.wire.first (j+b)) w x ∧
    (run C.wire.gate w).symm x = (run (C.wire.first (j+b)) w).symm x := by
  obtain ⟨n,a,d,k⟩ := N.cone h
  exact N.equality k d w (g n a)

end Relay
end Cone

namespace Cone
open Route
variable {u : ℝ} {C : Chart A u} [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
namespace Relay
variable (N : Relay C X)

variable (bound : N.separates) (hu : 0 < u) (h : C.silent)
include bound hu h

theorem direct (x : A) :
    CauchySeq (fun l => run C.wire.gate (steps l) x) := by
  refine dense_extension (fun l => run C.wire.gate (steps l)) N.menu ?_ x
  rintro y ⟨j,g⟩
  obtain ⟨n,r,p⟩ := bound j
  have a : (fun l => run C.wire.gate (steps l) y) =
      (fun l => run (C.wire.first (n+1)) (steps l) y) :=
    funext (fun l => (N.equality p (Nat.lt_succ_self _) _ (g n r)).1)
  rw [a]
  exact tuned_regular (C.finite hu h _) _

theorem reverse (x : A) :
    CauchySeq (fun l => (run C.wire.gate (steps l)).symm x) := by
  refine dense_extension (fun l => (run C.wire.gate (steps l)).symm) N.menu ?_ x
  rintro y ⟨j,g⟩
  obtain ⟨n,r,p⟩ := bound j
  have a : (fun l => (run C.wire.gate (steps l)).symm y) =
      (fun l => (run (C.wire.first (n+1)) (steps l)).symm y) :=
    funext (fun l => (N.equality p (Nat.lt_succ_self _) _ (g n r)).2)
  rw [a]
  exact tuned_regular (tuned_back (C.finite hu h _)) _

def experiment : Approx A := ⟨fun l => run C.wire.gate (steps l),N.direct bound hu h⟩

theorem history :
    let F := N.experiment bound hu h
    Function.Bijective F.pull ∧ determines F.pull ∧ F.preserved := by
  intro F
  have k : Function.Bijective F.pull := Propagation.recovery F (N.reverse bound hu h)
  have t : F.preserved := ClosedChannel.value _ k
  exact ⟨k,F.faithful t,t⟩

end Relay
end Cone

namespace Cone
open Route
variable {u : ℝ} {C : Chart A u} [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
namespace Relay
variable (N : Relay C X)

variable (bound : N.separates) (hu : 0 < u) (h : C.silent)
include bound hu h

def transport : Auto A := Propagation.equiv _ (N.history bound hu h).1

theorem forward (x : A) :
    Tendsto (fun l => run C.wire.gate (steps l) x) atTop (𝓝 (N.transport bound hu h x)) :=
  (N.experiment bound hu h).point x

/-- The clock and the spatial cutoff may be removed at arbitrary
relative speeds. For a localized readout the spatial error eventually
vanishes uniformly in the number and order of contacts. -/
theorem joint {a b : ℕ → ℕ} (ha : Tendsto a atTop atTop) (hb : Tendsto b atTop atTop)
    (x : A) :
    let F := fun l => run (C.wire.first (b l)) (steps (a l))
    Tendsto (fun l => F l x) atTop (𝓝 (N.transport bound hu h x)) ∧
    Tendsto (fun l => (F l).symm x) atTop (𝓝 ((N.transport bound hu h).symm x)) := by
  intro F
  have both (z : A) : Tendsto (fun l => F l z) atTop (𝓝 (N.transport bound hu h z)) := by
    apply Metric.tendsto_nhds.mpr
    intro ε he
    obtain ⟨y,⟨j,g⟩,s⟩ := N.menu.exists_dist_lt z (show 0 < ε/3 by positivity)
    obtain ⟨n,r,p⟩ := bound j
    filter_upwards [tendsto_atTop.mp hb (n+1),
      Metric.tendsto_nhds.mp ((N.forward bound hu h y).comp ha) (ε/3) (by positivity)] with l e w
    change dist (run C.wire.gate (steps (a l)) y) _ < _ at w
    rw [(N.equality p e _ (g n r)).1] at w
    refine (dist_triangle4 _ (F l y) (N.transport bound hu h y) _).trans_lt ?_
    rw [(StarAlgEquiv.isometry _).dist_eq,(StarAlgEquiv.isometry _).dist_eq,dist_comm y z]
    change dist (F l y) _ < _ at w
    linarith
  exact ⟨both x,reverse_limit _ _ both x⟩

end Relay
end Cone

namespace Chart
variable {u : ℝ} (C : Chart A u)

def spent (l n : ℕ) :=
  ∑ i ∈ Finset.range l, if n = C.address i then C.T.step i else 0

theorem more (l n : ℕ) : C.spent (l+1) n = C.spent l n +
    if n = C.address l then C.T.step l else 0 := by rw [spent,spent,Finset.sum_range_succ]

theorem nonneg (l n : ℕ) : 0 ≤ C.spent l n :=
  Finset.sum_nonneg (fun i _ => by split;exact C.T.step_nn _;exact le_rfl)

theorem mono (n : ℕ) : Monotone (fun l => C.spent l n) := by
  apply monotone_nat_of_le_succ
  intro i
  rw [more,le_add_iff_nonneg_right]
  split
  · exact C.T.step_nn _
  · exact le_rfl

theorem allocation (l : ℕ) (E : Finset ℕ) :
    ∑ n ∈ E, C.spent l n ≤ C.T.length := by
  simp only [spent]
  rw [Finset.sum_comm]
  refine (Finset.sum_le_sum (fun i _ => ?_)).trans (C.T.total l)
  simp only [Finset.sum_ite_eq']
  split
  · exact le_rfl
  · exact C.T.step_nn _

def share (n : ℕ) := ⨆ l, C.spent l n

theorem shares (n : ℕ) : Tendsto (fun l => C.spent l n) atTop (𝓝 (C.share n)) := by
  apply tendsto_atTop_ciSup (C.mono n)
  exact ⟨C.T.length,by rintro _ ⟨l,rfl⟩;simpa using C.allocation l {n}⟩

theorem under (l n : ℕ) : C.spent l n ≤ C.share n :=
  ge_of_tendsto (C.shares n) (by
    filter_upwards [eventually_ge_atTop l] with k h
    exact C.mono n h)

theorem portion (i : ℕ) : C.T.step i ≤ C.share (C.address i) := by
  refine le_trans ?_ (C.under (i+1) _)
  rw [more,if_pos rfl]
  exact le_add_of_nonneg_left (C.nonneg _ _)

theorem disjoint (E : Finset ℕ) : E.sum C.share ≤ C.T.length :=
  le_of_tendsto' (tendsto_finset_sum _ (fun n _ => C.shares n)) (fun l => C.allocation l E)

end Chart

namespace Chart
variable {u : ℝ} (C : Chart A u)
variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
variable (hu : 0 < u) (h : C.silent)
include hu h

theorem single (n l : ℕ) :
    C.wire.toll (steps l) n ≤ (2/u)*C.profile.W n*C.share n := by
  have p := C.profile.pos n
  refine le_trans (b := (2/u)*C.profile.W n*C.spent l n) ?_
    (mul_le_mul_of_nonneg_left (C.under l n) (by positivity))
  induction l with
  | zero => simp [Wire.toll,steps,spent]
  | succ l ih =>
    rw [more,mul_add]
    simp only [Wire.toll,next_step,List.map_append,List.sum_append,List.map_singleton,
      List.sum_singleton] at ih ⊢
    refine add_le_add ih ?_
    change (if n = C.address l then _ else _) ≤ _
    split
    · rename_i eq
      subst n
      exact C.allowance hu h _
    · rw [mul_zero]

theorem preimage (F : Approx A)
    {x : A} (n : ℕ) (m : ℝ) (e : ∀ l, dist ((F.model l).symm x)
      ((Route.run (C.wire.first n) (steps l)).symm x) ≤ m) :
    ∃ y, (star x = x → star y = y) ∧ dist x (F.pull y) ≤ m := by
  obtain ⟨y,hy⟩ := cauchySeq_tendsto_of_complete
    (tuned_regular (tuned_back (C.finite hu h n)) x)
  refine ⟨y,fun hx => tendsto_nhds_unique hy.star
    (by simpa only [← map_star,hx] using hy),?_⟩
  let f (l : ℕ) := Route.run (C.wire.first n) (steps l)
  have t : Tendsto (fun l => F.model l ((f l).symm x)) atTop (𝓝 (F.result y)) := by
    refine (F.point y).congr_dist ?_
    simp only [(StarAlgEquiv.isometry _).dist_eq]
    simpa only [dist_self] using (tendsto_const_nhds (x := y)).dist hy
  refine le_of_tendsto' ((tendsto_const_nhds (x := x)).dist t) (fun l => ?_)
  change dist x (F.model l ((f l).symm x)) ≤ _
  rw [← (StarAlgEquiv.isometry (F.model l).symm).dist_eq,
    StarAlgEquiv.symm_apply_apply]
  exact e l

end Chart

namespace Chart
variable {u : ℝ} (C : Chart A u)
variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
variable (hu : 0 < u) (h : C.silent)
include hu h
variable (F : Approx A) (link : ∀ l, F.model l = Route.run C.wire.gate (steps l))
  {x : A} (sa : star x = x) {s t : State A} (same : agree F.pull s t)

include same sa in
theorem contrast (n : ℕ) (m : ℝ) (e : ∀ l, dist ((F.model l).symm x)
    ((Route.run (C.wire.first n) (steps l)).symm x) ≤ m) :
    |s.ev x - t.ev x| ≤ 2*m := by
  obtain ⟨y,a,w⟩ := C.preimage hu h F n m e
  have p := same ⟨y,a sa⟩
  change s.ev (F.pull y) = t.ev (F.pull y) at p
  have b : star (F.pull y) = F.pull y := by rw [← map_star,a sa]
  have r := Scores.mean s b sa
  have q := Scores.mean t b sa
  rw [dist_comm] at r q
  exact abs_le.mpr ⟨by linarith [Scores.mean t sa b],by linarith [Scores.mean s sa b]⟩

include same sa link in
theorem minimum {j n : ℕ} (near : C.wire.near j x) (o : j ≤ n) :
    |s.ev x-t.ev x| * u / (4 * ‖x‖) * C.profile.delay n ≤ C.share n := by
  have a : |s.ev x-t.ev x| ≤ 2 * ((2/u)*C.profile.W n*C.share n*‖x‖) :=
    C.contrast hu h F sa same n _ (fun l => by
      rw [link]
      exact (C.wire.reverse_barrier near o (steps l)).trans
        (mul_le_mul_of_nonneg_right (C.single hu h n l) (norm_nonneg _)))
  by_cases b : x = 0
  · rw [b,norm_zero,mul_zero,div_zero,zero_mul]
    exact (C.nonneg 0 _).trans (C.under 0 _)
  have d := C.profile.pos n
  have k : 0 < ‖x‖ := norm_pos_iff.mpr b
  rw [Profile.delay]
  field_simp at a ⊢
  linarith

end Chart

namespace Cone
open Route
variable {u : ℝ} {C : Chart A u} [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
namespace Relay
variable (N : Relay C X)


def gap (i : ℕ) := dist (N.site i) (N.site (i+1))

theorem fits {n : ℕ} (h : ¬N.blocked n) : N.gap n ≤ C.share n := by
  unfold blocked at h
  push Not at h
  obtain ⟨i,rfl,p⟩ := h
  exact p.trans (C.portion i)

omit [Nontrivial A] [PartialOrder A] [StarOrderedRing A] in
theorem allotted {f : ℕ → ℝ} {j : ℕ}
    (p : ∀ n, 0 ≤ f n) (a : ∀ n ≥ j, f n ≤ C.share n) :
    Summable f ∧ ∑' k, f (k+j) ≤ C.T.length := by
  have b (m : ℕ) : ∑ k ∈ Finset.range m, f (k+j) ≤ C.T.length := by
    have u := C.disjoint ((Finset.range m).image (fun k => k+j))
    rw [Finset.sum_image (by
      intro x _ y _ h
      exact Nat.add_right_cancel h)] at u
    exact (Finset.sum_le_sum (fun k _ => a (k+j) (Nat.le_add_left _ _))).trans u
  have t : Summable (fun k => f (k+j)) :=
    summable_of_sum_range_le (fun k => p _) b
  exact ⟨(summable_nat_add_iff j).mp t,t.tsum_le_of_sum_range_le b⟩

theorem accumulation (h : ¬ N.separates) :
    Summable N.gap ∧ CauchySeq N.site := by
  unfold separates at h
  push Not at h
  obtain ⟨j,h⟩ := h
  have w := (allotted (f := N.gap) (j := j) (fun _ => dist_nonneg)
    (fun _ p => N.fits (h _ p))).1
  exact ⟨w,cauchySeq_of_summable_dist w⟩

theorem long (e : ¬ Summable N.gap) : N.separates :=
  Classical.byContradiction fun h => e (N.accumulation h).1

theorem folded (e : ¬ CauchySeq N.site) : N.separates :=
  Classical.byContradiction fun h => e (N.accumulation h).2

theorem localize {j : ℕ} {x : A} (p : inside (N.outside j) x) :
    C.wire.near (j+1) x := by
  intro i h
  change (C.inlet i).turn.act x = _
  rw [Turn.compute]
  exact Turn.fixes _ (p _ (N.right _ _ h))

end Relay
end Cone

namespace Cone
open Route
variable {u : ℝ} {C : Chart A u} [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
namespace Relay
variable (N : Relay C X)

variable (hu : 0 < u) (h : C.silent)
variable (F : Approx A) (link : ∀ l, F.model l = Route.run C.wire.gate (steps l))
  {x : A} (sa : star x = x) {s t : State A} (same : agree F.pull s t)
  {j : ℕ} (ix : ∀ n ≥ j, inside (N.outside n) x)
  (e : s.ev x ≠ t.ev x)
include hu h link sa same ix e

theorem forced (n : ℕ) (d : j ≤ n) : ¬ N.blocked n := by
  intro z
  have w : |s.ev x-t.ev x| ≤ 2*0 :=
    C.contrast hu h F sa same (n+1) 0 (fun l => by
      rw [link,(N.equality z (Nat.lt_succ_self n) _ (ix n d)).2,dist_self])
  exact (abs_pos.mpr (sub_ne_zero.mpr e)).not_ge (by linarith)

/-- A single erased contrast pays BOTH delays, with the same clock.
The stronger of the two costs can be different at every link. -/
theorem price :
    let r := |s.ev x-t.ev x| * u / (4*‖x‖)
    let f := fun n => max (N.gap n) (r*C.profile.delay n)
    Summable f ∧ ∑' k, f (k+(j+1)) ≤ C.T.length := by
  intro r f
  apply allotted (C := C) (fun n => le_trans dist_nonneg (le_max_left _ _))
  intro n d
  exact max_le (N.fits (N.forced hu h F link sa same ix e n (by omega)))
    (C.minimum hu h F link sa same (N.localize (ix _ le_rfl)) d)

end Relay
end Cone

namespace Cone
open Route
variable {u : ℝ} {C : Chart A u} [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
namespace Relay
variable (N : Relay C X)


variable (hu : 0 < u) (h : C.silent)
include N hu h

/-- Global necessary conditions at any failed limit, even when the
distinguishing probe is not strictly localized. -/
theorem loss (F : Approx A) (link : ∀ l, F.model l = run C.wire.gate (steps l))
    (bad : ¬determines F.pull) :
    Summable N.gap ∧ CauchySeq N.site ∧ Summable C.profile.delay ∧
      ∀ c : ℝ, 0 < c → ∀ᶠ n : ℕ in atTop, c*(n:ℝ)^2 < (Finset.range n).sum C.profile.W := by
  have a : ¬N.separates := by
    intro z
    have b : F.pull = (N.experiment z hu h).pull := by
      ext x
      change F.result x = (N.experiment z hu h).result x
      apply tendsto_nhds_unique (F.point _)
      simp only [link]
      exact (N.experiment z hu h).point x
    exact bad (b.symm ▸ (N.history z hu h).2.1)
  exact ⟨(N.accumulation a).1,(N.accumulation a).2,C.consequence hu h F link bad⟩

end Relay

/-- It suffices to test the quadratic causal inequality along the
path, with the optical-coordinate comparison of spatial metric to lapse. -/
theorem lorentz {T : Ticks} {i : ℕ} {a b : X}
    (f d : ℝ → X) (m N : ℝ → ℝ)
    (p : f (T.stamp i) = a) (q : f (T.stamp (i+1)) = b)
    (e : ∀ t ∈ Icc (T.stamp i) (T.stamp (i+1)),
      HasDerivWithinAt f (d t) (Icc (T.stamp i) (T.stamp (i+1))) t ∧
      0 < N t ∧ N t ≤ m t ∧ -(N t)^2 + (m t)^2*‖d t‖^2 ≤ 0) : crosses T i a b := by
  refine ⟨f,d,m,N,p,q,fun t h => ?_⟩
  obtain ⟨w,r,l,y⟩ := e t h
  refine ⟨w,r,l,?_⟩
  by_contra! u
  nlinarith [mul_pos (sub_pos.mpr u) (add_pos (r.trans u) r)]

end Cone

namespace Cone

theorem straight {T : Ticks} {i : ℕ} {a b : ℝ} (h : dist a b ≤ T.step i) :
    crosses T i a b := by
  by_cases k : T.step i = 0
  · have q := dist_eq_zero.mp (le_antisymm (h.trans_eq k) dist_nonneg)
    subst b
    exact ⟨fun _ => a,fun _ => 0,fun _ => 1,fun _ => 1,rfl,rfl,
      fun t _ => ⟨(hasDerivAt_const t a).hasDerivWithinAt,one_pos,le_rfl,by simp⟩⟩
  have p : 0 < T.step i := lt_of_le_of_ne (T.step_nn i) (Ne.symm k)
  let v := (b-a) / T.step i
  have m : ‖v‖ ≤ 1 := by
    rw [dist_comm,dist_eq_norm] at h
    unfold v
    rwa [norm_div,Real.norm_of_nonneg p.le,div_le_iff₀ p,one_mul]
  refine ⟨fun t => a+(t-T.stamp i)*v,fun _ => v,fun _ => 1,fun _ => 1,by simp,?_,?_⟩
  · change a+T.step i*((b-a)/T.step i) = _
    field_simp
    ring
  · intro t _
    refine ⟨?_,one_pos,le_rfl,by simpa only [one_mul] using m⟩
    simpa using ((((hasDerivAt_id' t).sub_const (T.stamp i)).mul_const v).const_add a).hasDerivWithinAt
      (s := Icc (T.stamp i) (T.stamp (i+1)))

end Cone

end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Profile.estimate
#print axioms SymmetryOrder.Controller.Profile.growth
#print axioms SymmetryOrder.Controller.Profile.recurrent
#print axioms SymmetryOrder.Controller.Profile.finite
#print axioms SymmetryOrder.Controller.Line.necessary
#print axioms SymmetryOrder.Controller.Ticks.stamp_mem
#print axioms SymmetryOrder.Controller.Ticks.positive
#print axioms SymmetryOrder.Controller.Ticks.maximum
#print axioms SymmetryOrder.Controller.Ticks.step_nn
#print axioms SymmetryOrder.Controller.Ticks.total
#print axioms SymmetryOrder.Controller.Chart.normal
#print axioms SymmetryOrder.Controller.Chart.factor
#print axioms SymmetryOrder.Controller.Chart.full_gate
#print axioms SymmetryOrder.Controller.Chart.probes
#print axioms SymmetryOrder.Controller.Chart.local_bound
#print axioms SymmetryOrder.Controller.Chart.allowance
#print axioms SymmetryOrder.Controller.Chart.budget
#print axioms SymmetryOrder.Controller.Chart.finite
#print axioms SymmetryOrder.Controller.Chart.history
#print axioms SymmetryOrder.Controller.Chart.consequence
#print axioms SymmetryOrder.Controller.Cone.reverse
#print axioms SymmetryOrder.Controller.Cone.sum
#print axioms SymmetryOrder.Controller.Cone.unit
#print axioms SymmetryOrder.Controller.Cone.back
#print axioms SymmetryOrder.Controller.Cone.time
#print axioms SymmetryOrder.Controller.Cone.cut
#print axioms SymmetryOrder.Controller.Cone.rev
#print axioms SymmetryOrder.Controller.Cone.inert
#print axioms SymmetryOrder.Controller.Cone.Relay.cone
#print axioms SymmetryOrder.Controller.Cone.Relay.barrier
#print axioms SymmetryOrder.Controller.Cone.Relay.one
#print axioms SymmetryOrder.Controller.Cone.Relay.stay
#print axioms SymmetryOrder.Controller.Cone.Relay.equality
#print axioms SymmetryOrder.Controller.Cone.Relay.precise
#print axioms SymmetryOrder.Controller.Cone.Relay.direct
#print axioms SymmetryOrder.Controller.Cone.Relay.reverse
#print axioms SymmetryOrder.Controller.Cone.Relay.history
#print axioms SymmetryOrder.Controller.Cone.Relay.forward
#print axioms SymmetryOrder.Controller.Cone.Relay.joint
#print axioms SymmetryOrder.Controller.Chart.more
#print axioms SymmetryOrder.Controller.Chart.nonneg
#print axioms SymmetryOrder.Controller.Chart.mono
#print axioms SymmetryOrder.Controller.Chart.allocation
#print axioms SymmetryOrder.Controller.Chart.shares
#print axioms SymmetryOrder.Controller.Chart.under
#print axioms SymmetryOrder.Controller.Chart.portion
#print axioms SymmetryOrder.Controller.Chart.disjoint
#print axioms SymmetryOrder.Controller.Chart.single
#print axioms SymmetryOrder.Controller.Chart.preimage
#print axioms SymmetryOrder.Controller.Chart.contrast
#print axioms SymmetryOrder.Controller.Chart.minimum
#print axioms SymmetryOrder.Controller.Cone.Relay.fits
#print axioms SymmetryOrder.Controller.Cone.Relay.allotted
#print axioms SymmetryOrder.Controller.Cone.Relay.accumulation
#print axioms SymmetryOrder.Controller.Cone.Relay.long
#print axioms SymmetryOrder.Controller.Cone.Relay.folded
#print axioms SymmetryOrder.Controller.Cone.Relay.localize
#print axioms SymmetryOrder.Controller.Cone.Relay.forced
#print axioms SymmetryOrder.Controller.Cone.Relay.price
#print axioms SymmetryOrder.Controller.Cone.Relay.loss
#print axioms SymmetryOrder.Controller.Cone.lorentz
#print axioms SymmetryOrder.Controller.Cone.straight
