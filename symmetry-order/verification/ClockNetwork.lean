import ElasticClock

/-!
# Finite signal reach on locally finite networks

There is no prescribed radial coordinate, dimension or uniform lower
delay. Only the links at each single vertex have to be finite. We test
coverage by timing paths and prove its equivalence both to finite
reachable sets and to the existence of a proper optical function.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Network

/-- A link may have more than two terminals. Its crossing cost is a
lower time bound for any detectable transfer on this link. -/
structure Layout where
  foot : ℕ → Set ℕ
  small : ∀ e, (foot e).Finite
  localLinks : ∀ v, {e | v ∈ foot e}.Finite
  delay : ℕ → ℝ
  pos : ∀ e, 0 < delay e

namespace Layout
variable (G : Layout)

def links (S : Set ℕ) : Set ℕ := {e | ∃ v ∈ S, v ∈ G.foot e}

theorem finite_links {S : Set ℕ} (h : S.Finite) : (G.links S).Finite := by
  refine (h.biUnion (fun v _ => G.localLinks v)).subset ?_
  rintro e ⟨v,hv,he⟩
  exact mem_biUnion hv he

/-- One step looking upstream, at the calibrated cost. The second
coordinate records the remaining time before the initial cut. -/
def earlier (y x : ℕ × ℝ) :=
  ∃ e, x.1 ∈ G.foot e ∧ y.1 ∈ G.foot e ∧
    y.2 = x.2 - G.delay e ∧ 0 ≤ y.2

def covered := ∀ p : ℕ → ℕ × ℝ, ∃ i, ¬G.earlier (p (i+1)) (p i)

theorem wellFounded (h : G.covered) : WellFounded G.earlier := by
  refine wellFounded_iff_isEmpty_descending_chain.mpr ⟨?_⟩
  rintro ⟨p,hp⟩
  obtain ⟨n,hn⟩ := h p
  exact hn (hp n)

inductive Reach : ℕ → ℝ → ℕ → Prop where
  | here {v t} (time : 0 ≤ t) : Reach v t v
  | step {v w e t z} (start : v ∈ G.foot e) (stop : w ∈ G.foot e)
      (tail : Reach w (t - G.delay e) z) : Reach v t z

variable {G} {v w z e : ℕ} {t r : ℝ}

theorem Reach.time (h : G.Reach v t w) : 0 ≤ t := by
  induction h with
  | here a => exact a
  | @step _ _ i _ _ _ _ _ ih => exact (G.pos i).le.trans (sub_nonneg.mp ih)

theorem Reach.mono (h : G.Reach v t w) (a : t ≤ r) : G.Reach v r w := by
  induction h generalizing r with
  | here b => exact .here (b.trans a)
  | step b c _ ih => exact .step b c (ih (sub_le_sub a le_rfl))

theorem Reach.follow (h : G.Reach v t w) (a : w ∈ G.foot e)
    (b : z ∈ G.foot e) (c : G.delay e ≤ r) : G.Reach v (t+r) z := by
  induction h with
  | here u => exact .step a b (.here (by linarith))
  | @step x y i s _ d f _ ih =>
    apply Reach.step d f
    rw [show s+r-G.delay i = s-G.delay i+r by ring]
    exact ih a

variable (G)

def ball (S : Set ℕ) (t : ℝ) : Set ℕ := {w | ∃ v ∈ S, G.Reach v t w}

theorem within (S : Set ℕ) (ht : 0 ≤ t) : S ⊆ G.ball S t :=
  fun v a => ⟨v,a,.here ht⟩

theorem more (S : Set ℕ) (h : t ≤ r) : G.ball S t ⊆ G.ball S r := by
  rintro z ⟨x,hx,p⟩
  exact ⟨x,hx,p.mono h⟩

theorem extend (S : Set ℕ) (h : e ∈ G.links (G.ball S t))
    (a : G.delay e ≤ r) : G.foot e ⊆ G.ball S (t+r) := by
  obtain ⟨x,⟨v,hv,p⟩,hx⟩ := h
  exact fun _ hz => ⟨v,hv,p.follow hx hz a⟩

/-- Finite branching plus clock coverage suffices, even at a vertex
where subsequent links have arbitrarily small delays. -/
theorem finite_from (h : G.covered) (p : ℕ × ℝ) :
    {z | G.Reach p.1 p.2 z}.Finite := by
  induction p using (G.wellFounded h).induction with
  | h p ih =>
    let E := {i | p.1 ∈ G.foot i ∧ 0 ≤ p.2 - G.delay i}
    have a : E.Finite := (G.localLinks p.1).subset (fun _ h => h.1)
    have b : (⋃ i ∈ E, ⋃ y ∈ G.foot i, {z | G.Reach y (p.2-G.delay i) z}).Finite :=
      a.biUnion (fun i hi => (G.small i).biUnion (fun y hy =>
        ih (y,p.2-G.delay i) ⟨i,hi.1,hy,rfl,hi.2⟩))
    apply (b.insert p.1).subset
    intro z hz
    change G.Reach p.1 p.2 z at hz
    cases hz with
    | here _ => exact mem_insert _ _
    | step hv hw tail =>
      exact mem_insert_of_mem _ (mem_biUnion (show _ ∈ E from ⟨hv,tail.time⟩)
        (mem_biUnion hw tail))

theorem finite_ball (h : G.covered) {S : Set ℕ} (a : S.Finite) (t : ℝ) :
    (G.ball S t).Finite := by
  refine (a.biUnion (fun v _ => G.finite_from h (v,t))).subset ?_
  rintro z ⟨x,hx,p⟩
  exact mem_biUnion hx p

/-- A positive delay bound is only needed on the finite set of
contacts accessible to this experiment. -/
theorem delay_floor {S : Set ℕ} (h : S.Finite) :
    ∃ d : ℝ, 0 < d ∧ ∀ e ∈ G.links S, d ≤ G.delay e := by
  rcases (G.links S).eq_empty_or_nonempty with a|a
  · exact ⟨1,one_pos,by simp only [a,notMem_empty,IsEmpty.forall_iff,implies_true]⟩
  obtain ⟨i,_,u⟩ := (G.finite_links h).exists_minimalFor G.delay _ a
  refine ⟨_,G.pos i,fun e he => le_of_not_gt (fun g => ?_)⟩
  exact g.not_ge (u he g.le)

