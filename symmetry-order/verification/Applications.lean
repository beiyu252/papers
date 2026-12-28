import SymmetryOrder

open Filter Real SymmetryOrder SymmetryOrder.Radial
open scoped Topology ENNReal

set_option autoImplicit false

/-!
# Applying the public results

Run from the formal directory with
  lake env lean -DwarningAsError=true ../Applications.lean
This file imports the completed library as a reader would. These application
tests are separate from the library module and declaration counts.
-/

namespace ApplicationCheck

variable {G : ℝ} {T : Type*} (S : T → EinsteinInput G) (t₀ : T)
open EinsteinInput

/-- Instantiate the hypotheses using only fixed spatial lengths,
a bounded scaled tail and one nonzero observation. -/
theorem fixed_report (s₀ : ℝ) (hs : 0 < s₀)
    (fixed : ∀ t x, 0 < x → (S t).g.r x ^ 2 = (S t₀).g.r x ^ 2)
    (bounded : Cluster.tailBound (S t₀).sum)
    (visible : (S t₀).sum s₀ ≠ 0) :
    ∃! M : ℝ, 0 < M ∧ ∀ t,
        (S t).reports M ∧ (S t).energy = ENNReal.ofReal M ∧
        (S t).inertia ≠ ∞ ∧ (S t).binding ≠ ∞ ∧
        M = (S t).inertia.toReal - (S t).binding.toReal ∧
        Tendsto (fun s => (3/(2*√2*π^2*G))*(s*((S t).sum s).toReal)) atTop (𝓝 M) := by
  have law := static_law S t₀ fixed
  obtain ⟨_,_,_,pos,_,account⟩ := gravitational_energy S t₀ law
  obtain ⟨M,⟨hpos,reported⟩,single⟩ := (pos s₀ hs).mpr ⟨bounded,visible⟩
  refine ⟨M,⟨hpos,?_⟩,?_⟩
  · intro t
    obtain ⟨_,he,_,hi,hb,hm,hl⟩ := account t M (reported t)
    exact ⟨reported t,he,hi,hb,hm,hl⟩
  · rintro x ⟨hx,rx⟩
    exact single x ⟨hx,fun t => (rx t).1⟩

/-- Independently test both directions of the sparse criterion. -/
theorem equal_iff_gap (A B : EinsteinInput G) (a b : ℝ) (ha : A.reports a) (hb : B.reports b)
    {s : ℕ → ℝ} (hs : Tendsto s atTop atTop) :
    a = b ↔ Tendsto (A.gap B s) atTop (𝓝 0) := by
  obtain ⟨hh,hl⟩ := A.exact_gap B ha hb hs
  constructor
  · intro h
    simpa only [h,sub_self,abs_zero,zero_div,ENNReal.ofReal_zero] using hl
  · intro h
    have he := A.sample_agreement B hs h hh
    obtain ⟨ha0,ea⟩ := (A.station_value _).mp ha
    obtain ⟨hb0,eb⟩ := (B.station_value _).mp hb
    exact (ENNReal.ofReal_eq_ofReal_iff ha0 hb0).mp (ea.symm.trans (he.trans eb))

/-- A uniform bound on the unscaled signal cannot replace the tail bound
in the first test, even with positive density and fixed spatial geometry.
This uses the same type of metric input and the same reporting predicate. -/
theorem no_uniform_rule (hg : 0 < G) :
    ¬ (∀ F : ℝ → EinsteinInput G,
        (∀ t x, 0 < x → (F t).g.r x ^ 2 = (F 0).g.r x ^ 2) →
        conserved F 0 →
        (∀ t x, 0 < x → 0 < (F t).ρ x) →
        (∃ B : ℝ≥0∞, B < ∞ ∧ ∀ t s, 0 < s → (F t).sum s ≤ B) →
        ∃ M : ℝ, ∀ t, (F t).reports M) := by
  intro every
  have hu : (0 : ℝ) < 1 := by norm_num
  let A := (LogStar.centralProfile hu hg).clock
  obtain ⟨_,hc,hp,hb,_,hn⟩ := LogStar.infinite_metric hu hg
  obtain ⟨M,hM⟩ := every A.sample (fun _ _ _ => rfl) hc hp hb
  exact (hn 0).2.2 ⟨M,hM 0⟩

