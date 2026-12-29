import OpticalChain

/-!
# Past signal capture and the strength accessible to a local instrument

For a radial optical coordinate, an arriving light ray from arbitrary
distance in a finite time interval would require data at a missing
end. The absence of such an entry and a closed control port give a
finite local strength bound on the relevant part of the line. No
spatial profile bound, summability restriction, inverse system or
assumption about energy conservation enters the capture test.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Cone

/-- A radial direction with a common optical coordinate. Lapse and
ruler can both depend on time. The ratio is fixed in these coordinates. -/
structure EndChart where
  lapse : ℝ → ℝ → ℝ
  ruler : ℝ → ℝ → ℝ
  optical : ℝ → ℝ
  future : ∀ t x, 0 < lapse t x
  oriented : ∀ t x, 0 < ruler t x
  slope : ∀ t x, HasDerivAt optical (ruler t x / lapse t x) x

namespace EndChart
variable (D : EndChart)

/-- Parameterized outwards, a signal goes into the past. -/
def inward (τ : ℝ → ℝ) (x : ℝ) := ∃ v : ℝ, HasDerivAt τ v x ∧ v ≤ 0 ∧
  -(D.lapse (τ x) x)^2 * v^2 + D.ruler (τ x) x ^ 2 ≤ 0

/-- Every such history from the end meets the chosen initial cut.
This only refers to null cones and the extent of the radial chart. -/
def capture := ∀ (τ : ℝ → ℝ) (x : ℝ), (∀ y ≥ x, D.inward τ y) → ∃ y ≥ x, τ y ≤ 0

theorem incoming (t x : ℝ) : D.inward (fun r => t-D.optical r) x := by
  let f := t-D.optical x
  have v := D.future f x
  have h := D.oriented f x
  refine ⟨_,(D.slope f x).const_sub t,neg_nonpos.mpr (div_nonneg h.le v.le),?_⟩
  dsimp only
  change -(D.lapse f x)^2 * _ + D.ruler f x ^ 2 ≤ 0
  field_simp
  linarith

theorem farther (a : D.capture) (t x : ℝ) : ∃ y ≥ x, t ≤ D.optical y := by
  obtain ⟨y,h,g⟩ := a _ x (fun y _ => D.incoming t y)
  exact ⟨y,h,sub_nonpos.mp g⟩

end EndChart
end Cone

namespace Cone
namespace EndChart
variable (D : EndChart)

theorem increasing : StrictMono D.optical :=
  strictMono_of_deriv_pos (fun x => by
    rw [(D.slope 0 x).deriv]
    exact div_pos (D.oriented 0 _) (D.future 0 _))

theorem tends (a : D.capture) : Tendsto D.optical atTop atTop := by
  apply tendsto_atTop.mpr
  intro b
  obtain ⟨y,_,h⟩ := D.farther a b 0
  filter_upwards [eventually_ge_atTop y] with x u
  exact h.trans (D.increasing.monotone u)

theorem cauchy (a : Tendsto D.optical atTop atTop) : D.capture := by
  intro τ x h
  have g : AntitoneOn (τ+D.optical) (Ici x) := by
    apply antitoneOn_of_deriv_nonpos (convex_Ici x)
    · intro y hy
      obtain ⟨_,d,_,_⟩ := h _ hy
      exact (d.continuousAt.add (D.slope 0 y).continuousAt).continuousWithinAt
    · intro y hy
      obtain ⟨_,d,_,_⟩ := h _ (interior_subset hy)
      exact (d.add (D.slope 0 y)).differentiableAt.differentiableWithinAt
    · intro y hy
      obtain ⟨v,d,b,c⟩ := h _ (interior_subset hy)
      rw [(d.add (D.slope (τ y) y)).deriv]
      have r := D.oriented (τ y) y
      have z := D.future (τ y) y
      rw [add_comm,← le_neg_iff_add_nonpos_right,div_le_iff₀ z]
      by_contra! u
      nlinarith [mul_pos (sub_pos.mpr u) (add_pos_of_pos_of_nonneg r
        (mul_nonneg (neg_nonneg.mpr b) z.le))]
  obtain ⟨y,v,z⟩ := ((eventually_ge_atTop x).and (tendsto_atTop.mp a (τ x+D.optical x))).exists
  exact ⟨y,v,by linarith [show τ y+D.optical y ≤ τ x+D.optical x from g (mem_Ici.mpr le_rfl) v v]⟩