theorem coverage (h : ∀ v t, (G.ball {v} t).Finite) : G.covered := by
  intro p
  by_contra! hp
  have tm (i : ℕ) : 0 ≤ (p i).2 := by
    obtain ⟨e,_,_,b,c⟩ := hp i
    linarith [G.pos e]
  let t := (p 0).2
  let S := G.ball {(p 0).1} t
  have hit (n : ℕ) : G.Reach (p 0).1 (t-(p n).2) (p n).1 := by
    induction n with
    | zero => exact .here (sub_nonneg.mpr le_rfl)
    | succ n ih =>
      obtain ⟨e,a,b,c,_⟩ := hp n
      rw [show t-(p (n+1)).2 = t-(p n).2+G.delay e by linarith]
      exact ih.follow a b le_rfl
  have stay (n : ℕ) : (p n).1 ∈ S :=
    ⟨(p 0).1,rfl,(hit n).mono (sub_le_self _ (tm n))⟩
  obtain ⟨d,hd,price⟩ := G.delay_floor (h (p 0).1 t)
  have cost (n : ℕ) : (n:ℝ)*d + (p n).2 ≤ t := by
    induction n with
    | zero => simp [t]
    | succ n ih =>
      obtain ⟨e,a,_,b,_⟩ := hp n
      push_cast
      linarith [price e ⟨_,stay n,a⟩]
  obtain ⟨n,hn⟩ := exists_nat_gt (t/d)
  exact ((div_lt_iff₀ hd).mp hn).not_ge (by linarith [tm n,cost n])

theorem coverage_iff : G.covered ↔ ∀ v t, (G.ball {v} t).Finite :=
  ⟨fun h v t => G.finite_ball h (finite_singleton v) t,G.coverage⟩

/-- A scalar clock comparison. The function may have unbounded
multiplicities at successive levels and need not be a coordinate. -/
def witness (f : ℕ → ℝ) :=
  (∀ r, {v | f v ≤ r}.Finite) ∧
  ∀ e, ∀ v ∈ G.foot e, ∀ w ∈ G.foot e, f w ≤ f v + G.delay e

theorem test {f : ℕ → ℝ} (h : G.witness f) : G.covered := by
  have reach {x t z} (r : G.Reach x t z) : f z ≤ f x + t := by
    induction r with
    | here a => exact le_add_of_nonneg_right a
    | @step v w i _ _ a b _ ih => linarith [h.2 i v a w b]
  apply G.coverage
  intro v t
  refine (h.1 (f v + t)).subset ?_
  rintro z ⟨x,hx,p⟩
  obtain rfl : x = v := hx
  exact reach p

/-- Start at any vertex v, paying v clock units, then walk. This
produces a comparison function even on disconnected networks. -/
def fares (z : ℕ) : Set ℝ := {r | ∃ v t, G.Reach v t z ∧ r = (v:ℝ) + t}

theorem available (z : ℕ) : (G.fares z).Nonempty :=
  ⟨_,z,0,.here le_rfl,rfl⟩

theorem floor (z : ℕ) : BddBelow (G.fares z) := by
  refine ⟨0,?_⟩
  rintro _ ⟨v,t,p,rfl⟩
  exact add_nonneg (Nat.cast_nonneg _) p.time

def level (z : ℕ) := sInf (G.fares z)

theorem bound (h : G.covered) (r : ℝ) : {z | G.level z ≤ r}.Finite := by
  obtain ⟨n,hn⟩ := exists_nat_gt r
  apply (G.finite_ball h (finite_lt_nat n) (n:ℝ)).subset
  intro z hz
  have a : sInf (G.fares z) < n := lt_of_le_of_lt hz hn
  obtain ⟨_,⟨v,t,p,rfl⟩,b⟩ := exists_lt_of_csInf_lt (G.available z) a
  have c : (v:ℝ) < n := lt_of_le_of_lt (le_add_of_nonneg_right p.time) b
  exact ⟨v,show v < n by exact_mod_cast c,p.mono (by linarith [Nat.cast_nonneg (α := ℝ) v])⟩

theorem edge {i v w} (a : v ∈ G.foot i) (b : w ∈ G.foot i) :
    G.level w ≤ G.level v + G.delay i := by
  rw [← sub_le_iff_le_add]
  apply le_csInf (G.available v)
  rintro _ ⟨x,t,p,rfl⟩
  rw [sub_le_iff_le_add,add_assoc]
  exact csInf_le (G.floor w) ⟨x,_,p.follow a b le_rfl,rfl⟩

theorem witnessed : G.covered ↔ ∃ f, G.witness f :=
  ⟨fun h => ⟨G.level,G.bound h,fun _ _ a _ b => G.edge a b⟩,
    fun ⟨_,h⟩ => G.test h⟩

end Layout

/-- Local observable algebras, with locality at disjoint supports.
No rate, propagation estimate or time evolution is part of this data. -/
structure Local (A : Type*) [CStarAlgebra A] where
  atSites : Set ℕ → StarSubalgebra ℂ A
  isotony : Monotone atSites
  separate : ∀ {S U}, Disjoint S U →
    ∀ {x y}, x ∈ atSites S → y ∈ atSites U → Commute x y
  probes : Dense {x : A | ∃ S, S.Finite ∧ x ∈ atSites S}

namespace Local
variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
variable (D : Local A) (B : Turn A) {S : Set ℕ}

theorem invariant (h : B.z ∈ D.atSites S) {x : A} (a : x ∈ D.atSites S) :
    B.act x ∈ D.atSites S := by
  have r : B.rotor ∈ D.atSites S := by
    rw [Turn.rotor,ClosedChannel.Pulse.gate]
    apply add_mem
    · exact (D.atSites S).smul_mem (one_mem _) _
    · exact (D.atSites S).smul_mem h _
  rw [Turn.compute,Turn.read]
  exact mul_mem (mul_mem (star_mem r) a) r