/-- Compare independent preparations with a common dimensionless
profile. Only the reference preparation needs a real report. -/
theorem family_scale (a : T → ℝ) (ha : ∀ t, 0 < a t)
    {M : ℝ} (hm : (S t₀).reports M) (hp : 0 < M)
    (shape : ∀ t, (S t).similarTail (S t₀) (a t / a t₀)) :
    (∀ t, (S t).reports (a t / a t₀ * M)) ∧
    (∀ t, (∀ᶠ s in atTop, (S t).sum s = (S t₀).sum s) → a t = a t₀) := by
  refine ⟨fun t => report_scales _ _ (div_pos (ha t) (ha t₀)) (shape t) hm,?_⟩
  intro t agree
  have eq := scale_rigid _ _ (div_pos (ha t) (ha t₀)) (shape t) agree hp hm
  exact (div_eq_one_iff_eq (ha t₀).ne').mp eq

/-- The two expanding examples rule out a single function that returns
quasi-local mass from radius and spatial signals. -/
theorem no_sphere_rule {L : ℝ} (hg : 0 < G) (hl : 0 < L) :
    ¬ ∃ F : ℝ → (ℝ → ℝ≥0∞) → (ℝ → ℝ≥0∞) → ℝ,
      let answer := fun a => F a (Friedmann.S a) (Friedmann.O a)
      let d := Friedmann.dust L (π/2)
      let r := Friedmann.light L (π/6)
      answer d = Friedmann.mass G d (Friedmann.dustV L (π/2)) (π/2) ∧
      answer r = Friedmann.mass G r (Friedmann.lightV L (π/6)) (π/2) := by
  rintro ⟨F,hd,hr⟩
  obtain ⟨eq,_,_,_,_,_,_,_,he,hp⟩ := Friedmann.same_radius hg hl
  rw [he,← eq,hd] at hr
  linarith

/-- At a specified radial end the same finite value at two times
is equivalent to zero net integrated boundary term in the limit.
No limit of a time derivative is assumed. -/
theorem end_conservation {g : Frame.Separated} {r u θ s M : ℝ} {p j : ℝ → ℝ → ℝ}
    (hg : 0 < G) (hs : 0 < s) (he : ∀ᶠ x in atTop, g.onSlab G p j r u θ x)
    (hM : Tendsto (LocalRecovery.measured g G r θ s) atTop (𝓝 M)) :
    Tendsto (LocalRecovery.measured g G u θ s) atTop (𝓝 M) ↔
      Tendsto (g.integrated p j r u) atTop (𝓝 0) := by
  simpa only [sub_self] using LocalRecovery.balance hg hs he hM M

/-- Existence at a second time is equivalent to matching squared
speeds. A value at the second time is not supplied as input. -/
theorem finite_iff_speed {a f : ℝ → ℝ} {r u M : ℝ} (hg : 0 < G)
    (hf : Tendsto f atTop atTop) (hr : 0 < a r) (hu : 0 < a u)
    (hM : Tendsto ((DilationEnd.metric a f).mass G r) atTop (𝓝 M)) :
    (∃ E, Tendsto ((DilationEnd.metric a f).mass G u) atTop (𝓝 E)) ↔
      (deriv a u)^2 = (deriv a r)^2 := by
  constructor
  · rintro ⟨E,hE⟩
    exact ((DilationEnd.scale_iff hg hf hr hu hM E).mp hE).1
  · intro eq
    exact ⟨a u/a r*M,(DilationEnd.scale_iff hg hf hr hu hM _).mpr ⟨eq,rfl⟩⟩

open DilationEnd Frame Frame.Axis

/-- No assumed simultaneous satisfiability of the hypotheses.
An actual moving end satisfies both null tests and the finite
neighbourhood condition. The general sign theorem applies to it. -/
theorem moving_zero (hg : 0 < G) {t : ℝ} (ht : 0 < t) :
    let g := Example.g 0
    deriv (id : ℝ → ℝ) t = 1 ∧ Tendsto (g.mass G t) atTop (𝓝 0) ∧
    ∀ᶠ x in atTop, g.Regular t x (π/2) ∧
      0 ≤ g.einstein t x (π/2) time time + g.einstein t x (π/2) ray ray ∧
      0 ≤ g.einstein t x (π/2) time time + g.einstein t x (π/2) pol pol ∧
      g.mass G t x = 0 ∧ ∀ i j, g.einstein t x (π/2) i j = 0 := by
  have hs : sin (π/2) ≠ 0 := by simp
  obtain ⟨hf,hm,hr⟩ := Example.family 0 hg ht hs
  have hn := hr.mono (fun _ h => h.2.2.1.mpr le_rfl)
  have hk := hr.mono (fun _ h => h.2.2.2.mpr le_rfl)
  have hfin : ∀ᶠ u in 𝓝 t, 0 < id u ∧ ∃ m : ℝ,
      Tendsto ((Example.g 0).mass G u) atTop (𝓝 m) := by
    filter_upwards [lt_mem_nhds ht] with u hu
    exact ⟨hu,_,Example.limit 0 G hu⟩
  have hz := vanishing hg hf hfin hm (hr.mono fun _ h => h.1) hn hk
  rw [hz.1] at hm
  refine ⟨by simp,hm,?_⟩
  filter_upwards [hr,hn,hk] with _ hx h₁ h₂
  obtain ⟨hM,hE⟩ := Example.vacuum hx.1
  exact ⟨hx.1,h₁,h₂,hM G,hE⟩

/-- A positive and changing finite limit on an end is attainable
when the radial inequality fails. This is an exterior example. -/
theorem moving_positive (hg : 0 < G) {t u : ℝ} (ht : 0 < t) (hu : t < u) :
    let g := Example.g 1
    ∃ M E : ℝ, 0 < M ∧ M < E ∧ Tendsto (g.mass G t) atTop (𝓝 M) ∧
      Tendsto (g.mass G u) atTop (𝓝 E) ∧
      ∀ᶠ x in atTop, g.Regular t x (π/2) ∧
        g.einstein t x (π/2) time time + g.einstein t x (π/2) ray ray < 0 ∧
        0 ≤ g.einstein t x (π/2) time time + g.einstein t x (π/2) pol pol := by
  obtain ⟨_,hm,hr⟩ := Example.family 1 hg ht (by simp : sin (π/2) ≠ 0)
  refine ⟨_,_,?_,?_,hm,Example.limit 1 G (ht.trans hu),?_⟩
  · positivity
  · exact div_lt_div_of_pos_right (mul_lt_mul_of_pos_left hu (by norm_num)) hg
  filter_upwards [hr] with _ h
  exact ⟨h.1,lt_of_not_ge (fun he => (not_le.mpr one_pos) (h.2.2.1.mp he)),
    h.2.2.2.mpr zero_le_one⟩

/-- The new tests use two optimizations, not an assigned mass,
as the input to the conditional gravitational implication. -/
theorem predictive_report (h : sameTrials S t₀)
    (bounded : Cluster.tailBound (S t₀).sum) :
    ∃! M : ℝ, ∀ t, (S t).reports M ∧
      M = (S t).inertia.toReal - (S t).binding.toReal := by
  obtain ⟨_,hf,_,hm⟩ := information_energy S t₀ (predict S t₀ h)
  obtain ⟨M,he,hu⟩ := hf.mpr bounded
  exact ⟨M,fun t => ⟨he t,hm t _ (he t)⟩,fun z hz => hu z fun t => (hz t).1⟩

theorem bounded_but_infinite (hg : 0 < G) :
    ∃ A : ℝ → EinsteinInput G, sameTotals A 0 ∧
      (∀ t s x, 0 < s → 0 < x → (A t).experiment s x < 1/2) ∧
      ∀ t, (A t).energy = ∞ := by
  obtain ⟨h,hr,_,_,he⟩ := infinite_prediction one_pos hg
  exact ⟨(LogStar.centralProfile one_pos hg).clock.sample,h,hr,fun t => (he t).1⟩

theorem new_probes {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    {E : Kraus.Mat ι → Kraus.Mat ι} (hc : Kraus.CPTP E)
    {p : ι → ℝ} (hp : Probe.Prob p) (hi : Function.Injective p)
    (test : Prediction.MatrixStates.probes p E) :
    Kraus.conjugation E ∧ ∀ X, Prediction.MatrixStates.unchanged E X := by
  obtain ⟨h,h'⟩ := Prediction.MatrixStates.criterion hc hp hi
  exact ⟨h.mp test,h'.mp (h.mp test)⟩

theorem surface_fixed {X V : Type*} [MeasurableSpace X] [AddCommGroup V] [Module ℝ V]
    (C : ℝ → Surface.Collar X V) (h : ∀ x, (C x).fixed)
    {u t M : ℝ} (hM : Tendsto (fun x => (C x).read G u) atTop (𝓝 M)) :
    Tendsto (fun x => (C x).read G t) atTop (𝓝 M) := by
  have he := (Surface.family C G t u id h).2
  change (fun x => (C x).read G t) = (fun x => (C x).read G u) at he
  rw [he]
  exact hM

theorem changing_whole (hg : 0 < G) :
    let E := fun t => ProperRound.variation (ScalarCycle.model.mass G t)
    E π - E 0 = 1/(128*G) ∧
    ¬ ∃ F : ℝ → ℝ, ∀ t, E t = F (ScalarCycle.a t) := by
  refine ⟨ScalarCycle.variation_gap hg,?_⟩
  rintro ⟨F,h⟩
  have ht : ∀ _ _ : ℝ, () = () := fun _ _ => rfl
  exact ScalarCycle.whole_failure hg (tag := fun _ => ()) ht (fun x _ => x)
    ⟨fun p => F p.2,h⟩

theorem cap_band {ι : Type*} [Fintype ι] (b : Kinetic.Gas ι)
    {a : ℝ → ℝ} {r t : ℝ} (hg : 0 < G) (hr : b.source a G r)
    (ht : b.source a G t) (hc : b.stable r t) (ha : a r ≤ a t) :
    let E := fun u => ProperRound.variation ((ProperRound.metric a).mass G u)
    a r/a t * E r ≤ E t ∧ E t ≤ E r ∧ (a r = a t → E r = E t) :=
  (ProperRound.gas b hg hr ht hc ha).2.2

theorem pressure_choice (W : Closed.World) :
    W.model ∧ 0 < W.mix 0 ∧ W.mix 0 < W.mix W.a :=
  ⟨W.static_choice.1,W.static_choice.2.2.2⟩

section RateApplications

open Rate

variable {A B : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    (p q : Prediction.State A) (j : ℝ → B →⋆ₐ[ℝ] A)

theorem universal_test (t : ℝ) :
    Test.law (j t) ↔ ∀ p : Prediction.State A, Test.complete p (j t) :=
  Test.iff_all (j t)

theorem weak_states (t : ℝ) (H : selfAdjoint A) (h : Test.meanZero p H)
    (law : Test.law (j t)) : Tendsto (Test.loss p h (j t)) (𝓝[≠] 0) (𝓝 0) :=
  (Test.iff_weak (j t)).mp law p H h

variable {X V : Type*} [MeasurableSpace X] [AddCommGroup V] [Module ℝ V]
    {ι W : Type*} [LinearOrder ι] {r z : ℝ}
    (full : ∀ t, Test.complete (Test.pool p q) (j t))
    (C : W → ι → Option (Rate.Directions.Rods X V)) (J : Set ι)
    (F : W → ι → ℝ → Rate.Directions.Rule)
    (hp : 0 < Rate.reference (detector p q j r) z)
    (cal : ∀ w i a, C w i = some a → ∀ t,
      Rate.Directions.Tests G (a.screen t).R (F w i t))

include full hp cal in
theorem first_principles (loc : ∀ w i a, C w i = some a → a.Local)
    (fix : ∀ w i a, C w i = some a → a.room.fixed) (t u : ℝ) :
    Rate.Directions.low (Rate.Directions.actual C F t) J =
    Rate.Directions.low (Rate.Directions.actual C F u) J :=
  (Rate.whole p q j full C J F hp cal loc fix t u).2.2

include full hp cal in
theorem moving_profile (t u : ℝ) :
    Rate.Directions.low (Rate.Directions.actual C F t) J ≤
    Rate.Directions.low (Rate.Directions.actual C F u) J +
      ⨆ w, Rate.total (Rate.Directions.delta C F G t u w) J :=
  (Rate.moving p q j full C J F hp cal t u).2.1

theorem spin_controls :
    let P := observe (Spin.basisState 0) (Spin.basisState 1)
    let ω := Prediction.MatrixStates.white (Fin 2)
    remainder P (jordan Spin.x) 1 = 0 ∧ reading ω 1 P Spin.x 1 = 1/4 := by
  obtain ⟨_,_,a,_,b⟩ := Spin.example_spin 1
  exact ⟨a,b.trans (by norm_num)⟩

theorem sweep_dependence (w : ℝ) (hw : 64 ≤ w) :
    Ripple.budget 1 0 < Ripple.budget 1 w := Ripple.distinct one_pos hw

theorem shear_test {ε : ℝ} (h : Shape.small ε) (hg : 0 < G) :
    Shape.X ε 0 = Shape.X ε π ∧ Shape.speed ε 0 = Shape.speed ε π ∧
    0 < Shape.finiteValue G ε 0 - Shape.finiteValue G ε π := by
  obtain ⟨_,_,a,_,_,_,b,_,_,_,_,d,_⟩ :=
    Shape.counterexample hg h (tag := fun _ => ()) (fun _ _ => rfl)
  have hh := h.1
  exact ⟨a,b,d.symm ▸ (by positivity : 0 < 8*ε^2/G)⟩

theorem shear_fields {ε x : ℝ} (h : Shape.small ε) (hx : 0 < sin x) (t θ : ℝ) :
    Shape.euler ε t x θ = 0 ∧
    Warp.strict (Shape.density ε t x) (Shape.j ε t x) (Shape.firstP ε t x)
      (Shape.secondP ε t x) :=
  ⟨Shape.material_equation h hx t θ,(Shape.regular_source h t x).1⟩

end RateApplications

section PhysicalTests

open Rate
variable {A B : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    (p q : Prediction.State A) (j : ℝ → B →⋆ₐ[ℝ] A)
    (u : ∀ t, Tomography.determines (j t)) (d : Tomography.distinguish p q)
    (r z : ℝ) {ι W : Type*} [LinearOrder ι]

include po so

theorem history_test (t : ℝ) : Test.law (j t) ↔ Tomography.determines (j t) :=
  Tomography.cstar_iff _

theorem worst_pair (x : selfAdjoint A) (t : ℝ) {δ : ℝ} (h : 0 < δ)
    (ho : Tomography.obstruction (j t) x δ) :
    ∃ p q : Prediction.State A, Tomography.agree (j t) p q ∧ p.ev x - q.ev x = 2*δ :=
  (Tomography.minimax (j t) x δ Tomography.cstar h).1.mp ho

include u d

theorem derived_reference : 0 < Rate.reference (detector p q j r) z :=
  Tomography.anchor p q j u d r z

include r z in
theorem identified_total {X V : Type*} [MeasurableSpace X] [AddCommGroup V] [Module ℝ V]
    (C : W → ι → Option (Rate.Directions.Rods X V)) (S : Set ι)
    (F : W → ι → ℝ → Rate.Directions.Rule)
    (cal : ∀ w i a, C w i = some a → ∀ t, Rate.Directions.Tests G (a.screen t).R (F w i t))
    (loc : ∀ w i a, C w i = some a → a.Local)
    (fix : ∀ w i a, C w i = some a → a.room.fixed) (t v : ℝ) :
    Rate.Directions.low (Rate.Directions.actual C F t) S =
    Rate.Directions.low (Rate.Directions.actual C F v) S :=
  (Tomography.stationary p q j u d r z C S F cal loc fix t v).2.2.2.2

theorem spatial_response {X : Type*} [MeasurableSpace X] (t G : ℝ)
    {a : ℝ} (ha : 0 < a) (v : ℝ)
    (C : W → ι → Option (Stretch.Template X)) (S : Set ι) :
    let i := Rate.reference (detector p q j r) z
    let g := (detector p q j t).even
    Rate.Directions.low (Stretch.fill C (fun b => (b.screen ha v).measured G i g)) S =
      ENNReal.ofReal a * Stretch.reduced (Stretch.fill C (fun b => b.rest G))
        (Stretch.fill C (fun b => b.inertia G)) S (v^2) :=
  (Stretch.spatial p q j u d r z t G ha v C S).2.2

theorem quantum_response {D : Type*} [Ring D] [StarRing D] [Algebra ℝ D] [StarModule ℝ D]
    (t G : ℝ) {a : ℝ} (ha : 0 < a) (v : ℝ)
    (ω : Prediction.State D) {l : ℝ} (hl : l ≠ 0)
    (C : W → ι → Option (Stretch.Quantum D)) (S : Set ι)
    (hw : ∀ w n b, C w n = some b → 0 < weight ω b.filter) :
    let i := Rate.reference (detector p q j r) z
    let U := detector p q j t
    let m := fun b : Stretch.Quantum D => QShape.decoder G i l
      (QShape.data ω (b.patch a v) U l)
    Rate.Directions.low (Stretch.fill C m) S =
      ENNReal.ofReal a * Stretch.reduced (Stretch.fill C (fun b => b.rest ω G))
        (Stretch.fill C (fun b => b.inertia ω G)) S (v^2) :=
  (Stretch.quantum p q j u d r z t G ha v ω hl C S hw).2.2

end PhysicalTests

section Limits

open Rate

theorem exceptional_rate {A B : ℕ → ℕ → ℝ} {w : ℕ} {p q : ℝ}
    (hs : Rate.total (B w) Set.univ = ∞)
    (hp : Rate.total (Stretch.affine A B p w) Set.univ < ∞)
    (hq : Rate.total (Stretch.affine A B q w) Set.univ < ∞) : p = q :=
  Stretch.exceptional hs hp hq

theorem filter_order :
    weight Spin.biased ((Spin.x:Spin.M)*Spin.B) - weight Spin.biased (Spin.B*Spin.x) = 4 := by
  rw [Spin.witness.2.1,Spin.witness.2.2.1]
  norm_num

end Limits

section MinimizedSweeps

open Rate Rate.Shape Rate.Shape.Lens

variable {ε : ℝ} {Y L : Type*} [MeasurableSpace L] (family : Scans Y L ε)

theorem arc_area {z b : ℝ} (data : Ripple.sampled z b) :
    4*z*(1-z) ≤ b :=
  Ripple.sampled_bound data

theorem separation_of_visits (hg : 0 < G) (e : small ε) :
    ε^2/(4*G) ≤ (family.E G 1).toReal - (family.E G (-1)).toReal :=
  (family.separated hg e).2.2

theorem no_volume_forecast (hg : 0 < G) (e : small ε)
    (tag : ℝ → ℝ) (hc : ∀ t u, tag t = tag u) :
    ¬ ∃ F, (family.E G 1).toReal = Scans.forecast tag F ε 0 ∧
      (family.E G (-1)).toReal = Scans.forecast tag F ε π :=
  family.no_rule hg e tag hc

theorem measured_minima {A B : Type*} [CStarAlgebra A] [PartialOrder A] [StarOrderedRing A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    (p q : Prediction.State A) (j : ℝ → B →⋆ₐ[ℝ] A)
    (u : ∀ t, Tomography.determines (j t)) (h : Tomography.distinguish p q)
    (r z : ℝ) (hg : 0 < G) (e : small ε) :
    let i := reference (Rate.detector p q j r) z
    family.received i (Rate.detector p q j π).even G (-1) <
      family.received i (Rate.detector p q j 0).even G 1 :=
  (family.gap_from_gains p q j u h r z hg e).2.2.2.2.1

end MinimizedSweeps

section SharpTests

open Rate Rate.Shape Rate.Shape.Sharp

variable {Y L : Type*} [MeasurableSpace L] {w : Sharp.Rates}
    {b : ℝ} {μ : MeasureTheory.Measure L} [MeasureTheory.IsProbabilityMeasure μ]

theorem moment_equality (t : Sampling μ 1) (m : ℕ) :
    (∫ x, t.f x * t.height x ^ m ∂μ) = 0 := by
  have h := t.even m
  simpa using h

theorem equal_split (t : Sampling μ 1) :
    (1+t.bias w)/2 = 1/2 := by
  have h : t.bias w = 0 := by simpa using t.bias_bound w
  rw [h,add_zero]

theorem compare_cut {s : Lens.Leaf L} (h : Chart w s) (hs : s.volume = 1/2) :
    1 ≤ Sharp.mass w s 1 1 :=
  w.sizes.1.trans (by simpa using (separator h hs one_pos).1)

theorem shear_cost (F : Sharp.Family Y L) (d : F.Axes) (c : F.smooth w)
    {ρ : ℝ} (hr : 0 < ρ) (hg : 0 < G) :
    F.E w (ρ/(2*G)) (-1) ≤ F.E w (ρ/(2*G)) 1 := by
  obtain ⟨p,q⟩ := Sharp.Family.exact_pair d w (by positivity : 0 < ρ/(2*G)) c
  have h : w.reverse ≤ w.target := by linarith [w.sign_gap,sq_nonneg w.s]
  rw [p,q]
  exact ENNReal.ofReal_le_ofReal (by gcongr)

theorem sharper_visit {ε : ℝ} (u : Lens.Scans Y L ε) (e : small ε)
    (d : (marked u).Axes) (c : (marked u).smooth (visitRates e)) (hg : 0 < G) :
    (u.E G 1).toReal - (u.E G (-1)).toReal = 3*ε^2/(5*G) :=
  optimized_gap e u d c hg

theorem fixed_information {ε : ℝ} (u : Lens.Scans Y L ε) (e : small ε)
    (d : (marked u).Axes) (c : (marked u).smooth (visitRates e)) (hg : 0 < G)
    (predict : ℝ → (ℝ → ℝ) → (ℝ → ℝ) → ℝ → ℝ → (ℝ → ℝ → ℝ) → ℝ) :
    let g := Lens.Scans.forecast (fun _ => 1) predict ε
    3*ε^2/(10*G) ≤ max |(u.E G 1).toReal - g 0| |(u.E G (-1)).toReal - g π| :=
  (Sharp.minimax e u d c hg (tag := fun _ => 1) (fun _ _ => rfl) predict).1

theorem measured_round {A B : Type*} [CStarAlgebra A] [PartialOrder A] [StarOrderedRing A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    (m n : Prediction.State A) (j : ℝ → B →⋆ₐ[ℝ] A)
    (u : ∀ t, Tomography.determines (j t)) (h : Tomography.distinguish m n)
    (F : Sharp.Family Y L) (d : F.Axes) (c : F.smooth w) (hg : 0 < G)
    {P : Type} [Motion P] (p : P) (t : ℝ) (ha : 0 < scale p t) (hf : f p t = 0)
    (hv : speed p t = -w.v) (hs : anisotropy p t = w.s) :
    let i := reference (Rate.detector m n j 0) 1
    let s := (Rate.detector m n j t).even
    value F p G t = Sharp.report (scale p t) G i
      (s (probe p t (π/2) (1/3))) (s (probe p t (π/2) 0)) :=
  (physical p w m n j u h F d c hg ha hf (τ := -1) (k := -1)
    (by norm_num) (by rwa [neg_one_mul]) (Or.inr rfl) (by simpa using hs) 0 1).2.2.2.2

theorem fails_at_a_rod (z : Rod) (F : Sharp.Family Y L) (d : F.Axes)
    (c : ∀ u, F.smooth u) (hg : 0 < G) (read : ℝ → ℝ) :
    ∃ r ∈ Set.Icc (0:ℝ) 1, 0 < z.worst F G (fun t => read (probe z t (π/2) r)) := by
  obtain ⟨r,hr,he⟩ := every_rod z.orientation
  obtain ⟨_,_,_,a,b⟩ := z.obstruction F (fun _ => ()) (fun _ _ _ => read)
    d c hg he (fun _ _ => rfl)
  exact ⟨r,hr,a.trans_le b⟩

theorem best_angle (z : Rod) (F : Sharp.Family Y L) (d : F.Axes)
    (c : ∀ u, F.smooth u) (hg : 0 < G) (h : z.L = 3/40) :
    ∃ read : ℝ → ℝ, z.worst F G (fun t => read (probe z t (π/2) (37/120))) = z.threshold G :=
  z.attains F d c hg (by rw [coefficient,sin_pi_div_two,h]; norm_num) h

theorem mixed_signals {v p u q : ℝ} (a : Stability.band v p) (b : Stability.band u q)
    (h : v ≤ p) (k : q ≤ u) :
    |inferred v p-inferred u q| ≤ 41/18*Stability.error v p u q :=
  Stability.mixed a b h k

theorem no_smaller_constant {C : ℝ} (c : C < 41/18) :
    ∃ v p u q, Stability.band v p ∧ Stability.band u q ∧
      C*Stability.error v p u q < |inferred v p-inferred u q| := by
  have a := mt (Stability.optimal C).mp c.not_ge
  push Not at a
  exact a

theorem gain_stability {v p u q : ℝ} (h : Stability.band v p) (k : Stability.band u q) :
    |inferred v p-inferred u q| ≤
      23/10*max |Stability.ratio v-Stability.ratio u| |Stability.ratio p-Stability.ratio q| :=
  (Stability.normalized h k).trans (mul_le_mul_of_nonneg_right (by norm_num)
    ((abs_nonneg _).trans (le_max_left _ _)))

end SharpTests

section DirectionalTests

open Directional Directional.Response
open scoped Interval

theorem bounded_contacts : Recovers (linear 3) :=
  (all_orders (linear_ok (by norm_num : (0:ℝ) < 3))).mpr
    (divergent (linear_ok (by norm_num)) (by norm_num) (C := 3) (fun _ => le_rfl))

theorem geometric_cascade : ¬ Recovers (fun n => (2:ℝ)^n) := by
  have r : Rates (fun n => (2:ℝ)^n) :=
    ⟨fun n => by positivity,fun _ _ h => pow_le_pow_right₀ (by norm_num) h⟩
  apply mt (all_orders r).mp
  apply not_not.mpr
  have he : Response.step (fun n => (2:ℝ)^n) = fun n => (1/4:ℝ)*(1/2:ℝ)^n := by
    funext n
    rw [Response.step,div_pow,one_pow]
    ring
  rw [he]
  exact (summable_geometric_of_lt_one (by norm_num) (by norm_num : (1/2:ℝ) < 1)).mul_left _

theorem one_bit {d : ℕ → Unit → ℝ → ℝ} (e : Estimate [[0,1/4]] (linear 1) d)
    (h : Bound d (1/16) 0) : |d 0 () (1/4)| ≤ 1/2 := by
  have b := resolution (linear_ok one_pos) one_pos (fun _ => le_rfl) e
    (Set.Subset.refl _) 1 2 (by decide) (by norm_num [level]; exact h) (by norm_num)
  simpa [level] using b 0 ()

theorem delayed_branch : Branch.ricci 0 1 = Branch.stress 0 1 ∧
    Branch.past 0 0 = Branch.past 0 1 ∧ Branch.past 1 0 ≠ Branch.past 1 1 := by
  have h := Branch.isolated_pair (le_refl (0:ℝ)) one_pos 0 0 0 0
  exact ⟨(h.1 1).1,Branch.identical le_rfl zero_le_one,Branch.later one_pos⟩

variable {D : Type*} [AddCommGroup D] [Module ℝ D]

theorem trace_free_record (P : Rate.Experiment D) :
    let K := Axes.pack (1:ℝ) (-1) 0 0 0 0
    Axes.theta K = 0 ∧ Axes.S P K 0 = 15*P.I/19 ∧ Axes.O P K 0 = 4*P.I/19 := by
  dsimp only
  rw [(Axes.shear_gain _ _).1,(Axes.shear_gain _ _).2]
  norm_num [Axes.frobenius,Axes.theta,Axes.shear]
  constructor <;> ring

theorem six_settings (P : Rate.Experiment D) (a : Fin 5 → Axes.Six ℝ) :
    ∃ K H, K ≠ H ∧ Axes.S P K 0 = Axes.S P H 0 ∧ ∀ j, Axes.O P K (a j) = Axes.O P H (a j) := by
  obtain ⟨K,H,h,e,f⟩ := Axes.necessary P (by decide : 5 < 6) 0 a
  exact ⟨K,H,h,congrArg Prod.fst e,fun j => congrArg Prod.snd (f j)⟩

theorem without_reference (K : Axes.Six ℝ) :
    let y := Axes.signal (1/4) (Axes.read K)
    Axes.reconstruct (Axes.contrast 3 y) y = K :=
  (Axes.independent (by norm_num : (0:ℝ) < 1/4) K 3).2

theorem error_one_tenth :
    ∃ x y, Axes.Close (Axes.dist x) (Axes.dist y) (1/10) ∧
      Axes.frobenius (Axes.form (Axes.dist x) - Axes.form (Axes.dist y)) = 9/8 := by
  have e := Axes.saturation (1/10) (by norm_num)
  norm_num at e
  exact e

theorem oblique_projector (p q r : ℝ) :
    Axes.ray (Axes.cof (Axes.pack (2:ℝ) (-3) 4 0 0 0)) p q r =
      -12*p^2 + 8*q^2 - 6*r^2 := by
  rw [Axes.principal]
  ring

end DirectionalTests

section FilteredTests

open Directional Directional.Filtered Rate Prediction

theorem same_filter (w : Fin 2 → Axes.Six ℝ) :
    ∃ K H : Axes.Six (selfAdjoint Spin.M),
      (∀ c, second Pauli.state 1 (shift (Axes.read K) c) =
        second Pauli.state 1 (shift (Axes.read H) c)) ∧
      (∀ i, Twin.lin (w i) (Axes.read K) = Twin.lin (w i) (Axes.read H)) ∧
      QShape.diagonal Pauli.state 1 (plane K) ≠ QShape.diagonal Pauli.state 1 (plane H) := by
  obtain ⟨K,H,e,h,m⟩ := Twin.obstruction w
  exact ⟨K,H,e,h,m.ne'⟩

theorem band_example (u : ℝ) :
    (∃ K, Twin.compatible 4 K ∧ QShape.diagonal Pauli.state 1 (plane K) = u) ↔
    -15 ≤ u ∧ u ≤ 9 := by
  rw [Twin.exact_range]
  norm_num

theorem no_precision (f : (Axes.Six ℝ → ℝ) → ℝ) :
    ∃ K, Twin.compatible 4 K ∧ 12 ≤
      |QShape.diagonal Pauli.state 1 (plane K) -
        f (fun c => second Pauli.state 1 (shift (Axes.read K) c))| := by
  have h := Twin.minimax (by norm_num : (0:ℝ) ≤ 4) f
  norm_num at h
  exact h

theorem worst_filter {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    (ω : State A) (b : A) (K : Axes.Six (selfAdjoint A))
    (h : second ω b (Axes.read K) ≤ 4) :
    |QShape.diagonal ω b (plane K) - (-3/4)*second ω b (Axes.read K)| ≤ 12 :=
  (Filtered.radius ω b K).trans (by linarith)

end FilteredTests

section GeometryTests

open Directional Directional.Berger
open Directional.Berger.Matter
open Set

theorem vacuum_ratio_nine :
    Taub.input 3 = Taub.input (-1/3) ∧ Taub.E 1 3 = 9*Taub.E 1 (-1/3) := by
  have h : (3:ℝ) ≠ 0 := by norm_num
  exact ⟨Taub.collapse h,by have e := Taub.ratio h 1; norm_num at e ⊢; exact e⟩

theorem no_tenfold_bound (f : (ℝ × (ℝ → ℝ)) → ℝ) :
    ∃ r, Taub.Realized r ∧ (Taub.E 1 r > 10*f (Taub.input r) ∨
        f (Taub.input r) > 10*Taub.E 1 r) :=
  Taub.no_factor one_pos (by norm_num) f

theorem static_two_scans :
    let a := fun _ : ℝ => (1:ℝ)
    Rate.total ((ProperRound.metric a).mass 1 0) (Icc 0 π) <
      Rate.total (Hopf.curve (Hopf.point 1 1 1 0 0)) (Icc 0 π) :=
  (Hopf.two_totals (t := 0) (a := fun _ => 1) one_pos one_pos 0 (by simp)).2.1

theorem shear_source_is_zero (w h l y : ℝ) :
    drive h h y l w = -h*w := by
  simp [drive]

theorem no_vacuum_rest (v : Matter.Path) {Λ : ℝ}
    (h : v.Physical 1 Λ 0 0) (a' : deriv v.U 0 = 0) (b' : deriv v.V 0 = 0)
    (a : v.U 0 = 0) (b : v.V 0 = 0) : False := by
  have e := h.geometry
  have rel : H v.b 0 * v.y 0 = 2*(1/v.a 0)^2 := by
    have ha := h.ah
    have hb := h.bh
    unfold H Matter.Path.y Y Hopf.twist
    field_simp
  simp only [a,b,D,a',b',zero_div] at e
  have k := (static_sources rel e).1
  have hp : 0 < v.y 0 := by
    have ha := h.ah
    have hb := h.bh
    unfold Matter.Path.y Y Hopf.twist
    positivity
  exact (by positivity : 0 < 2 * v.y 0^2).ne k

theorem nonstationary_source :
    0 < deriv (Standing.path 2 1 0).E 0 ∧
      Standing.lambda 2 1 = 7/16 ∧ (Standing.path 2 1 0).dust (7/16) 0 = 1/8 := by
  have h : (0:ℝ) < 2 := by norm_num
  have z : (1:ℝ) ≤ 2 := by norm_num
  have e : Standing.lambda 2 1 = 7/16 := by norm_num [Standing.lambda,Hopf.twist]
  have k := Standing.density h one_pos z 0 0
  rw [e] at k
  exact ⟨(Standing.moving h one_pos z 0 (by norm_num)).1,e,by norm_num [Hopf.twist] at k; exact k⟩

theorem static_finite (s t : (univ : Set ℝ)) :
    let M := Standing.lab (by norm_num : (0:ℝ) < 2) one_pos (by norm_num)
    let T := M.sample.totalRead Standing.left Standing.right s 0 0 1 false
    T t = T s ∧ 0 < T t ∧ T t < ⊤ := by
  have h := (Standing.realized (by norm_num : (0:ℝ) < 2) one_pos
    (by norm_num) one_pos s t).2.2.2.2
  exact ⟨h.1,h.2.2⟩

theorem finite_cusp :
    Taub.cross 1 ≠ 0 ∧
      ¬ DifferentiableAt ℝ (fun u => Hopf.energy 1 (Taub.a 1 u) (Taub.b 1 1 u)
        (Taub.U 1 1 u) (Taub.V 1 1 u)) 1 := by
  have h := Taub.crossing one_pos
  exact ⟨by rw [h.2.1]; norm_num,h.2.2.2.2⟩

theorem single_radius (s : ℝ) :
    Function.Injective (Outer.now (by norm_num : (0:ℝ)<2) one_pos s) :=
  Outer.separates _ _ _

theorem same_saved_sum (s t : ℝ) :
    let ha : (0:ℝ)<2 := by norm_num
    let M := Outer.view ha one_pos
    let i := M.base Standing.left Standing.right s 0 0
    let P := M.instrument Standing.left Standing.right t
    0 < i ∧ (∀ K c, Axes.S P K c + Axes.O P K c = i) ∧
    Outer.result P 1 i (Outer.scene ha one_pos t false) = ENNReal.ofReal (1/8) ∧
    Outer.result P 1 i (Outer.scene ha one_pos t true) = ⊤ := by
  have ha : (0:ℝ)<2 := by norm_num
  have h := (Outer.compare ha one_pos Standing.left Standing.right s t Standing.distinct).2.2
  exact ⟨h.1,h.2.1,by simpa only [show (2:ℝ)/(16*1)=1/8 by norm_num] using h.2.2.2.2.1,h.2.2.2.2.2.1⟩

open Filter

open scoped Topology in
theorem no_interval {a b u v n : ℝ → ℝ} {t : ℝ}
    (vac : ∀ᶠ s in 𝓝 t, At a b u v (n s) 0 s) :
    ¬ ∀ᶠ s in 𝓝 t, Output.reading 1 a b u v s = Output.reading 1 a b u v t :=
  Output.no_plateau one_pos vac

theorem zero_shear_power (y u Λ L W : ℝ) :
    Output.power y u u Λ L W = u*(Λ-W) := by
  simp [Output.power]

theorem constancy_from_readings {J : Set ℝ} (M : Laboratory Bool J) (s : J) :
    let E := M.sample.totalRead Standing.left Standing.right s 0 0 1 true
    let v := M.path true
    (∀ t u, E t = E u) ↔
      ∀ t ∈ J, Output.power (v.y t) (v.U t) (v.V t) M.Λ (M.L true t) (v.light t) = 0 :=
  (M.power_test Standing.left Standing.right s 0 0 true Standing.distinct one_pos).2.2

theorem radius_blind :
    Trace.inverseRadius (29/16) (-357/32) (11463/128) = 1 := by
  have h : Trace.Fits (29/16) (-357/32) (11463/128) (9/16) := by norm_num [Trace.Fits]
  rw [Trace.inverseRadius,Trace.selects h]
  norm_num

theorem third_reading :
    Trace.rates 1 (29/16) (-357/32) (-94879/128) = (2,-7/4) ∧
    Trace.rates 1 (29/16) (-357/32) (-158879/128) = (-1/2,13/4) := by
  norm_num [Trace.rates,Trace.meanRead,Trace.shearRead,Trace.bias,Trace.shearSq,Trace.meanSq,
    Trace.t1,Trace.t2,Trace.t3,Trace.b1,Trace.b2,Trace.even3]

theorem temporal_factor :
    ∃ (r : ℝ) (J : Set ℝ) (M : Ensemble Bool J) (h : Taub.matched M r),
      Taub.comparison M ⟨0,h.2.1⟩ 1 1000 := by
  obtain ⟨r,J,M,h,_,e⟩ := Taub.optimal one_pos 1000
  exact ⟨r,J,M,h,e⟩

end GeometryTests

section TriaxialTests

open Kasner Directional MeasureTheory

theorem three_scalars {X : Type*} [AddCommGroup X] [Module ℝ X]
    (P : Rate.Experiment X) (hp : 0 < P.I) (K : Axes.Six ℝ) :
    Spectrum.recover P.I (Spectrum.report P K) 0 = -(Axes.mat K).det := by
  rw [Spectrum.characteristic P hp (fun k c => (Axes.formula P k c).2.2)]
  norm_num [Matrix.det_neg]

theorem orientation_at_two {X : Type*} [AddCommGroup X] [Module ℝ X]
    (P : Rate.Experiment X) :
    ∃ K L, Spectrum.report P K = Spectrum.report P L ∧
      Axes.sectional K = 4 ∧ Axes.sectional L = 0 := by
  obtain ⟨e,h,k⟩ := Spectrum.orientation P 2
  exact ⟨_,_,e,by norm_num at h; exact h,k⟩

theorem proper_scales {x : ℝ} (hx : 0 < x) :
    Kasner.scale (3/7) x * Kasner.scale (-(2/7)) x * Kasner.scale (6/7) x = x := by
  have e := (Kasner.powers Kasner.ref).volume hx
  norm_num [Kasner.powers,Kasner.ref,family,den] at e
  exact e

theorem graph_coverage (x : ℝ) (y : ℝ) (h : y ∈ Set.Icc 0 (2*π)) :
    ∃! v, v ∈ Set.Icc 0 (2*π) ∧ Graph.lift x v = y :=
  Graph.covers x y h

theorem endpoint_value (v : ℝ) :
    profile (Kasner.powers Kasner.ref) 1 v 0 = -6/49 := by
  rw [(Kasner.endpoint _ _ _).1]
  norm_num [Kasner.powers,Kasner.ref,family,den]

theorem vacuum_decay (P : Powers) :
    P.energy 1 7 < P.energy 1 2 :=
  P.decreasing one_pos (show 0 < (2:ℝ) by norm_num)
    (show 0 < (7:ℝ) by norm_num) (by norm_num)

theorem initial_power :
    Tendsto (fun x : ℝ => (Kasner.powers Kasner.ref).energy 1 x * x^((13:ℝ)/14)) (𝓝[>] 0)
      (𝓝 ((Kasner.powers Kasner.ref).factor 1 * (3/8))) := by
  have e := (Kasner.powers Kasner.ref).early_limit 1
  have a : (Kasner.powers Kasner.ref).decay = 13/14 := by
    norm_num [Powers.decay,Kasner.powers,Kasner.ref,family,den]
  have b : (4*(Kasner.powers Kasner.ref).r - (Kasner.powers Kasner.ref).p)/8 = 3/8 := by
    norm_num [Kasner.powers,Kasner.ref,family,den]
  rwa [a,b] at e

theorem hundredfold :
    100*(Kasner.powers (⟨1000, by norm_num⟩ : Sector)).energy 1 1 <
      (Kasner.powers Kasner.ref).energy 1 1 := by
  let u : Sector := ⟨1000,by norm_num⟩
  apply lt_trans _ (gap u one_pos)
  exact mul_lt_mul_of_pos_right (by norm_num [u]) ((Kasner.powers u).positive_energy one_pos one_pos)

theorem parallel_at_one (P : Powers) :
    ∃ L, FlatSweep.tested P 1 1 L ∧
      Rate.total (FlatSweep.mass P 1 L) (Set.Icc 0 (2*π)) = 0 := by
  obtain ⟨L,h⟩ := FlatSweep.available P 1 1
  exact ⟨L,h,FlatSweep.zero P 1 h⟩

variable (p q : Measure Sector) [IsProbabilityMeasure p] [IsProbabilityMeasure q]
    (h : p ≠ q)
include h

theorem every_time (u : Sector) :
    data p q u = data p q Kasner.ref := coincide p q h _ _

theorem one_more_signal (s t : Kasner.Time) (u : Sector) :
    predict t 1 1 (saved p q s) (signal p q 1 u t 1).1 1 3 = some ((Kasner.powers u).energy 1 3) :=
  forecast p q s t h one_pos one_pos u 1 3

theorem no_estimate (f : Observations → ℝ) :
    ∃ u : Sector, (Kasner.powers u).energy 1 1 > 100*f (data p q u) ∨
      f (data p q u) > 100*(Kasner.powers u).energy 1 1 :=
  Kasner.no_factor p q h one_pos (by norm_num) f

theorem precision_limit (s : Kasner.Time) {ε : ℝ} (he : 0 < ε) :
    ∃ u w : Sector, Noise.fits p q s ε u ∧ Noise.fits p q s ε w ∧
      100^2 * (Kasner.powers w).energy 1 1 < (Kasner.powers u).energy 1 1 := by
  obtain ⟨u,w,hu,hw,e,_⟩ :=
    Noise.indistinguishable p q s h he one_pos (show 0 < (100:ℝ) by norm_num)
  exact ⟨u,w,hu,hw,e⟩

theorem one_sample_bound (s : Kasner.Time) (u : Sector) (Y : Noise.Readings)
    (hy : Noise.consistent p q (1/100) u Y) :
    |(Kasner.powers u).energy 1 1 - Noise.estimate p q (1/100) 1 Y| ≤
      2 * common 1 * √(5 * (1/100) / saved p q s) :=
  Noise.upper p q s h one_pos u Y hy

theorem all_samples_lower (s : Kasner.Time) (a : Noise.Readings → ℝ) :
    ∃ u Y, Noise.consistent p q (saved p q s / 100) u Y ∧
      Noise.floorFactor 1 / 4 * √((saved p q s / 100)/(3*saved p q s)) <
      |(Kasner.powers u).energy 1 1-a Y| := by
  have hi := (transfer p q s s h).2.1
  exact Noise.unavoidable p q s h one_pos (by positivity) (by linarith) a

end TriaxialTests

section IntrinsicTests

open Intrinsic MeasureTheory
open Directional.Axes (Six)
open scoped InnerProductSpace

theorem all_orders {s : ℝ} (hs : s ≤ 0) : Delay.past 0 s = Delay.past 1 s :=
  Delay.same le_rfl zero_lt_one hs

theorem no_jet_forecast :
    ¬ ∃ f : Delay.Record 0 → ℝ, ∀ b ∈ ({0,1} : Set ℝ), f (Delay.past b 0) = Delay.rate b 1 :=
  Delay.prediction le_rfl zero_lt_one le_rfl _ (Delay.separates zero_lt_one).ne

theorem late_geometry : 108 < 3 * Delay.rate 0 1 ^ 2 := by
  have h := Delay.geometry (zero_lt_one : (0:ℝ) < 1)
  rw [(Delay.stopped le_rfl).1] at h
  linarith

theorem broken_reference (H K : Six ℝ) :
    let P := Rate.observe (Prediction.Point.atPoint (Delay.past 0 0)) (Prediction.Point.atPoint (Delay.past 1 0))
    let Q := Rate.observe (Prediction.Point.atPoint (Delay.past 0 1)) (Prediction.Point.atPoint (Delay.past 1 1))
    gain P H 0 = 0 ∧ gain Q K 0 = 1/2 :=
  Delay.measured le_rfl zero_lt_one le_rfl H K 0 0

variable {A : Type*} [AddCommGroup A] [Module ℝ A]
    (P : Rate.Experiment A) (h : 0 < P.I)

theorem arbitrary_bias (H C : Six ℝ) (b : ℝ) :
    gain P H (counter C b) = P.I := Intrinsic.sum P _ _

theorem minus_reflection :
    ∃ H K, H ≠ K ∧ Shift.observed P H (-1) = Shift.observed P K (-1) :=
  Shift.one_fails P _

include h in
theorem rank_one_recovered (x : ℝ) :
    let H := Intrinsic.diagonal x 0 0
    Directional.Axes.cof H = 0 ∧
    Shift.solve P.I (fun a => Intrinsic.sym P (Shift.move a H)) = H :=
  ⟨Shift.blind x,Shift.two P h (Intrinsic.sum P) _⟩

include h in
theorem chosen_bias (C H : Six ℝ) :
    screen P 1 7 P.I C H = Intrinsic.density 1 7 (gauss C H) :=
  Intrinsic.decode P h (Intrinsic.sum P) _ (by norm_num) C H

theorem meter_scale {k : ℝ} (hk : 0 ≤ k) :
    response k 0 4 = 2*response k 0 1 ↔ k = 0 := by
  have t := scale_free hk one_pos 0 (show (1:ℝ) < 2 by norm_num)
  norm_num at t
  exact t

theorem strict_bias : response 1 0 1 < response 0 0 1 :=
  drift le_rfl zero_lt_one zero_lt_one 0

theorem total_on_zero {X : Type*} [MeasurableSpace X] (μ : Measure X) :
    bulk μ (fun _ => ENNReal.ofReal (Intrinsic.density 1 0 (gauss 0 0))) = 0 :=
  Spherical.flat μ (valid μ) one_pos le_rfl

theorem two_cylinders :
    let f := fun k => bulk volume (fun _ : ℝ => ENNReal.ofReal (Spherical.lineCost 1 k 1))
    f 0 = ⊤ ∧ f 1 = ⊤ :=
  ⟨Spherical.divergent one_pos one_pos le_rfl (valid _),
    Spherical.divergent one_pos one_pos zero_le_one (valid _)⟩

theorem graph_shorter :
    Spherical.Leaves.total 1 1 1 (π/2) < Spherical.Leaves.total 1 1 1 0 :=
  (Spherical.Leaves.distinct one_pos one_pos zero_le_one).2.2

noncomputable def compactStar : Intrinsic.Star.Body :=
  ⟨1/2,1,by norm_num,one_pos,by norm_num⟩

theorem star_outer :
    Spherical.Jet.mass 1 8 0 (compactStar.outer 8) = 1/4 := by
  rw [compactStar.sphere_mass (by norm_num [compactStar])]
  norm_num [compactStar,Intrinsic.Star.Body.mass,Intrinsic.Star.Body.m]

theorem core_lower : 23/80 ≤ compactStar.core 1 := by
  have b := compactStar.bound one_pos
  norm_num [compactStar,Intrinsic.Star.Body.mass,Intrinsic.Star.Body.m] at b
  exact b

theorem no_added_energy (y : ℝ) (hy : 0 ≤ y) :
    compactStar.mass 1 < compactStar.core 1 + y :=
  compactStar.overcounts one_pos (le_add_of_nonneg_right hy)

theorem same_infinity (k : ℝ) (hk : 0 ≤ k) :
    Tails.finite (volume.restrict (Set.Ioi (1:ℝ))) (compactStar.vacuumCost 1 k) ↔ 0 < k :=
  compactStar.precise one_pos hk

theorem radial_reversal (R U q : ℝ) :
    Spherical.Jet.mass 1 R U (-q) = Spherical.Jet.mass 1 R U q := by
  rw [Spherical.Jet.mass,Spherical.Jet.mass,neg_sq]

theorem nonnegative_shell {w : ℝ → ℝ} (c : Continuous w) (p : ∀ x, 0 ≤ w x) :
    ¬ Spherical.matchedBalls w := by
  intro g
  linarith [Spherical.obstruction c g,p (-1)]

theorem cap_optimum (μ : Measure Balls.Cone.Sky) [IsFiniteMeasure μ]
    (h : Balls.Cone.roundSpace.error μ Balls.optimum) : μ = Balls.Cone.roundSpace.best :=
  (Balls.Cone.optimum_iff μ).mp h

theorem reject_quarter (μ : Measure Balls.Cone.Sky) [IsFiniteMeasure μ] :
    ¬ Balls.Cone.roundSpace.error μ (1/4) := by
  intro u
  have v := Balls.Cone.minimax.1 μ _ u
  rw [Balls.optimum,div_le_iff₀ (by positivity)] at v
  linarith [Real.pi_gt_three]

theorem new_vacuum (D : ℝ) (p : 0 < D) :
    Torus.mass 1 1 2 D ≤ Torus.mass 1 1 1 D / 2 := by
  have h := (Torus.comparison one_pos zero_le_one p one_pos
    (show (1:ℝ) < 2 by norm_num)).2.1
  linarith

theorem sharp_limit :
    Tendsto (fun x => Torus.Closure.radius 1 1 1 1 1 x / x) (𝓝[>] 0) (𝓝 (π^2/4)) := by
  have v := Torus.Closure.sensitivity 1 1 1 one_pos
  rwa [show (π^2*1/(2*1)) * ((1:ℝ)/1)^4/(2*1) = π^2/4 by ring] at v

theorem unbiased_radius :
    Torus.Closure.radius 1 0 1 1 1 (1/100) = π^2/2 * √(1/99) := by
  rw [Torus.Closure.zero_radius 1 1 1 (by norm_num)
    (by norm_num [Torus.Closure.ratio,Torus.Closure.cap])]
  norm_num

theorem actual_flat : ∃ x ∈ Set.Icc (0:ℝ) 1, Torus.Closure.strength x = 0 :=
  Torus.Closure.attained (by constructor <;> norm_num [Torus.Closure.cap])

theorem spin_signal :
    ¬ ∃ X : Rate.Spin.M, ∀ ω : Prediction.State Rate.Spin.M, ω.ev X = Operator.Spin.rms ω 1 :=
  Operator.Spin.impossible zero_le_one

theorem qubit_eighth (H c : Six ℝ) :
    gain (Rate.observe (Exchange.Flip.channel (Rate.Spin.basisState 0))
      (Exchange.Flip.channel (Rate.Spin.basisState 1))) H c = 1/8 :=
  (Exchange.Flip.reduced H c).2.1

variable {E I Z : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] [NormedAddCommGroup Z] [InnerProductSpace ℂ Z] [CompleteSpace Z]
    (W : Exchange.Dilation I E Z)

theorem ports_only : Exchange.Tests W.K ↔ W.Universal := W.criterion

theorem operator_check (h : Exchange.Tests W.K) (X : selfAdjoint (Exchange.Op E)) :
    ∃ Y : selfAdjoint (Exchange.Op E),
    W.view Y = X ∧ W.view ((Y:Exchange.Op E)*Y) = (X:Exchange.Op E)*X :=
  W.moments h X

theorem lost_quarter (u v : Exchange.Ray E) (i j : I)
    (h : 1/2 ≤ ‖⟪W.K i u,W.K j v⟫_ℂ‖) :
    (Rate.observe (W.output (Exchange.ray u)) (W.output (Exchange.ray v))).I ≤ 3/8 := by
  nlinarith [W.penalty u v i j]

theorem two_arms [Fintype I] (P : Exchange.Packet I (Exchange.Op E)) :
    P.Tested ↔ P.Orthogonal := P.intensities.trans P.diagnostic

theorem sharp_floor : Transfer.gap 2 = 3/2 ∧
    1/2 + Transfer.gap 2 = Transfer.boost 2 (1/2) := by
  constructor
  · norm_num [Transfer.gap]
  exact (Transfer.equality (by norm_num : (1:ℝ) < 2) (by norm_num)).mpr rfl

theorem floor_everywhere (z : ℝ) : z + 3/2 ≤ Transfer.boost 2 z := by
  rw [← sharp_floor.1]
  exact Transfer.uniform (by norm_num) _

theorem remote_flat_iff :
    (0 < Intrinsic.sym P 0 (counter 0 1) ∧
      screen P 1 1 (1/2) 0 0 = Intrinsic.density 1 1 (gauss 0 0)) ↔ P.I = 1/2 :=
  Transfer.faithful P 0 0 one_pos zero_le_one (by norm_num) (Rate.Experiment.bounds P).2

include h in
theorem no_finite_report (loss : P.I < 1/2) (C H : ℝ → Six ℝ) :
    Transfer.remote volume C H P 1 1 (1/2) = ⊤ :=
  Transfer.infinite volume C H P one_pos zero_le_one Real.volume_univ h loss

theorem flat_universal {X : Type*} [MeasurableSpace X]
    (μ : Measure X) (vol : μ Set.univ ≠ 0) :
    W.agrees μ (fun _ => 0) (fun _ => 0) 1 0 ↔ W.Universal := by
  have a := Spherical.flat μ (valid μ) one_pos (le_refl (0:ℝ))
  apply W.witness μ _ _ one_pos le_rfl vol
  unfold Transfer.standard
  rw [a]
  simp

theorem static_diagnosis {X : Type*} [MeasurableSpace X]
    (μ : Measure X) (vol : μ Set.univ ≠ 0) (C : X → Six ℝ)
    (fin : Transfer.standard μ C (fun _ => 0) 1 3 ≠ ⊤) :
    W.agrees μ C (fun _ => 0) 1 3 ↔ Exchange.Tests W.K :=
  W.one_standard μ C (fun _ => 0) one_pos (by norm_num) vol fin

theorem steps64 : Operator.depth 1 (1/2) 3 4 64 = 3168 := by
  rw [Operator.depth,Nat.ceil_eq_iff (by decide : 3168 ≠ 0)]
  norm_num

theorem unbiased_steps (d M L : ℝ) (n : ℕ) :
    Operator.depth d 0 M L n = 0 := by simp [Operator.depth]

theorem admissible_control (k : ℝ) (B : Six (selfAdjoint (Exchange.Op E))) :
    ∃ M L, Operator.controlled k M L B := Operator.control B k

theorem closed_loop (t : Exchange.Tests W.K) (D : Exchange.Op E)
    (B : Six (selfAdjoint (Exchange.Op E))) (M L : ℝ)
    (r : Operator.controlled 1 M L B) (p q ω : Prediction.State (Exchange.Op E))
    (pos : 0 < (Rate.observe p q).I) (n : ℕ) :
    W.finiteRead t p q ω 1 1 (Rate.observe p q).I M L D B n ≤
      Operator.localMass ω D 1 1 B :=
  sub_nonneg.mp (W.finite_error t p q ω one_pos zero_le_one pos (W.criterion.mp t p q) D B r n).1


theorem boost_handshake (p t x : ℝ) :
    Spherical.Tidal.weigh 1 p ((5/4)*t+(3/4)*x) (-((3/4)*t+(5/4)*x)) =
      Spherical.Tidal.weigh 1 p t x := by
  let L : Spherical.Frame := ⟨5/4,3/4,-1,by norm_num,by norm_num⟩
  simpa only [L,Spherical.Frame.time,Spherical.Frame.outer,neg_one_mul] using
    (Spherical.Tidal.boost L p t x 1).2

theorem point_only_fails :
    ¬ ∃ f : Six ℝ → Six ℝ → ℝ, ∀ B : Star.Body, ∀ r > B.R, ∀ c,
      f (B.outsideJet r c).spatial (B.outsideJet r c).speeds = B.mass 1 :=
  Star.Twins.impossible

theorem eightfold :
    let j := Star.Twins.small.outsideJet 2 0
    let k := Star.Twins.large.outsideJet 4 0
    Spherical.Tidal.weigh 1 k.round k.dT k.dX = 8*Spherical.Tidal.weigh 1 j.round j.dT j.dX := by
  obtain ⟨_,a,b⟩ := Star.Twins.resolve 0 0
  dsimp only
  rw [a,b]
  norm_num

theorem remote_unbounded (f : ℝ → ℝ → ℝ → ℝ) :
    ∃ B : Star.Body, Star.Distant.quiet (1/1000) (B.outsideJet (2*B.R) 0) ∧
      100 < |B.mass 1 - f 0 0 0| :=
  Star.Distant.failure (by norm_num) f 100

theorem adaptive_tail : IntegrableOn (compactStar.adaptive 1 1) (Set.Ioi compactStar.R) :=
  compactStar.finite one_pos one_pos

theorem moving_bias (r : ℝ) (hr : compactStar.R ≤ r) :
    Star.Body.pivot 2 (compactStar.outsideJet r 0) = 2/r^2 :=
  compactStar.reference hr 2 0

theorem sharp_corner : ∃ B r, Star.Box.test B r (3/25) (1/4) :=
  Star.Box.realizes (by norm_num) (by norm_num)

noncomputable def exampleWindow : Star.Box.Window :=
  ⟨2/25,3/25,1/4,1,by norm_num,by norm_num,by norm_num,by norm_num⟩

theorem two_intervals :
    Star.Box.center exampleWindow 1 = 13/50 ∧ Star.Box.error exampleWindow 1 = 11/50 := by
  have s : √(1/4) = 1/2 := by
    rw [show (1:ℝ)/4 = (1/2:ℝ)^2 by norm_num,Real.sqrt_sq (by norm_num : (0:ℝ) ≤ 1/2)]
  unfold Star.Box.center Star.Box.error Star.Box.low Star.Box.high Star.Box.predict exampleWindow
  dsimp only
  rw [s,Real.sqrt_one]
  norm_num

theorem center_unique (y : ℝ)
    (h : ∀ B r, Star.Box.fits exampleWindow B r → |B.mass 1-y| ≤ 11/50) :
    y = 13/50 := by
  have a := ((Star.Box.minimax exampleWindow one_pos).2 y _ h).2 two_intervals.2.symm
  exact a.trans two_intervals.1

theorem same_mean {Z Y : Type*} [MeasurableSpace Y] {D : Spherical.Tidal.Region Z}
    {v : Y → Z} (S : Spherical.Tidal.Survey D v)
    (ν η : Measure Y) [IsProbabilityMeasure ν] [IsProbabilityMeasure η]
    (A' : ℝ → Rate.Experiment A) (t : ∀ t H c, gain (A' t) H c = 1/2) (x : Z) :
    (∫ y, Spherical.Tidal.report S A' 1 (1/2) y ∂ν) =
      ∫ y, Spherical.Tidal.report S A' 1 (1/2) y ∂η :=
  (Spherical.Tidal.mean A' (by norm_num) t ν S 1 x).trans
    (Spherical.Tidal.mean A' (by norm_num) t η S 1 x).symm

open Spherical

theorem no_tail_bound (L : Body.Line) (A' : ℝ → ℝ) (x : ℝ) (e : L.interior A')
    (z : L.surrounding x) :
    IntegrableOn (L.cost A' 1) (Set.Ioi 0) :=
  L.integrable e z one_pos

theorem measured_outer (L : Body.Line) (A' : ℝ → ℝ) (x : ℝ) (e : L.interior A')
    (z : L.surrounding x) :
    L.entire A' 1 = L.value 1 (2*x) :=
  L.total e z one_pos (by linarith [z.1])

theorem some_source (L : Body.Line) (A' : ℝ → ℝ) (x : ℝ) (e : L.interior A')
    (z : L.surrounding x) (a : 0 < L.entire A' 1) :
    ∃ s > 0, 0 < L.cost A' 1 s :=
  (L.detects e one_pos z).mp a

theorem varies_inside (M : Body.Model) (h : ∀ t > 0, M.active t)
    (v : ∀ t > 0, M.isolated t) :
    M.energy 1 1 = M.energy 1 10 :=
  M.conserved one_pos isOpen_Ioi (convex_Ioi (0:ℝ)).isPreconnected h v
    (show (0:ℝ) < 1 by norm_num) (show (0:ℝ) < 10 by norm_num)

theorem dust_positive (t : ℝ) (p : 0 < t) : 0 < Dust.rho t (1/2) :=
  Dust.nonempty p (by norm_num) (by norm_num)

theorem net_normalized (t : ℝ) (p : 0 < t) :
    Dust.system.energy 1 t = 1024/30375 := by
  rw [(Dust.net p one_pos).1]
  norm_num

theorem rate_signs :
    0 < Dust.U 1 2 ∧ Dust.H 1 2 < 0 := by
  obtain ⟨a,b,_⟩ := Dust.moving (by norm_num : (0:ℝ) < 1) (by norm_num : (1:ℝ) < 2)
  exact ⟨a,by linarith⟩

theorem two_dust_times :
    Dust.system.energy 1 1 = Dust.system.energy 1 10 :=
  varies_inside Dust.system (fun _ h => Dust.active h) (fun _ h => Dust.isolated h)

end IntrinsicTests

section ReactionTests

open Reaction Set

theorem reaction_jump :
    Reaction.total (Release.compare 0 1 0) (Release.actual 0 0) 1 2 3 = 0 ∧
    Reaction.total (Release.compare 0 1 1) (Release.actual 1 1) 4 5 6 = 1/2 :=
  Release.measured le_rfl zero_lt_one le_rfl _ _ _ _ _ _ _ _

theorem moving_inside (s : ℝ) :
    deriv (Release.spin 1) s ≠ 0 ∧
    0 < (Release.actual 1 s).arm.dispersion (Release.spin 1 s) := by
  obtain ⟨_,p,h,_⟩ := Release.active 1 s
  exact ⟨h,p⟩

theorem response_zero {V : Type*} [AddCommGroup V] [Module ℝ V]
    (P : Rate.Experiment V) (s : Sample) (p : P.I = 0) :
    symmetry P s 1 2 0 = 0 ∧ order P s 1 2 0 = 0 := by
  obtain ⟨h,k,_⟩ := partition P s 1 2 0
  simp [h,k,p]

theorem estimate_both {V : Type*} [AddCommGroup V] [Module ℝ V]
    (P : Rate.Experiment V) (s : Sample) (h : 0 < P.I) :
    (transmit P s).trace = s.trace ∧ (transmit P s).stress = s.stress ∧
    (transmit P s).noise = s.arm.dispersion s.r := by
  obtain ⟨a,_,b,_,z⟩ := extract P h s
  exact ⟨a,b,z⟩

theorem change_stress_only {V : Type*} [AddCommGroup V] [Module ℝ V]
    (P : Rate.Experiment V) (h : 0 < P.I) (s t : Sample) (r : s.B = t.B) :
    (send P s 2 (-1)).read (Reaction.total P s 2 1 (-1)) 1 2 =
      (send P t 2 3).read (Reaction.total P s 2 1 (-1)) 1 2 :=
  two_levels (Q := P) h (by norm_num) one_pos r _ _
    (by rw [Reaction.sum,Reaction.sum])

theorem axes_sufficient {y : Tri} (p : Cell.positive y) : Cell.universal Cell.Twin.D y :=
  (Cell.iff_test p).mpr (Or.inl (Cell.Twin.visible p))

theorem no_geometry_test {y : Tri} (p : Cell.positive y) :
    ¬ Cell.universal ⟨axis 0 1,axis 1 2,axis 0 1,axis 3 4⟩ y := by
  rw [Cell.iff_test p,Cell.rankTest,Cell.responsive]
  simp [Cell.K,Cell.arm,FrameTest.det,axis,inner3,wedge]

theorem zero_precession : Cell.universal
    ⟨⟨3,(-1,-1,-1)⟩,⟨2,(1,0,0)⟩,⟨2,(0,1,0)⟩,⟨2,(0,0,1)⟩⟩ (1,1,1) := by
  apply (Cell.iff_test (by norm_num [Cell.positive])).mpr
  exact Or.inr (by norm_num [FrameTest.det,inner3,wedge])

theorem separated_slopes : ∃ J : Set ℝ, ∃ F : Cell.Family Cell.Twin.D J Bool,
    0 ∈ J ∧ Cell.record (Cell.metric (F.path true)) 0 ≠
      Cell.record (Cell.metric (F.path false)) 0 := by
  obtain ⟨J,F,h,_,v⟩ := Cell.Twin.witnesses
  exact ⟨J,F,h,fun e => by have := F.separate h (v 0 h true) e; contradiction⟩

theorem same_ensemble :
    Cell.Ensemble.mixed (Cell.Ensemble.tag 0 1) =
      Cell.Ensemble.mixed (Cell.Ensemble.tag Cell.Ensemble.quarters 0) := by
  rw [Cell.Ensemble.indistinguishable,Cell.Ensemble.indistinguishable]

theorem reference_does_not_fix_branch :
    ∃ U V : Set ℝ, ∃ F : Cell.Family Cell.Twin.D U Bool, ∃ H : Cell.Family Cell.Twin.D V Bool,
      Cell.Ensemble.startState F = Cell.Ensemble.startState H ∧
      ∃ t ∈ U ∩ V, t ≠ 0 ∧ Cell.Ensemble.frequency F t ≠ Cell.Ensemble.frequency H t := by
  obtain ⟨U,V,F,H,_,same,_,_,_,v⟩ := Cell.Ensemble.gap
  obtain ⟨t,⟨h,j,k⟩,n⟩ := (v.and self_mem_nhdsWithin).exists
  exact ⟨U,V,F,H,same,t,h,n,by rw [j,k]; norm_num⟩

theorem first_cost (d z : ℝ) : Cell.Ensemble.cost (Cell.Ensemble.init d z) = 9/√5 :=
  (Cell.Ensemble.compatible _ _).1

theorem shift_slope (d : ℝ) :
    Cell.Ensemble.speed d - Cell.Ensemble.speed 0 = -d*√5 := by
  unfold Cell.Ensemble.speed
  ring

theorem entangled_change :
    Joint.S (Kick.after true) Kick.register Kick.final 0 1 <
      Joint.S (Kick.after true) Kick.register Kick.final 0 (-1) := by
  rw [(Kick.measured true).1,(Kick.measured true).2.1]
  norm_num

theorem positive_jordan_record (b : Bool) :
    0 < (Joint.emit (Kick.after b) Kick.register Kick.final).covariance := by
  rw [(Kick.measured b).2.2]
  norm_num

theorem copies_needed {Y : Type*} [Fintype Y] (M : Copies.Instrument 4 Y)
    (h : ∀ x, |x| ≤ 1 → M.mean x = (3+x)/2^2) : 1/64 ≤ M.noise 0 := by
  have k := Copies.density_bound (a := 2) (z := 0) M (by decide) (by norm_num) (by norm_num) h
  norm_num at k
  exact k

theorem attains_four :
    (Copies.sample 4 (3/4) (1/4)).mean 0 = 3/4 ∧
    (Copies.sample 4 (3/4) (1/4)).noise 0 = 1/64 := by
  have k := Copies.realized (N := 4) (by decide) (3/4) (1/4) 0
  norm_num at k
  exact k

end ReactionTests

section QuantumTests

open Reaction Set

variable {A : Type*} [CStarAlgebra A] {J : Set ℝ}
    (F : Coherent.Motion A J) (f : Flow.closed J F.flux)

include f

theorem invertible_amplitude {s : ℝ} (h : s ∈ J) :
    F.U s * star (F.U s) = 1 ∧ star (F.U s) * F.U s = 1 :=
  ⟨F.onto f h,F.isometry f h⟩

theorem restore_joint {s : ℝ} (h : s ∈ J) (x : selfAdjoint A) :
    Rate.Test.lift (Coherent.channel (F.both f h)) (Coherent.carry (F.U s) x) = x :=
  Coherent.recovery _ _

theorem complete_access {t : ℝ} (h : t ∈ J) :
    Rate.Tomography.determines (Coherent.channel (F.both f h)) :=
  Coherent.detected _

theorem stress_present {s t : ℝ} (a : s ∈ J) (b : t ∈ J)
    (p q σ : Prediction.State A) (C D : Joint.Channel A) :
    Coherent.gains (F.both f a) p q σ C 1 1 =
      Coherent.gains (F.both f b) p q σ D (-1) 2 :=
  (F.closed_system f a b p q σ C D _ _ _ _).2

theorem lack_of_commutation {t : ℝ} (h : t ∈ J)
    (X : A) (n : X * F.L t ≠ F.L t * X) :
    ¬ HasDerivAt (F.seen (fun _ => X)) 0 t :=
  fun v => n ((F.point f h X).mp v)

theorem two_readings {t : ℝ} (h : t ∈ J) (X : A)
    (p q σ : Prediction.State A) (z : 0 < (Rate.observe p q).I)
    (u v : selfAdjoint A) (B : Directional.Axes.Six (selfAdjoint A)) :
    Coherent.localRead (F.both f h) p q σ X 1 1 (Rate.observe p q).I B u =
      Coherent.localRead (F.both f h) p q σ X 1 1 (Rate.observe p q).I B v := by
  rw [Coherent.value _ _ _ _ _ _ _ _ _ z rfl,Coherent.value _ _ _ _ _ _ _ _ _ z rfl]

end QuantumTests

section RoundTests

open Reaction

theorem gravitational_units : 8*π*Pulse.gamma = 1 := by
  unfold Pulse.gamma
  field_simp

variable {J : Set ℝ} (F : Closed.Orbit J) {s t : ℝ}

theorem two_ratios (hs : s ∈ J) (ht : t ∈ J) :
    F.mass Pulse.gamma 1 s/F.scale s = F.mass Pulse.gamma 1 t/F.scale t :=
  (F.exactly gravitational_units zero_le_one hs ht 0 1 2 3 4 5).mp (F.so hs ht _ _ _ _ _ _)

theorem unit_reference (hs : s ∈ J) (ht : t ∈ J) :
    F.mass Pulse.gamma 0 t = F.ratio s hs 0 1 0 * F.scale t :=
  F.from_information gravitational_units le_rfl hs ht _ _ _

theorem model_positive (ht : t ∈ J) : 0 < F.mass Pulse.gamma 0 t :=
  (F.strict gravitational_units le_rfl ht).1

theorem at_rest_once (hs : s ∈ J) (ht : t ∈ J) (p : F.speed s = 0) :
    F.mass Pulse.gamma 1 t = F.mass Pulse.gamma 1 s :=
  (F.static gravitational_units zero_le_one hs ht p).1

theorem noise_invariant (hs : s ∈ J) (ht : t ∈ J) :
    F.scale s^4*(F.assay s hs).arm.dispersion (F.spin s) =
      F.scale t^4*(F.assay t ht).arm.dispersion (F.spin t) :=
  (F.noise hs hs 1 2 3).trans (F.noise hs ht 1 2 3).symm

theorem round_work (ht : t ∈ J) :
    HasDerivAt (F.mass Pulse.gamma 0)
      (-(Closed.stress (F.scale t)).mean (F.spin t)*(3*Closed.V*F.scale t^2*F.speed t)) t :=
  (F.work gravitational_units le_rfl ht).2

theorem same_information :
    Closed.Event.low.I = Closed.Event.high.I ∧
    Closed.Event.low.energy Pulse.gamma 0 ≠ Closed.Event.high.energy Pulse.gamma 0 := by
  obtain ⟨a,b,_,d⟩ := Closed.Event.distinct gravitational_units le_rfl
  exact ⟨a.trans b.symm,d⟩

theorem different_backgrounds (r : Sample) :
    Reaction.total (Closed.localTrial 1 0) r 0 1 2 <
      Reaction.total (Closed.localTrial 1 Closed.reach) r 0 1 2 :=
  Closed.nonconservation _ _ _ _ _ _ _ _ _

end RoundTests

section MountedTests

open Reaction Set

theorem phase_at_start : Pulse.lapse 0 (π/3) = 1 := by
  simp [Pulse.lapse,Pulse.amp]

theorem time_dependent : Pulse.load 1 0 (π/3) ≠ Pulse.load 1 (π/2) (π/3) := by
  norm_num [Pulse.load,Pulse.lapse,Pulse.amp,sin_pi_div_two,cos_pi_div_three]

theorem invariant_slope :
    HasDerivAt (fun t => (Pulse.patch 1 t (π/3) 0).scalar) (3/2) 0 := by
  have i := Pulse.changing (T := fun s => s) (X := fun _ => π/3) one_pos rfl Pulse.point
    (hasDerivAt_id' 0) (hasDerivAt_const _ _) (fun _ => 0)
  norm_num [cos_pi_div_three] at i
  exact i

theorem restless : Pulse.reading 0 < Pulse.reading (π/2) ∧ Pulse.other (π/2) < Pulse.other 0 :=
  Pulse.different.2.2

theorem fixed_volume (s t : ℝ) :
    Pulse.measure Pulse.sample 1 t (π/3) 0 2 0 (Pulse.reading s + Pulse.other s) = 6*π^2 :=
  Pulse.constant (by norm_num) _ _ _

theorem small_body : Material.joint Pulse.sample Pulse.gamma (1/2) := by
  rw [Material.joint,gravitational_units,Pulse.filled]
  norm_num

theorem small_G : 0 < Pulse.gamma := by unfold Pulse.gamma; positivity

theorem weighed :
    (Material.star Pulse.sample small_G (by norm_num) small_body).mass Pulse.gamma = π/2 := by
  rw [Material.mass,Pulse.filled]
  ring

theorem deficit_detected :
    π/2 < (Material.star Pulse.sample small_G (by norm_num) small_body).core Pulse.gamma := by
  rw [← weighed]
  exact (Material.binding Pulse.sample small_G (by norm_num) small_body).2.1

theorem binding_amount :
    3*π/80 ≤ (Material.star Pulse.sample small_G (by norm_num) small_body).core Pulse.gamma - π/2 := by
  have v := (Material.binding Pulse.sample small_G (by norm_num) small_body).2.2
  rw [weighed] at v
  apply le_trans _ v
  change 3*π/80 ≤ 3*(8*π*Pulse.gamma*Pulse.sample.density/3)^2*(1/2)^5/(20*Pulse.gamma)
  rw [gravitational_units,Pulse.filled,Pulse.gamma]
  apply le_of_eq
  field_simp
  ring

theorem spin_prepared : (1:ℝ)^2+0^2 ≤ 1 := by norm_num

theorem first_slice : 0 < Cloud.time (Cloud.factor 0) 0 := by norm_num [Cloud.time]

theorem cloud_initial : (Cloud.body (Cloud.factor 0)).energy 1 0 = 2048/30375 := by
  rw [Cloud.energy one_pos spin_prepared first_slice]
  norm_num [Cloud.standard]

theorem cloud_conservation {t : ℝ} (p : 0 < Cloud.time (Cloud.factor 0) t) :
    (Cloud.body (Cloud.factor 0)).energy 1 t = (Cloud.body (Cloud.factor 0)).energy 1 0 := by
  rw [Cloud.energy one_pos spin_prepared p,Cloud.energy one_pos spin_prepared first_slice]

theorem external_reception :
    let R := (Cloud.body (Cloud.factor 0)).R 0 2
    let w := Reaction.pair (Cloud.trial spin_prepared 1 0) (Cloud.location spin_prepared 1 0 2) 0 3
    Cloud.measurement 1 R (1/2) w = 2048/30375 := by
  have m := (Cloud.external one_pos spin_prepared first_slice one_ne_zero
    (by norm_num : (1:ℝ) < 2) 0 1 0 1 0 3).2
  rw [Cloud.conserved,one_pow] at m
  exact m.trans cloud_initial

theorem thin_and_thick :
    Tail.thin.total (Cloud.factor 0) 0 1 ≠ ⊤ ∧ Tail.wide.total (Cloud.factor 0) 0 1 = ⊤ := by
  have v := Tail.comparison one_pos first_slice spin_prepared rfl one_ne_zero
  exact ⟨v.2.1,v.2.2.2⟩

theorem decay_only (P : Tail.Profile) :
    Tendsto (P.measured spin_prepared 1 (Cloud.factor 0) 0) atTop (𝓝 0) :=
  ((Tail.comparison one_pos first_slice spin_prepared rfl one_ne_zero).1 P).1

end MountedTests

section StaticLimits

open Reaction Set MeasureTheory

theorem uniform_device (t : ℝ) :
    Support.D.device.mean (Support.D.live t) = 1 ∧
    (Support.D.test t).I = 1/2 :=
  ⟨(Support.source t).1,(Support.source t).2.2.2.2⟩

theorem measured_cylinder (t : ℝ) :
    symmetry (Support.D.test t) (Support.line t) 0 1 0 = 10/81 :=
  (Support.unchanging t).1

theorem uniform_flat_read {d : Intrinsic.Register ℝ} {μ : Measure ℝ} (l : Intrinsic.Cells μ d) :
    d (fun _ => ENNReal.ofReal
      ((send (Support.D.test 1) (Support.flatSite 1) 0 1).read (1/2) 1 0)) = 0 := by
  have h := (Support.balanced one_pos le_rfl 0 1 l).2
  rw [(Support.unchanging 0).2.2] at h
  exact h

theorem no_finite_cylinder {d : Intrinsic.Register ℝ} (l : Intrinsic.Cells volume d) :
    d (fun _ => ENNReal.ofReal
      (4*π*(send (Support.D.test 1) (Support.line 1) 0 1).read (1/2) 1 0)) = ⊤ := by
  have h := (Support.whole one_pos le_rfl 0 1 l).2
  rw [(Support.unchanging 0).2.1] at h
  exact h

theorem additive_cylinder {E : Set ℝ → ℝ} (h : Support.extensive E) :
    ¬ 0 < E (Support.piece 0) :=
  not_lt.mpr (Support.no_positive h)

end StaticLimits

section SpectrumTests

open Reaction Reaction.Spectrum Reaction.Spectrum.Radius Set

theorem laboratory_law {g : ℝ → ℝ} {J : Set ℝ} (P : Spectrum.Path g J)
    {G k s t : ℝ} (u : 8*π*G = 1) (h : 0 ≤ k) (i : s ∈ J) (j : t ∈ J) :
    P.totalValue G k t =
      Closed.V*(3+√(norm2 (P.r s)-2*P.measured s i 0 1 0))*g (P.a t) :=
  P.transport u h i j 0 1 0

theorem laboratory_cycle {g : ℝ → ℝ} {J : Set ℝ} (P : Spectrum.Path g J)
    {G s t : ℝ} (u : 8*π*G = 1) (i : s ∈ J) (j : t ∈ J) (e : P.a s = P.a t) :
    P.totalValue G 0 t = P.totalValue G 0 s :=
  P.rigid u le_rfl i j e

theorem levels_visible (X : Lab) : Can (3/2) X :=
  synthesize (by norm_num) _

theorem levels_hidden (X : Lab) : Can 1 X ↔ X false = X true := by
  simp [available]

theorem gate_closed : ¬ ∀ X, Can 1 X := by
  simp [threshold]

theorem spin_removal (j : Bool) : H 1 j * inverse = Closed.V • (1 : Pauli.Q) := by
  rw [remove_spin,scalar,(prior j le_rfl).2.2.1,mul_one]

theorem exact_gate : robust (3/2) 0 := by
  rw [threshold_noise (by norm_num),mul_zero]
  exact signed_gap (by norm_num)

theorem gate_margin : robust (3/2) (Spectrum.separation (3/2)/3) := by
  rw [threshold_noise (by norm_num)]
  linarith [signed_gap (show (1:ℝ) < 3/2 by norm_num)]

theorem midpoint_ambiguity : ¬ robust 2 (Spectrum.separation 2/2) := by
  rw [threshold_noise (by norm_num)]
  linarith

theorem near_failure : ∀ᶠ a in 𝓝[>] (1:ℝ), ¬ robust a (1/1000) :=
  loss.2 _ (by norm_num)

variable {J : Set ℝ} (P : Radius true J)

theorem same_high_order : iteratedDeriv 77 P.a 0 = iteratedDeriv 77 P.companion.a 0 :=
  (P.equal_jets 77).1 ⟨mem_Iic.mpr le_rfl,P.zero⟩

theorem restricted_start :
    total (P.limitTrial 0) (P.channel 0 P.zero) 2 1 0 = 0 := by
  simpa using (P.contrasts P.zero 2 1 0).2.2.2

theorem joint_start :
    total (P.allTrial 0) (P.channel 0 P.zero) 2 1 0 = 1/2 :=
  (P.contrasts P.zero 2 1 0).2.2.1

theorem restricted_later {t : ℝ} (i : t ∈ J) (h : 0 < t) :
    total (P.limitTrial t) (P.channel t i) 3 7 9 = 1/2 := by
  simpa [not_le.mpr h] using (P.contrasts i 3 7 9).2.2.2

theorem changed_total {t G : ℝ} (i : t ∈ J) (h : 0 < t) (u : 8*π*G = 1) :
    P.path.totalValue G 0 t < P.companion.path.totalValue G 0 t :=
  P.energy_gap u le_rfl i h

theorem cannot_forecast {t G : ℝ} (i : t ∈ J) (h : 0 < t) (u : 8*π*G = 1) :
    ¬ ∃ f : (↥(Iic (0:ℝ) ∩ J) → Frame) → ℝ,
      f (fun x => frame P x) = P.path.totalValue G 0 t ∧
      f (fun x => frame P.companion x) = P.companion.path.totalValue G 0 t :=
  P.no_future_reader u le_rfl i h

end SpectrumTests

#print axioms fixed_report
#print axioms equal_iff_gap
#print axioms no_uniform_rule
#print axioms family_scale
#print axioms no_sphere_rule
#print axioms end_conservation
#print axioms finite_iff_speed
#print axioms moving_zero
#print axioms moving_positive
#print axioms predictive_report
#print axioms bounded_but_infinite
#print axioms new_probes
#print axioms surface_fixed
#print axioms changing_whole
#print axioms cap_band
#print axioms pressure_choice
#print axioms universal_test
#print axioms weak_states
#print axioms first_principles
#print axioms moving_profile
#print axioms spin_controls
#print axioms sweep_dependence
#print axioms shear_test
#print axioms shear_fields
#print axioms history_test
#print axioms worst_pair
#print axioms derived_reference
#print axioms identified_total
#print axioms spatial_response
#print axioms quantum_response
#print axioms exceptional_rate
#print axioms filter_order
#print axioms arc_area
#print axioms separation_of_visits
#print axioms no_volume_forecast
#print axioms measured_minima
#print axioms moment_equality
#print axioms equal_split
#print axioms compare_cut
#print axioms shear_cost
#print axioms sharper_visit
#print axioms fixed_information
#print axioms measured_round
#print axioms fails_at_a_rod
#print axioms best_angle
#print axioms mixed_signals
#print axioms no_smaller_constant
#print axioms gain_stability
#print axioms bounded_contacts
#print axioms geometric_cascade
#print axioms one_bit
#print axioms delayed_branch
#print axioms trace_free_record
#print axioms six_settings
#print axioms without_reference
#print axioms error_one_tenth
#print axioms oblique_projector
#print axioms same_filter
#print axioms band_example
#print axioms no_precision
#print axioms worst_filter
#print axioms vacuum_ratio_nine
#print axioms no_tenfold_bound
#print axioms static_two_scans
#print axioms shear_source_is_zero
#print axioms no_vacuum_rest
#print axioms nonstationary_source
#print axioms static_finite
#print axioms finite_cusp
#print axioms single_radius
#print axioms same_saved_sum
#print axioms no_interval
#print axioms zero_shear_power
#print axioms constancy_from_readings
#print axioms radius_blind
#print axioms third_reading
#print axioms temporal_factor
#print axioms three_scalars
#print axioms orientation_at_two
#print axioms proper_scales
#print axioms graph_coverage
#print axioms endpoint_value
#print axioms vacuum_decay
#print axioms initial_power
#print axioms hundredfold
#print axioms parallel_at_one
#print axioms every_time
#print axioms one_more_signal
#print axioms no_estimate
#print axioms precision_limit
#print axioms one_sample_bound
#print axioms all_samples_lower
#print axioms all_orders
#print axioms no_jet_forecast
#print axioms late_geometry
#print axioms broken_reference
#print axioms arbitrary_bias
#print axioms minus_reflection
#print axioms rank_one_recovered
#print axioms chosen_bias
#print axioms meter_scale
#print axioms strict_bias
#print axioms total_on_zero
#print axioms two_cylinders
#print axioms graph_shorter
#print axioms star_outer
#print axioms core_lower
#print axioms no_added_energy
#print axioms same_infinity
#print axioms radial_reversal
#print axioms nonnegative_shell
#print axioms cap_optimum
#print axioms reject_quarter
#print axioms new_vacuum
#print axioms sharp_limit
#print axioms unbiased_radius
#print axioms actual_flat
#print axioms spin_signal
#print axioms qubit_eighth
#print axioms ports_only
#print axioms operator_check
#print axioms lost_quarter
#print axioms two_arms
#print axioms sharp_floor
#print axioms floor_everywhere
#print axioms remote_flat_iff
#print axioms no_finite_report
#print axioms flat_universal
#print axioms static_diagnosis
#print axioms steps64
#print axioms unbiased_steps
#print axioms admissible_control
#print axioms closed_loop
#print axioms boost_handshake
#print axioms point_only_fails
#print axioms eightfold
#print axioms remote_unbounded
#print axioms adaptive_tail
#print axioms moving_bias
#print axioms sharp_corner
#print axioms two_intervals
#print axioms center_unique
#print axioms same_mean
#print axioms no_tail_bound
#print axioms measured_outer
#print axioms some_source
#print axioms varies_inside
#print axioms dust_positive
#print axioms net_normalized
#print axioms rate_signs
#print axioms two_dust_times
#print axioms reaction_jump
#print axioms moving_inside
#print axioms response_zero
#print axioms estimate_both
#print axioms change_stress_only
#print axioms axes_sufficient
#print axioms no_geometry_test
#print axioms zero_precession
#print axioms separated_slopes
#print axioms same_ensemble
#print axioms reference_does_not_fix_branch
#print axioms first_cost
#print axioms shift_slope
#print axioms entangled_change
#print axioms positive_jordan_record
#print axioms copies_needed
#print axioms attains_four
#print axioms invertible_amplitude
#print axioms restore_joint
#print axioms complete_access
#print axioms stress_present
#print axioms lack_of_commutation
#print axioms two_readings
#print axioms gravitational_units
#print axioms two_ratios
#print axioms unit_reference
#print axioms model_positive
#print axioms at_rest_once
#print axioms noise_invariant
#print axioms round_work
#print axioms same_information
#print axioms different_backgrounds
#print axioms phase_at_start
#print axioms time_dependent
#print axioms invariant_slope
#print axioms restless
#print axioms fixed_volume
#print axioms small_body
#print axioms small_G
#print axioms weighed
#print axioms deficit_detected
#print axioms binding_amount
#print axioms spin_prepared
#print axioms first_slice
#print axioms cloud_initial
#print axioms cloud_conservation
#print axioms external_reception
#print axioms thin_and_thick
#print axioms decay_only
#print axioms uniform_device
#print axioms measured_cylinder
#print axioms uniform_flat_read
#print axioms no_finite_cylinder
#print axioms additive_cylinder
#print axioms laboratory_law
#print axioms laboratory_cycle
#print axioms levels_visible
#print axioms levels_hidden
#print axioms gate_closed
#print axioms spin_removal
#print axioms exact_gate
#print axioms gate_margin
#print axioms midpoint_ambiguity
#print axioms near_failure
#print axioms same_high_order
#print axioms restricted_start
#print axioms joint_start
#print axioms restricted_later
#print axioms changed_total
#print axioms cannot_forecast
end ApplicationCheck