end EndChart
end Cone

namespace Cone
namespace EndChart
variable (D : EndChart)

def flight (T : Ticks) (i : ℕ) (x y : ℝ) :=
  ∃ f v : ℝ → ℝ, f (T.stamp i) = x ∧ f (T.stamp (i+1)) = y ∧
    ∀ t ∈ Icc (T.stamp i) (T.stamp (i+1)),
      HasDerivWithinAt f (v t) (Icc (T.stamp i) (T.stamp (i+1))) t ∧
      -(D.lapse t (f t))^2 + (D.ruler t (f t))^2 * v t ^ 2 ≤ 0

theorem projected {T : Ticks} {i : ℕ} {x y : ℝ} (a : D.flight T i x y) :
    crosses T i (D.optical x) (D.optical y) := by
  obtain ⟨f,v,rfl,rfl,b⟩ := a
  refine lorentz (D.optical ∘ f)
    (fun t => D.ruler t (f t) / D.lapse t (f t) * v t)
    (fun t => D.lapse t (f t)) (fun t => D.lapse t (f t)) rfl rfl ?_
  intro t ht
  obtain ⟨u,r⟩ := b t ht
  have h := D.future t (f t)
  refine ⟨(D.slope t (f t)).comp_hasDerivWithinAt t u,h,le_rfl,?_⟩
  rw [Real.norm_eq_abs,sq_abs,mul_pow,div_pow,
    ← mul_assoc, mul_div_cancel₀ _ (sq_pos_of_pos h).ne']
  exact r

theorem extreme {a : ℕ → ℝ} (s : Tendsto a atTop atTop)
    (h : D.capture) (t : ℝ) (j : ℕ) :
    ∃ b, t < dist (D.optical (a j)) (D.optical (a (j+b))) := by
  obtain ⟨n,p,q⟩ := ((eventually_ge_atTop j).and
    (tendsto_atTop.mp ((D.tends h).comp s) (D.optical (a j)+t+1))).exists
  refine ⟨n-j,?_⟩
  rw [Nat.add_sub_of_le p,dist_comm,Real.dist_eq]
  change _ ≤ D.optical (a n) at q
  exact lt_of_lt_of_le (by linarith) (le_abs_self _)

end EndChart
end Cone

namespace Cone

structure Experiment (A : Type*) [CStarAlgebra A] (u : ℝ) where
  D : EndChart
  location : ℕ → ℝ
  reaches : Tendsto location atTop atTop
  inlet : ℕ → Contact A u
  addr : ℕ → ℕ
  T : Ticks
  fields : ℕ → ℝ → CellData
  at_event : ∀ i, (inlet i).cell = fields (addr i) (T.stamp i)
  regular : ∀ n, ContinuousOn (fun t => (fields n t).mass) T.span
  lapse : ∀ n, ContinuousOn (fun t => D.lapse t (location n)) T.span
  watch : ℕ → ℝ → ℝ
  advance : ∀ n t, t ∈ T.span → HasDerivAt (watch n) (D.lapse t (location n)) t
  duration : ∀ i, (inlet i).h = watch (addr i) (T.stamp (i+1)) - watch (addr i) (T.stamp i)
  far : ∀ i l, addr l+1 < addr i → Commute (inlet i).source.B (inlet l).source.B
  access : Dense {x : A | ∃ j, ∀ i, j ≤ addr i → Commute x (inlet i).source.B}

namespace Experiment
variable {u : ℝ} (L : Experiment A u)

def isolated := L.D.capture ∧ ∀ i, (L.inlet i).port = 0

theorem sample (i : ℕ) :
    ∃ t ∈ L.T.span, (L.inlet i).h = L.D.lapse t (L.location (L.addr i))*L.T.step i := by
  have a := L.T.stamp_mem i
  have b := L.T.stamp_mem (i+1)
  have k : Icc (L.T.stamp i) (L.T.stamp (i+1)) ⊆ L.T.span :=
    fun _ h => ⟨a.1.trans h.1,h.2.trans b.2⟩
  rw [L.duration,Ticks.step]
  rcases (L.T.mono (Nat.le_succ i)).eq_or_lt with g|g
  · exact ⟨_,a,by simp [g]⟩
  obtain ⟨t,ht,e⟩ := exists_hasDerivAt_eq_slope (L.watch (L.addr i))
    (fun t => L.D.lapse t (L.location (L.addr i))) g
    (fun t s => (L.advance _ _ (k s)).continuousAt.continuousWithinAt)
    (fun t s => L.advance _ _ (k (Ioo_subset_Icc_self s)))
  exact ⟨t,k (Ioo_subset_Icc_self ht),((eq_div_iff (sub_pos.mpr g).ne').mp e).symm⟩

def moment (i : ℕ) := (L.sample i).choose

def chart : Chart A u where
  inlet := L.inlet
  address := L.addr
  T := L.T
  N i := L.D.lapse (L.moment i) (L.location (L.addr i))
  future _ := L.D.future _ _
  tick i := (L.sample i).choose_spec.2
  far := L.far
  lab n t := (L.fields n t).mass
  lapse n _ := L.T.peak (fun t => L.D.lapse t (L.location n))
  regular n := ⟨L.regular n,continuousOn_const⟩
  meter i := (congrArg CellData.mass (L.at_event i)).le
  reader i := L.T.maximum (L.lapse _) (L.sample i).choose_spec.1
  access := L.access

end Experiment
end Cone

namespace Cone
open Route
variable {u : ℝ} {L : Experiment A u} [Nontrivial A] [PartialOrder A] [StarOrderedRing A]

structure Signals (L : Experiment A u) where
  outside : ℕ → Set A
  menu : Dense {x : A | ∃ j, ∀ n ≥ j, inside (outside n) x}
  left : ∀ i n, L.addr i < n → inside (outside n) (L.inlet i).turn.z
  right : ∀ i n, n < L.addr i → (L.inlet i).turn.z ∈ outside n
  communicates : ∀ i x, inside (outside (L.addr i)) x →
    ¬ inside (outside (L.addr i)) ((L.inlet i).turn.act x) →
    L.D.flight L.T i (L.location (L.addr i)) (L.location (L.addr i+1))

namespace Signals
variable (K : Signals L)

def relay : Relay L.chart ℝ where
  site := L.D.optical ∘ L.location
  outside := K.outside
  menu := K.menu
  left := K.left
  right := K.right
  physical _ x m n := L.D.projected (K.communicates _ x m n)

theorem barriers (h : L.isolated) : K.relay.separates := by
  intro j
  obtain ⟨b,p⟩ := L.D.extreme L.reaches h.1 L.T.length j
  obtain ⟨n,k,_,s⟩ := K.relay.cone (b := b) (j := j) p
  exact ⟨n,k,s⟩

def seen (j : ℕ) (x : A) := ∀ n ≥ j, inside (K.outside n) x
def play (w : List ℕ) := run L.chart.wire.gate w
def restrict (m : ℕ) (w : List ℕ) := run (L.chart.wire.first m) w

theorem exact_cut (h : L.isolated) (j : ℕ) :
    ∃ m, j < m ∧ ∀ x, K.seen j x → ∀ w,
      play (L := L) w x = restrict (L := L) m w x ∧
      (play (L := L) w).symm x = (restrict (L := L) m w).symm x := by
  obtain ⟨n,k,w⟩ := K.barriers h j
  exact ⟨n+1,Nat.lt_succ_of_le k,fun _ h z => K.relay.equality w
    (Nat.lt_succ_self n) z (h n k)⟩

end Signals
end Cone

namespace Cone
open Route
variable {u : ℝ} {L : Experiment A u} [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
namespace Signals
variable (K : Signals L)

variable (hu : 0 < u) (h : L.isolated)
include hu h

theorem ceiling (m : ℕ) : ∃ b : ℝ, 0 < b ∧
    (∀ i, L.addr i < m → |(L.inlet i).frequency| ≤ b ∧
      |(L.inlet i).frequency| * L.chart.N i ≤ b) ∧
    ∀ i x, dist (L.chart.wire.first m i x) x ≤ 2*b*L.T.step i*‖x‖ := by
  obtain ⟨k,pos,g⟩ := L.chart.profile.before m
  have sil : L.chart.silent := h.2
  have q (i : ℕ) (e : L.addr i < m) := g (L.addr i) e
  refine ⟨k/u,by positivity,?_,?_⟩
  · intro i e
    obtain ⟨r,y⟩ := L.chart.local_bound hu sil i
    have v : L.chart.T.peak (L.chart.lab (L.addr i)) ≤ L.chart.profile.W (L.addr i) :=
      le_mul_of_one_le_right (L.T.positive _).le (le_max_left _ _)
    exact ⟨r.trans (div_le_div_of_nonneg_right (v.trans (q i e)) hu.le),
      y.trans (div_le_div_of_nonneg_right (q i e) hu.le)⟩
  · intro i x
    rw [Wire.first]
    split
    · rename_i e
      refine (L.chart.wire.effect i x).trans (mul_le_mul_of_nonneg_right ?_ (norm_nonneg x))
      have a := mul_le_mul_of_nonneg_left (q i e) (by positivity : 0 ≤ 2/u)
      exact (L.chart.allowance hu sil i).trans
        (mul_le_mul_of_nonneg_right (a.trans_eq (by ring)) (L.T.step_nn _))
    · change dist x x ≤ _
      rw [dist_self]
      exact mul_nonneg (mul_nonneg (by positivity) (L.T.step_nn _)) (norm_nonneg x)

omit hu h in
theorem drift {b : ℝ} {m : ℕ}
    (g : ∀ i x, dist (L.chart.wire.first m i x) x ≤ 2*b*L.T.step i*‖x‖)
    (i n : ℕ) (k : i ≤ n) (x : A) :
    dist (restrict (L := L) m (steps i) x) (restrict (L := L) m (steps n) x)
      ≤ 2*b*(L.T.stamp n-L.T.stamp i)*‖x‖ := by
  induction n,k using Nat.le_induction with
  | base => simp
  | succ n _ ih =>
    refine (dist_triangle _ (restrict (L := L) m (steps n) x) _).trans ?_
    have e : dist (restrict (L := L) m (steps n) x) (restrict (L := L) m (steps (n+1)) x)
        ≤ 2*b*L.T.step n*‖x‖ := by
      unfold restrict
      rw [Route.next,(StarAlgEquiv.isometry _).dist_eq,dist_comm]
      exact g _ _
    exact (add_le_add ih e).trans_eq (by rw [Ticks.step];ring)

end Signals
end Cone

namespace Cone
open Route
variable {u : ℝ} {L : Experiment A u} [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
namespace Signals
variable (K : Signals L)
variable (hu : 0 < u) (h : L.isolated)
include K hu h

/-- The same constant controls all localized readouts, arbitrary
numbers of returns and the inverse experiments in the affected region. -/
theorem strength (j : ℕ) :
    ∃ m, j < m ∧ ∃ b : ℝ, 0 < b ∧
    (∀ i, L.addr i < m → |(L.inlet i).frequency| ≤ b ∧
      |(L.inlet i).frequency| * L.chart.N i ≤ b) ∧
    ∀ x, K.seen j x →
    (∀ w, play (L := L) w x = restrict (L := L) m w x ∧
      (play (L := L) w).symm x = (restrict (L := L) m w).symm x) ∧
    ∀ i n, i ≤ n →
      max (dist (play (L := L) (steps i) x) (play (L := L) (steps n) x))
        (dist ((play (L := L) (steps i)).symm x) ((play (L := L) (steps n)).symm x))
      ≤ 2*b*(L.T.stamp n-L.T.stamp i)*‖x‖ := by
  obtain ⟨m,a,z⟩ := K.exact_cut h j
  obtain ⟨b,e,f,q⟩ := ceiling hu h m
  refine ⟨m,a,b,e,f,fun x g => ⟨z _ g,fun i n k => ?_⟩⟩
  rw [(z x g _).1,(z x g _).1,(z x g _).2,(z x g _).2]
  refine max_le (drift q _ _ k x) ?_
  let F := restrict (L := L) m (steps i)
  let G := restrict (L := L) m (steps n)
  change dist (F.symm x) (G.symm x) ≤ _
  rw [← (StarAlgEquiv.isometry G).dist_eq,StarAlgEquiv.apply_symm_apply,dist_comm]
  have v : dist (F (F.symm x)) (G (F.symm x)) ≤ 2*b*(L.T.stamp n-L.T.stamp i)*‖F.symm x‖ :=
    drift q _ _ k (F.symm x)
  rwa [StarAlgEquiv.apply_symm_apply,StarAlgEquiv.norm_map] at v

theorem conservation :
    ∃ F : Approx A, (∀ n, F.model n = play (L := L) (steps n)) ∧
      Function.Bijective F.pull ∧ determines F.pull ∧ F.preserved :=
  ⟨K.relay.experiment (K.barriers h) hu h.2,fun _ => rfl,
    K.relay.history (K.barriers h) hu h.2⟩

end Signals
end Cone

namespace Cone
open Intrinsic.Exchange Real
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
  [CompleteSpace E] [Nontrivial E]

/-- Data for a transfer of the label pair through a causal line.
Only the four physical arms and a bench are used at the output. -/
structure Recorder (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] [Nontrivial E] where
  u : ℝ
  reserve : 0 < u
  line : Experiment (Op E) u
  signals : Signals line
  isolated : line.isolated
  instrument : Bench (Op E)
  d : ℝ
  c : ℝ
  l : ℝ
  z : ℝ
  α : ℝ
  β : ℝ

namespace Recorder
variable (R : Recorder E)

def F := (R.signals.conservation R.reserve R.isolated).choose

theorem actual : (∀ n, R.F.model n = Signals.play (L := R.line) (steps n)) ∧
    Function.Bijective R.F.pull ∧ determines R.F.pull ∧ R.F.preserved :=
  (R.signals.conservation R.reserve R.isolated).choose_spec

def signal (D : Tag.Reading E) :=
  let C := R.instrument.channel ((D.rig.arms 1).load R.d R.c R.l R.z)
  ClosedChannel.gains R.F.pull (ray D.x) (ray D.y) (ray D.x) C R.α R.β

theorem decode (D : Tag.Reading E) : R.signal D = D.lab.I :=
  R.actual.2.2.2 _ _ _ _ _ _

theorem calibration (D : Tag.Reading E) :
    D.source = D.b+(53-24*√(1-2*R.signal D))*D.g := by
  rw [R.decode,D.prediction]

theorem direct (D : Tag.Reading E) :
    R.signal D = D.value R.instrument R.d R.c R.l R.z R.α R.β := by rw [R.decode,D.sum]

end Recorder
end Cone

namespace Cone
open Intrinsic.Exchange Real
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
  [CompleteSpace E] [Nontrivial E]
namespace Recorder
variable (R : Recorder E) {J : Set ℝ} {s t : ℝ}

theorem compare (Q : Recorder E) (U : Tag.Lab E J) (hs : s ∈ J) (ht : t ∈ J) :
    R.signal (U.read s hs) = Q.signal (U.read t ht) := by
  rw [R.decode,Q.decode,U.gain hs ht]

/-- Common prediction in a round universe. The reference may be
transmitted by a completely different line from the retest. -/
theorem round (Q : Recorder E) (U : Tag.Sphere E J) (hs : s ∈ J) (ht : t ∈ J)
    {G k : ℝ} (unit : 8*π*G = 1) (hk : 0 ≤ k) :
    let i := R.signal (U.lab.read s hs)
    i = Q.signal (U.lab.read t ht) ∧
    U.energy G k t = U.b (U.a t)+(53-24*√(1-2*i))*U.g (U.a t) ∧
    (U.a s = U.a t → U.energy G k s = U.energy G k t) := by
  intro i
  have predict (w : ℝ) (hw : w ∈ J) : U.energy G k w =
      U.b (U.a w)+(53-24*√(1-2*i))*U.g (U.a w) := by
    unfold i
    rw [R.direct]
    exact U.forecast unit hk hs hw _ _ _ _ _ _ _
  refine ⟨R.compare Q _ _ _,predict t ht,fun e => ?_⟩
  rw [predict s hs,predict t ht,e]

theorem directional (U : Rulers.Periods E J) (hs : s ∈ J) (ht : t ∈ J) (G k : ℝ) :
    let i := R.signal (U.R.read s hs)
    let y := U.y t
    let h := U.h t
    U.total G k t = U.infer G k t i ∧
    U.total G k t = Intrinsic.spatialLaw G k 1 1 (1/y.1) (1/y.2.1) (1/y.2.2)
      (h.1/y.1) (h.2.1/y.2.1) (h.2.2/y.2.2) 0 := by
  rw [R.direct]
  exact U.forecast hs ht _ _ _ _ _ _ _ _ _

end Recorder
end Cone

namespace Cone
open Intrinsic.Exchange Real
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
  [CompleteSpace E] [Nontrivial E]

namespace Recorder
open MeasureTheory
open scoped ENNReal
variable {X V : Type*} [MeasurableSpace X]
variable (R : X → Recorder E) {J : Set ℝ} (D : Rulers.Survey E X V J) {s t : ℝ}

def initial (s : ℝ) (hs : s ∈ J) (x : X) :=
  (R x).signal ((D.element x).read s hs)

theorem identity (hs : s ∈ J) : initial R D s hs = D.label s hs := by
  ext x
  exact (R x).decode _

theorem all_directions (hs : s ∈ J) (ht : t ∈ J) (k : ℝ) :
    D.reading (initial R D s hs) k t = D.rods.total D.G k t := by
  rw [identity,D.total hs ht]

omit [Nontrivial E] in
theorem fixed_label (hs : s ∈ J) (ht : t ∈ J) (o : IsOpen J) (q : IsPreconnected J)
    (h : D.atRest) (k : ℝ) (i : X → ℝ) :
    D.reading i k s = D.reading i k t := by
  have f := D.stationary o q h
  have e : D.rods.length s = D.rods.length t := by
    funext x v
    exact f s hs t ht x v
  obtain ⟨m,z⟩ := D.rods.rigid o f hs ht
  rw [Rulers.Survey.reading,Rulers.Survey.reading,m]
  apply congrArg (Intrinsic.bulk _)
  funext x
  simp only [Rulers.Survey.panel,Rulers.Survey.normal,Rulers.Survey.prediction,e,z]

theorem static (hs : s ∈ J) (ht : t ∈ J) (o : IsOpen J) (q : IsPreconnected J)
    (h : D.atRest) (k : ℝ) :
    let read := D.reading (initial R D s hs) k
    read s = read t ∧ D.rods.total D.G k s = D.rods.total D.G k t := by
  intro read
  have e : read s = read t := fixed_label D hs ht o q h k _
  exact ⟨e,(all_directions R D hs hs k).symm.trans (e.trans (all_directions R D hs ht k))⟩

end Recorder
end Cone

end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Cone.EndChart.incoming
#print axioms SymmetryOrder.Controller.Cone.EndChart.farther
#print axioms SymmetryOrder.Controller.Cone.EndChart.increasing
#print axioms SymmetryOrder.Controller.Cone.EndChart.tends
#print axioms SymmetryOrder.Controller.Cone.EndChart.cauchy
#print axioms SymmetryOrder.Controller.Cone.EndChart.projected
#print axioms SymmetryOrder.Controller.Cone.EndChart.extreme
#print axioms SymmetryOrder.Controller.Cone.Experiment.sample
#print axioms SymmetryOrder.Controller.Cone.Signals.barriers
#print axioms SymmetryOrder.Controller.Cone.Signals.exact_cut
#print axioms SymmetryOrder.Controller.Cone.Signals.ceiling
#print axioms SymmetryOrder.Controller.Cone.Signals.drift
#print axioms SymmetryOrder.Controller.Cone.Signals.strength
#print axioms SymmetryOrder.Controller.Cone.Signals.conservation
#print axioms SymmetryOrder.Controller.Cone.Recorder.actual
#print axioms SymmetryOrder.Controller.Cone.Recorder.decode
#print axioms SymmetryOrder.Controller.Cone.Recorder.calibration
#print axioms SymmetryOrder.Controller.Cone.Recorder.direct
#print axioms SymmetryOrder.Controller.Cone.Recorder.compare
#print axioms SymmetryOrder.Controller.Cone.Recorder.round
#print axioms SymmetryOrder.Controller.Cone.Recorder.directional
#print axioms SymmetryOrder.Controller.Cone.Recorder.identity
#print axioms SymmetryOrder.Controller.Cone.Recorder.all_directions
#print axioms SymmetryOrder.Controller.Cone.Recorder.fixed_label
#print axioms SymmetryOrder.Controller.Cone.Recorder.static