theorem restore (f : ∀ x, x ∈ D.atSites S → B.act x ∈ D.atSites S)
    {x : A} (a : x ∈ D.atSites S) : B.act.symm x ∈ D.atSites S := by
  rw [Cone.back]
  exact sub_mem (f _ (f _ a)) ((D.atSites S).smul_mem (sub_mem (f _ a) a) _)

end Local

/-- The support rules for one layer, with arbitrarily many active
contacts. A short contact can act within a local algebra. -/
structure Layer (G : Layout) (D : Local A) (dt : ℝ) where
  gate : ℕ → Auto A
  use : ℕ → Set ℕ
  contained : ∀ e, use e ⊆ G.foot e
  parallel : ∀ e j, e ≠ j → Disjoint (use e) (use j)
  swaps : ∀ e j x, gate e (gate j x) = gate j (gate e x)
  fixed : ∀ e S, Disjoint S (use e) → ∀ x, x ∈ D.atSites S → gate e x = x
  within : ∀ e S, use e ⊆ S → ∀ x, x ∈ D.atSites S → gate e x ∈ D.atSites S
  brief : ∀ e, dt < G.delay e → ∀ S x, x ∈ D.atSites S → gate e x ∈ D.atSites S

namespace Layer
open Route
variable {G : Layout} {D : Local A} {dt : ℝ} (L : Layer G D dt)

/-- In a matching, links not meeting the initial support cannot
propagate a signal received during this same tick. Discarding any
number of such links has exactly zero effect. -/
theorem sweep {S U : Set ℕ} (sub : S ⊆ U)
    (keep : ℕ → Bool) (ok : ∀ i ∈ G.links S, keep i = true)
    (w : List ℕ) (nd : w.Nodup)
    (spread : ∀ i ∈ w, i ∈ G.links S → G.delay i ≤ dt → L.use i ⊆ U)
    {x : A} (hx : x ∈ D.atSites S) :
    run L.gate w x ∈ D.atSites U ∧
    run L.gate w x = run L.gate (w.filter keep) x := by
  induction w generalizing U with
  | nil => exact ⟨D.isotony sub hx,rfl⟩
  | cons e w ih =>
    obtain ⟨ne,nw⟩ := List.nodup_cons.mp nd
    have tail := fun i (hi : i ∈ w) => spread i (List.mem_cons_of_mem _ hi)
    by_cases sep : Disjoint S (L.use e)
    · have a : S ⊆ U \ L.use e := fun _ h => ⟨sub h,fun he => Set.disjoint_left.mp sep h he⟩
      have b : ∀ i ∈ w, i ∈ G.links S → G.delay i ≤ dt → L.use i ⊆ U \ L.use e := by
        intro i hi gi ti v hv
        have f : i ≠ e := fun r => ne (r ▸ hi)
        exact ⟨tail i hi gi ti hv,fun he => Set.disjoint_left.mp (L.parallel _ _ f) hv he⟩
      obtain ⟨p,q⟩ := ih a nw b
      have k := L.fixed e _ disjoint_sdiff_left _ p
      rw [cons,k,List.filter_cons]
      refine ⟨D.isotony (show U \ L.use e ⊆ U from fun _ h => h.1) p,?_⟩
      split
      · rw [cons,← q,k]
      · exact q
    · obtain ⟨v,vs,ve⟩ := Set.not_disjoint_iff.mp sep
      have he : e ∈ G.links S := ⟨v,vs,L.contained e ve⟩
      obtain ⟨p,q⟩ := ih sub nw tail
      rw [cons,List.filter_cons,if_pos (ok e he),cons,← q]
      refine ⟨?_,rfl⟩
      rcases lt_or_ge dt (G.delay e) with a|a
      · exact L.brief e a _ _ p
      · exact L.within e _ (spread e List.mem_cons_self he a) _ p

theorem switch {w v : List ℕ} (p : w.Perm v) (x : A) :
    run L.gate w x = run L.gate v x := by
  induction p with
  | nil => rfl
  | cons _ _ ih => rw [cons,cons,ih]
  | swap => exact L.swaps _ _ _
  | trans _ _ a b => exact a.trans b

/-- Any two finite scans containing all incident links agree.
No relation between the two orderings or the remote ends is needed. -/
theorem scan {S : Set ℕ} {t : ℝ} (ht : 0 ≤ dt)
    {w v : List ℕ} (nw : w.Nodup) (nv : v.Nodup)
    (hw : ∀ i ∈ G.links (G.ball S t), i ∈ w)
    (hv : ∀ i ∈ G.links (G.ball S t), i ∈ v)
    {x : A} (hx : x ∈ D.atSites (G.ball S t)) :
    run L.gate w x ∈ D.atSites (G.ball S (t+dt)) ∧
    run L.gate w x = run L.gate v x := by
  classical
  let E := G.links (G.ball S t)
  let keep := fun i => decide (i ∈ E)
  have action (l : List ℕ) (nl : l.Nodup) :=
    L.sweep (G.more S (le_add_of_nonneg_right ht)) keep
      (fun _ a => decide_eq_true a) l nl
      (fun i _ a b => (L.contained i).trans (G.extend S a b)) hx
  have p : (w.filter keep).Perm (v.filter keep) := by
    apply List.perm_ext_iff_of_nodup (nw.filter _) (nv.filter _) |>.mpr
    intro i
    simp only [List.mem_filter,keep,decide_eq_true_eq]
    exact ⟨fun a => ⟨hv i a.2,a.2⟩,fun a => ⟨hw i a.2,a.2⟩⟩
  exact ⟨(action w nw).1,(action w nw).2.trans
    ((L.switch p _).trans (action v nv).2.symm)⟩

end Layer

/-- Each vertex can be used by at most one contact in a tick. Empty
active supports allow identity contacts. A detectable spread in a
single tick must respect the travel time. No inverse signal postulate
or bound on the number of simultaneous contacts is supplied. -/
structure Array (A : Type*) [CStarAlgebra A] [Nontrivial A] [PartialOrder A]
    [StarOrderedRing A] (u : ℝ) where
  G : Layout
  D : Local A
  T : Ticks
  port : ℕ → ℕ → Contact A u
  log : ∀ e, Pointer.Certificate T (fun i => port i e)
  area : ℕ → ℕ → Set ℕ
  sits : ∀ i e, area i e ⊆ G.foot e
  matching : ∀ i e j, e ≠ j → Disjoint (area i e) (area i j)
  support : ∀ i e, (port i e).source.B ∈ D.atSites (area i e)
  signal : ∀ i e S x, x ∈ D.atSites S →
    star (port i e).pulse * x * (port i e).pulse ∉ D.atSites S →
    G.delay e ≤ T.step i
  N : ℕ → ℕ → ℝ
  future : ∀ i e, 0 < N i e
  tick : ∀ i e, (port i e).h = N i e * T.step i
  source : ℕ → ℝ → ℝ
  lapse : ℕ → ℝ → ℝ
  regular : ∀ e, ContinuousOn (source e) T.span ∧ ContinuousOn (lapse e) T.span
  reads : ∀ i e, (port i e).cell.mass ≤ source e (T.stamp i)
  mean : ∀ i e, N i e ≤ lapse e (T.stamp i)

namespace Array
variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
open Route
variable {u : ℝ} (P : Array A u)

def isolated := P.G.covered ∧ ∀ i e, (P.port i e).port = 0

def act (i e : ℕ) := (P.port i e).turn.act

theorem physical (i e : ℕ) (x : A) :
    P.act i e x = star (P.port i e).pulse * x * (P.port i e).pulse := by
  rw [act,Turn.compute,Contact.read_pulse]

theorem supported (i e : ℕ) : (P.port i e).turn.z ∈ P.D.atSites (P.area i e) := by
  simp only [Contact.turn]
  split
  · exact P.support _ _
  · exact neg_mem (P.support _ _)

theorem fixed (i e : ℕ) (S : Set ℕ) (h : Disjoint S (P.area i e))
    (x : A) (hx : x ∈ P.D.atSites S) : P.act i e x = x := by
  rw [act,Turn.compute]
  exact Turn.fixes _ (P.D.separate h hx (P.supported _ _))

theorem stable (i e : ℕ) (S : Set ℕ) (h : P.area i e ⊆ S)
    (x : A) (hx : x ∈ P.D.atSites S) : P.act i e x ∈ P.D.atSites S :=
  P.D.invariant _ (P.D.isotony h (P.supported i e)) hx

theorem brief (i e : ℕ) (a : P.T.step i < P.G.delay e) (S : Set ℕ)
    (x : A) (hx : x ∈ P.D.atSites S) : P.act i e x ∈ P.D.atSites S := by
  rw [P.physical]
  exact of_not_not fun h => a.not_ge (P.signal _ _ _ _ hx h)

theorem swap (i e j : ℕ) (x : A) :
    P.act i e (P.act i j x) = P.act i j (P.act i e x) := by
  by_cases h : e = j
  · subst j
    rfl
  have a := P.fixed i j _ (P.matching i e j h) _ (P.supported i e)
  rw [act,Turn.compute,Turn.compute (P.port i e).turn]
  exact Turn.switches _ _ a x

def front (i : ℕ) : Layer P.G P.D (P.T.step i) where
  gate := P.act i
  use := P.area i
  contained := P.sits i
  parallel := P.matching i
  swaps := P.swap i
  fixed := P.fixed i
  within := P.stable i
  brief := P.brief i

def back (i : ℕ) : Layer P.G P.D (P.T.step i) where
  gate e := (P.act i e).symm
  use := P.area i
  contained := P.sits i
  parallel := P.matching i
  swaps e j := commute_back _ _ (P.swap i e j)
  fixed e S h _ hx := (congrArg (P.act i e).symm (P.fixed i e S h _ hx)).symm.trans
    (StarAlgEquiv.symm_apply_apply _ _)
  within e S h _ hx := P.D.restore (P.port i e).turn (P.stable i e S h) hx
  brief e a S _ hx := P.D.restore (P.port i e).turn (P.brief i e a S) hx

end Array

def spans (t : ℕ → ℝ) (l : List ℕ) := (l.map t).sum

theorem spans_nn {T : Ticks} (l : List ℕ) : 0 ≤ spans T.step l := by
  induction l with
  | nil => exact le_rfl
  | cons i l ih => exact add_nonneg (T.step_nn i) ih

theorem span_steps (T : Ticks) (n : ℕ) : spans T.step (steps n) ≤ T.length := by
  have a (l : ℕ) : spans T.step (steps l) = T.stamp l - T.stamp 0 := by
    induction l with
    | zero => simp [spans,steps]
    | succ l ih =>
      rw [next_step,spans,List.map_append,List.sum_append,← spans,ih]
      simp only [List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,add_zero,Ticks.step]
      ring
  rw [a]
  exact sub_le_sub (T.before _) le_rfl

theorem span_reverse (T : Ticks) (l : List ℕ) : spans T.step l.reverse = spans T.step l := by
  simp [spans]

/-- A scan lists each retained link once per layer. The order and
the choice away from the experiment may vary between layers. -/
def sees (K : Set ℕ) (a : ℕ → List ℕ) :=
  ∀ i, (a i).Nodup ∧ ∀ e ∈ K, e ∈ a i

theorem sees_rev {K : Set ℕ} {a : ℕ → List ℕ} (h : sees K a) :
    sees K (fun i => (a i).reverse) :=
  fun i => ⟨List.nodup_reverse.mpr (h i).1,fun j hj => List.mem_reverse.mpr ((h i).2 j hj)⟩

namespace Layer
open Route
variable {G : Layout} {D : Local A} {T : Ticks}
  (F : ∀ i, Layer G D (T.step i))

def gates (a : ℕ → List ℕ) (i : ℕ) := run (F i).gate (a i)

theorem pass {S : Set ℕ} {a b : ℕ → List ℕ}
    (ha : sees (G.links (G.ball S T.length)) a)
    (hb : sees (G.links (G.ball S T.length)) b)
    {l : List ℕ} (hl : spans T.step l ≤ T.length)
    {x : A} (hx : x ∈ D.atSites S) :
    run (gates F a) l x ∈ D.atSites (G.ball S (spans T.step l)) ∧
    run (gates F a) l x = run (gates F b) l x := by
  induction l with
  | nil => exact ⟨D.isotony (G.within _ (spans_nn [])) hx,rfl⟩
  | cons i l ih =>
    have m : spans T.step (i::l) = spans T.step l + T.step i := add_comm _ _
    have z := (le_add_of_nonneg_right (a := spans T.step l) (T.step_nn i)).trans
      (m.symm.le.trans hl)
    have sub : G.links (G.ball S (spans T.step l)) ⊆ G.links (G.ball S T.length) := by
      rintro e ⟨w,hw,he⟩
      exact ⟨w,G.more S z hw,he⟩
    obtain ⟨u,v⟩ := ih z
    rw [cons,cons,m,← v]
    exact (F i).scan (T.step_nn i) (ha i).1 (hb i).1
      (fun e h => (ha i).2 e (sub h)) (fun e h => (hb i).2 e (sub h)) u

end Layer

namespace Array
variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
open Route
variable {u : ℝ} (P : Array A u)

def near (S : Set ℕ) := P.G.links (P.G.ball S P.T.length)

def trace (a : ℕ → List ℕ) (n : ℕ) :=
  run (Layer.gates P.front a) (steps n)

theorem finite_near (h : P.isolated) {S : Set ℕ} (hs : S.Finite) :
    (P.near S).Finite := P.G.finite_links (P.G.finite_ball h.1 hs _)

theorem reverse (a : ℕ → List ℕ) (n : ℕ) (x : A) :
    (P.trace a n).symm x = run (Layer.gates P.back (fun i => (a i).reverse))
      (steps n).reverse x := by
  rw [trace,← Route.inverse]
  suffices r : (fun i => (Layer.gates P.front a i).symm) =
      Layer.gates P.back (fun i => (a i).reverse) by rw [r]
  funext i
  ext y
  exact (Route.inverse (P.act i) _ y).symm

theorem two_scans {S : Set ℕ} {a b : ℕ → List ℕ} (ha : sees (P.near S) a)
    (hb : sees (P.near S) b) {x : A} (h : x ∈ P.D.atSites S) (n : ℕ) :
    P.trace a n x = P.trace b n x ∧ (P.trace a n).symm x = (P.trace b n).symm x := by
  refine ⟨(Layer.pass P.front ha hb (span_steps _ n) h).2,?_⟩
  rw [P.reverse,P.reverse]
  exact (Layer.pass P.back (sees_rev ha) (sees_rev hb)
    (by rw [span_reverse];exact span_steps _ n) h).2

end Array

namespace Array
open Route
variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
variable {u : ℝ} (P : Array A u)

def cap (hu : 0 ≤ u) (e : ℕ) := P.T.peak (P.source e) * P.T.peak (P.lapse e) / (P.log e).floor hu

variable (hu : 0 ≤ u) (h : P.isolated)
include hu in
theorem positive (e : ℕ) : 0 < P.cap hu e :=
  div_pos (mul_pos (P.T.positive _) (P.T.positive _)) ((P.log e).positive hu)

include hu h

theorem ceiling (i e : ℕ) :
    |(P.port i e).frequency| ≤ P.cap hu e ∧
    |(P.port i e).frequency| * P.N i e ≤ P.cap hu e := by
  have a := ((P.log e).rate hu i (h.2 i e)).trans
    (div_le_div_of_nonneg_right ((P.reads i e).trans
      (P.T.maximum (P.regular e).1 (P.T.stamp_mem i))) ((P.log e).positive hu).le)
  have b (t : ℝ) (t0 : 0 ≤ t) (t1 : t ≤ P.T.peak (P.lapse e)) :
      |(P.port i e).frequency| * t ≤ P.cap hu e :=
    (mul_le_mul a t1 t0 (div_nonneg (P.T.positive _).le ((P.log e).positive hu).le)).trans_eq (by rw [cap];ring)
  exact ⟨by simpa only [mul_one] using b 1 one_pos.le (le_max_left ..),
    b _ (P.future i e).le ((P.mean i e).trans (P.T.maximum (P.regular e).2 (P.T.stamp_mem i)))⟩

theorem jump (i e : ℕ) (x : A) :
    dist (P.act i e x) x ≤ 2 * P.cap hu e * P.T.step i * ‖x‖ := by
  rw [act,Turn.compute]
  apply (Turn.jump _ _).trans
  apply mul_le_mul_of_nonneg_right _ (norm_nonneg _)
  change 2 * (|(P.port i e).frequency| * (P.port i e).h) ≤ _
  rw [P.tick,← mul_assoc |(P.port i e).frequency|,← mul_assoc]
  exact mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left (P.ceiling hu h i e).2 (by norm_num)) (P.T.step_nn i)

theorem single (w : List ℕ) (i : ℕ) (x : A) :
    dist (run (P.act i) w x) x ≤ 2 * spans (P.cap hu) w * P.T.step i * ‖x‖ := by
  induction w with
  | nil => simp [spans]
  | cons e w ih =>
    rw [cons]
    refine (dist_triangle _ (P.act i e x) _).trans ?_
    rw [(StarAlgEquiv.isometry _).dist_eq]
    refine (add_le_add ih (P.jump hu h i e x)).trans_eq ?_
    simp only [spans,List.map_cons,List.sum_cons]
    ring

def cut (m : ℕ) := P.trace (fun _ => List.range m)

theorem regular_cut (m : ℕ) : tuned (P.cut m) := by
  have a (l : List ℕ) : 0 ≤ spans (P.cap hu) l := by
    induction l with
    | nil => exact le_rfl
    | cons i l ih => exact add_nonneg (P.positive hu i).le ih
  apply P.T.resolution _ (mul_nonneg (by norm_num : (0:ℝ) ≤ 2) (a (List.range m)))
  intro i x
  unfold cut trace
  rw [Route.next,(StarAlgEquiv.isometry _).dist_eq]
  exact P.single hu h _ _ _

theorem strength {S : Set ℕ} (hs : S.Finite) :
    ∃ K : Set ℕ, K.Finite ∧
      (∃ c : ℝ, 0 < c ∧ ∀ i, ∀ e ∈ K, |(P.port i e).frequency| ≤ c ∧
        |(P.port i e).frequency| * P.N i e ≤ c) ∧
      ∀ {a b}, sees K a → sees K b → ∀ x ∈ P.D.atSites S, ∀ n,
        P.trace a n x = P.trace b n x ∧ (P.trace a n).symm x = (P.trace b n).symm x := by
  have fin := P.finite_near h hs
  obtain ⟨c,hc⟩ := (fin.image (P.cap hu)).bddAbove
  refine ⟨P.near S,fin,⟨max 1 c,one_pos.trans_le (le_max_left ..),?_⟩,
    fun {a b} ha hb _ hx n => P.two_scans ha hb hx n⟩
  intro i e he
  have t := (hc (mem_image_of_mem (P.cap hu) he)).trans (le_max_right 1 _)
  exact ⟨(P.ceiling hu h i e).1.trans t,(P.ceiling hu h i e).2.trans t⟩

end Array

/-- A schedule of finite scans. Only finitely many named links
at a time must eventually be present across the layers. -/
def exhaustive (a : ℕ → ℕ → List ℕ) :=
  ∀ K : Set ℕ, K.Finite → ∀ᶠ n : ℕ in atTop, sees K (a n)

def natural (m _ : ℕ) := List.range m

theorem grows : exhaustive natural := by
  intro K h
  obtain ⟨b,hb⟩ := h.bddAbove
  filter_upwards [eventually_gt_atTop b] with m hm
  exact fun _ => ⟨List.nodup_range,fun e he => List.mem_range.mpr ((hb he).trans_lt hm)⟩

theorem eventual_copy {f g : ℕ → A} (c : CauchySeq f) (h : ∀ᶠ i in atTop, f i = g i) :
    CauchySeq g := by
  obtain ⟨x,hx⟩ := cauchySeq_tendsto_of_complete c
  exact (hx.congr' h).cauchySeq

namespace Array
open Route
variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
variable {u : ℝ} (P : Array A u)

def diagonal (m : ℕ) := P.cut m m

variable (hu : 0 ≤ u) (h : P.isolated)

include h in
theorem stable_cut {S : Set ℕ} (hs : S.Finite) :
    ∃ m, ∀ x ∈ P.D.atSites S, ∀ n ≥ m,
      P.cut m n x = P.diagonal n x ∧ (P.cut m n).symm x = (P.diagonal n).symm x := by
  obtain ⟨m,p⟩ := eventually_atTop.1 (grows _ (P.finite_near h hs))
  exact ⟨m,fun _ hx n hn => P.two_scans (p m le_rfl) (p n hn) hx n⟩

include hu h

theorem direct (x : A) : CauchySeq (fun n => P.diagonal n x) := by
  refine dense_extension P.diagonal P.D.probes ?_ x
  rintro y ⟨S,hs,hx⟩
  obtain ⟨m,hm⟩ := P.stable_cut h hs
  exact eventual_copy (tuned_regular (P.regular_cut hu h m) y)
    ((eventually_ge_atTop m).mono (fun n hn => (hm y hx n hn).1))

theorem reversed (x : A) : CauchySeq (fun n => (P.diagonal n).symm x) := by
  refine dense_extension (fun n => (P.diagonal n).symm) P.D.probes ?_ x
  rintro y ⟨S,hs,hx⟩
  obtain ⟨m,hm⟩ := P.stable_cut h hs
  exact eventual_copy (tuned_regular (tuned_back (P.regular_cut hu h m)) y)
    ((eventually_ge_atTop m).mono (fun n hn => (hm y hx n hn).2))

def system : Approx A := ⟨P.diagonal,P.direct hu h⟩

theorem bijective : Function.Bijective (P.system hu h).pull :=
  recovery _ (P.reversed hu h)

def transport : Auto A := Propagation.equiv _ (P.bijective hu h)

theorem forward (x : A) :
    Tendsto (fun n => P.diagonal n x) atTop (𝓝 (P.transport hu h x)) :=
  (P.system hu h).point _

theorem history : determines (P.system hu h).pull ∧ (P.system hu h).preserved :=
  let a : (P.system hu h).preserved := ClosedChannel.value _ (P.bijective hu h)
  ⟨(P.system hu h).faithful a,a⟩

theorem past (p q : State A) (a : agree (P.system hu h).pull p q)
    (earlier : A →⋆ₐ[ℝ] A) (x : selfAdjoint A) :
    p.ev (earlier x) = q.ev (earlier x) :=
  (P.history hu h).1 _ _ a (Tomography.image earlier x)

end Array

namespace Array
open Route
variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
variable {u : ℝ} (P : Array A u)

variable (hu : 0 ≤ u) (h : P.isolated)

theorem locality (h : P.isolated) (x : A) {ε : ℝ} (p : 0 < ε) :
    ∃ K : Set ℕ, K.Finite ∧
      ∀ {a b}, sees K a → sees K b → ∀ n,
        dist (P.trace a n x) (P.trace b n x) < ε ∧
        dist ((P.trace a n).symm x) ((P.trace b n).symm x) < ε := by
  obtain ⟨y,⟨S,hs,hy⟩,e⟩ := P.D.probes.exists_dist_lt x (half_pos p)
  have z (f g : Auto A) (u : f y = g y) : dist (f x) (g x) < ε := by
    refine (dist_triangle _ (f y) _).trans_lt ?_
    rw [(StarAlgEquiv.isometry _).dist_eq,u,(StarAlgEquiv.isometry _).dist_eq,dist_comm y x]
    linarith
  refine ⟨_,P.finite_near h hs,?_⟩
  intro a b ha hb n
  have d := P.two_scans ha hb hy n
  exact ⟨z _ _ d.1,z _ _ d.2⟩

include hu h

theorem together {a : ℕ → ℕ → List ℕ} (ha : exhaustive a)
    {b : ℕ → ℕ} (hb : Tendsto b atTop atTop) (x : A) :
    Tendsto (fun n => P.trace (a n) (b n) x) atTop (𝓝 (P.transport hu h x)) := by
  apply Metric.tendsto_nhds.mpr
  intro ε he
  obtain ⟨K,fin,u⟩ := P.locality h x (half_pos he)
  filter_upwards [ha K fin,hb.eventually (grows K fin),
    Metric.tendsto_nhds.mp ((P.forward hu h x).comp hb) _ (half_pos he)] with n p q r
  exact (dist_triangle _ (P.diagonal (b n) x) _).trans_lt
    ((add_lt_add (u p q (b n)).1 r).trans_eq (add_halves ε))

theorem simultaneous {a : ℕ → ℕ → List ℕ} (ha : exhaustive a)
    {b : ℕ → ℕ} (hb : Tendsto b atTop atTop) (x : A) :
    Tendsto (fun n => P.trace (a n) (b n) x) atTop (𝓝 (P.transport hu h x)) ∧
    Tendsto (fun n => (P.trace (a n) (b n)).symm x) atTop (𝓝 ((P.transport hu h).symm x)) :=
  ⟨P.together hu h ha hb x,reverse_limit _ _ (P.together hu h ha hb) x⟩

/-- The result holds for the physical readout along every
exhaustion. This statement does not select a privileged diagonal. -/
theorem conservation {a : ℕ → ℕ → List ℕ} (ha : exhaustive a)
    {b : ℕ → ℕ} (hb : Tendsto b atTop atTop) :
    ∃ F : Approx A, (∀ n, F.model n = P.trace (a n) (b n)) ∧
      F.pull = (P.system hu h).pull ∧ Function.Bijective F.pull ∧
      determines F.pull ∧ F.preserved := by
  let F : Approx A := ⟨fun n => P.trace (a n) (b n),
    fun x => (P.together hu h ha hb x).cauchySeq⟩
  have e : F.pull = (P.system hu h).pull := by
    ext x
    exact tendsto_nhds_unique (F.point x) (P.together hu h ha hb x)
  have g : Function.Bijective F.pull := e.symm ▸ P.bijective hu h
  have y : F.preserved := ClosedChannel.value _ g
  exact ⟨F,fun _ => rfl,e,g,F.faithful y,y⟩

end Array

namespace Array
open Route
variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
variable {u : ℝ} (P : Array A u)

variable (hu : 0 ≤ u) (h : P.isolated)

include h in
theorem across (n : ℕ) (x : A) : CauchySeq (fun m => P.cut m n x) := by
  refine dense_extension (fun m => P.cut m n) P.D.probes ?_ x
  rintro y ⟨S,hs,hy⟩
  obtain ⟨m,hm⟩ := eventually_atTop.1 (grows _ (P.finite_near h hs))
  exact eventual_copy (cauchySeq_const (P.cut m n y))
    ((eventually_ge_atTop m).mono (fun k hk => (P.two_scans (hm m le_rfl) (hm k hk) hy n).1))

include h in
theorem across_back (n : ℕ) (x : A) : CauchySeq (fun m => (P.cut m n).symm x) := by
  refine dense_extension (fun m => (P.cut m n).symm) P.D.probes ?_ x
  rintro y ⟨S,hs,hy⟩
  obtain ⟨m,hm⟩ := eventually_atTop.1 (grows _ (P.finite_near h hs))
  exact eventual_copy (cauchySeq_const ((P.cut m n).symm y))
    ((eventually_ge_atTop m).mono (fun k hk => (P.two_scans (hm m le_rfl) (hm k hk) hy n).2))

def wide (n : ℕ) : Approx A := ⟨fun m => P.cut m n,P.across h n⟩
def frame (n : ℕ) := Propagation.equiv (P.wide h n) (recovery _ (P.across_back h n))

include h in
theorem spatial (n : ℕ) (x : A) :
    Tendsto (fun m => P.cut m n x) atTop (𝓝 (P.frame h n x)) := (P.wide h n).point x

def late (m : ℕ) : Approx A := ⟨P.cut m,tuned_regular (P.regular_cut hu h m)⟩

def window (m : ℕ) := Propagation.equiv (P.late hu h m)
  (recovery _ (tuned_regular (tuned_back (P.regular_cut hu h m))))

include hu h

theorem temporal (m : ℕ) (x : A) :
    Tendsto (fun n => P.cut m n x) atTop (𝓝 (P.window hu h m x)) := (P.late hu h m).point x

theorem full_space (x : A) :
    Tendsto (fun n => P.frame h n x) atTop (𝓝 (P.transport hu h x)) := by
  apply Metric.tendsto_nhds.mpr
  intro ε he
  obtain ⟨K,fin,g⟩ := P.locality h x (show 0 < ε/4 by positivity)
  filter_upwards [grows _ fin,Metric.tendsto_nhds.mp (P.forward hu h x) _ (half_pos he)]
    with n p q
  have a : dist (P.frame h n x) (P.diagonal n x) ≤ ε/4 := by
    apply le_of_tendsto ((P.spatial h n x).dist tendsto_const_nhds)
    filter_upwards [grows _ fin] with m hm
    exact (g hm p n).1.le
  exact (dist_triangle _ (P.diagonal n x) _).trans_lt (by linarith)

theorem full_time (x : A) :
    Tendsto (fun m => P.window hu h m x) atTop (𝓝 (P.transport hu h x)) := by
  apply Metric.tendsto_nhds.mpr
  intro ε he
  obtain ⟨K,fin,g⟩ := P.locality h x (half_pos he)
  filter_upwards [grows _ fin] with m hm
  apply lt_of_le_of_lt _ (half_lt_self he)
  apply le_of_tendsto ((P.temporal hu h m x).dist (P.forward hu h x))
  filter_upwards [grows _ fin] with n hn
  exact (g hm hn n).1.le

theorem interchange (x : A) :
    (∀ n, Tendsto (fun m => P.cut m n x) atTop (𝓝 (P.frame h n x))) ∧
    (∀ m, Tendsto (fun n => P.cut m n x) atTop (𝓝 (P.window hu h m x))) ∧
    Tendsto (fun n => P.frame h n x) atTop (𝓝 (P.transport hu h x)) ∧
    Tendsto (fun m => P.window hu h m x) atTop (𝓝 (P.transport hu h x)) ∧
    Tendsto (fun n => (P.frame h n).symm x) atTop (𝓝 ((P.transport hu h).symm x)) ∧
    Tendsto (fun m => (P.window hu h m).symm x) atTop (𝓝 ((P.transport hu h).symm x)) :=
  ⟨fun n => P.spatial h n x,fun m => P.temporal hu h m x,
    P.full_space hu h x,P.full_time hu h x,
    reverse_limit _ _ (P.full_space hu h) x,reverse_limit _ _ (P.full_time hu h) x⟩

end Array

end Network
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Network.Layout.finite_links
#print axioms SymmetryOrder.Controller.Network.Layout.wellFounded
#print axioms SymmetryOrder.Controller.Network.Layout.Reach.time
#print axioms SymmetryOrder.Controller.Network.Layout.Reach.mono
#print axioms SymmetryOrder.Controller.Network.Layout.Reach.follow
#print axioms SymmetryOrder.Controller.Network.Layout.within
#print axioms SymmetryOrder.Controller.Network.Layout.more
#print axioms SymmetryOrder.Controller.Network.Layout.extend
#print axioms SymmetryOrder.Controller.Network.Layout.finite_from
#print axioms SymmetryOrder.Controller.Network.Layout.finite_ball
#print axioms SymmetryOrder.Controller.Network.Layout.delay_floor
#print axioms SymmetryOrder.Controller.Network.Layout.coverage
#print axioms SymmetryOrder.Controller.Network.Layout.coverage_iff
#print axioms SymmetryOrder.Controller.Network.Layout.test
#print axioms SymmetryOrder.Controller.Network.Layout.available
#print axioms SymmetryOrder.Controller.Network.Layout.floor
#print axioms SymmetryOrder.Controller.Network.Layout.bound
#print axioms SymmetryOrder.Controller.Network.Layout.edge
#print axioms SymmetryOrder.Controller.Network.Layout.witnessed
#print axioms SymmetryOrder.Controller.Network.Local.invariant
#print axioms SymmetryOrder.Controller.Network.Local.restore
#print axioms SymmetryOrder.Controller.Network.Layer.sweep
#print axioms SymmetryOrder.Controller.Network.Layer.switch
#print axioms SymmetryOrder.Controller.Network.Layer.scan
#print axioms SymmetryOrder.Controller.Network.Array.physical
#print axioms SymmetryOrder.Controller.Network.Array.supported
#print axioms SymmetryOrder.Controller.Network.Array.fixed
#print axioms SymmetryOrder.Controller.Network.Array.stable
#print axioms SymmetryOrder.Controller.Network.Array.brief
#print axioms SymmetryOrder.Controller.Network.Array.swap
#print axioms SymmetryOrder.Controller.Network.spans_nn
#print axioms SymmetryOrder.Controller.Network.span_steps
#print axioms SymmetryOrder.Controller.Network.span_reverse
#print axioms SymmetryOrder.Controller.Network.sees_rev
#print axioms SymmetryOrder.Controller.Network.Layer.pass
#print axioms SymmetryOrder.Controller.Network.Array.finite_near
#print axioms SymmetryOrder.Controller.Network.Array.reverse
#print axioms SymmetryOrder.Controller.Network.Array.two_scans
#print axioms SymmetryOrder.Controller.Network.Array.positive
#print axioms SymmetryOrder.Controller.Network.Array.ceiling
#print axioms SymmetryOrder.Controller.Network.Array.jump
#print axioms SymmetryOrder.Controller.Network.Array.single
#print axioms SymmetryOrder.Controller.Network.Array.regular_cut
#print axioms SymmetryOrder.Controller.Network.Array.strength
#print axioms SymmetryOrder.Controller.Network.grows
#print axioms SymmetryOrder.Controller.Network.eventual_copy
#print axioms SymmetryOrder.Controller.Network.Array.stable_cut
#print axioms SymmetryOrder.Controller.Network.Array.direct
#print axioms SymmetryOrder.Controller.Network.Array.reversed
#print axioms SymmetryOrder.Controller.Network.Array.bijective
#print axioms SymmetryOrder.Controller.Network.Array.forward
#print axioms SymmetryOrder.Controller.Network.Array.history
#print axioms SymmetryOrder.Controller.Network.Array.past
#print axioms SymmetryOrder.Controller.Network.Array.locality
#print axioms SymmetryOrder.Controller.Network.Array.together
#print axioms SymmetryOrder.Controller.Network.Array.simultaneous
#print axioms SymmetryOrder.Controller.Network.Array.conservation
#print axioms SymmetryOrder.Controller.Network.Array.across
#print axioms SymmetryOrder.Controller.Network.Array.across_back
#print axioms SymmetryOrder.Controller.Network.Array.spatial
#print axioms SymmetryOrder.Controller.Network.Array.temporal
#print axioms SymmetryOrder.Controller.Network.Array.full_space
#print axioms SymmetryOrder.Controller.Network.Array.full_time
#print axioms SymmetryOrder.Controller.Network.Array.interchange
