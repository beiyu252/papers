import Controller

/-!
# A finite clock on a noncompact serial line

No uniform rate bound and no convergence at infinity is assumed.
The local estimates follow from the common-source contact model.
The sum of inverse normal source bounds tests whether a finite
proper-time record can carry information to infinity. An explicit
construction of the converse appears in ClockChain.lean.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Route

/-- Time-ordered product of readout maps. -/
def run (f : ℕ → Auto A) (w : List ℕ) : Auto A :=
  w.foldr (fun i t => t.trans (f i)) (StarAlgEquiv.refl ..)

@[simp] theorem nil (f : ℕ → Auto A) (x : A) : run f [] x = x := rfl

@[simp] theorem cons (f : ℕ → Auto A) (w : List ℕ) (i : ℕ) (x : A) :
    run f (i :: w) x = f i (run f w x) := rfl

theorem append (f : ℕ → Auto A) (w v : List ℕ) (x : A) :
    run f (w ++ v) x = run f w (run f v x) := by
  induction w with
  | nil => rfl
  | cons a w ih => rw [List.cons_append,cons,cons,ih]

theorem inverse (f : ℕ → Auto A) (w : List ℕ) (x : A) :
    run (fun i => (f i).symm) w.reverse x = (run f w).symm x := by
  induction w generalizing x with
  | nil => rfl
  | cons a w ih =>
    rw [List.reverse_cons,append,ih]
    rfl

theorem next (f : ℕ → Auto A) (i : ℕ) (x : A) :
    run f (steps (i+1)) x = run f (steps i) (f i x) := by
  rw [next_step,append]; rfl

end Route

/-- Serial events can revisit any interface in any order. -/
structure Wire (A : Type*) [CStarAlgebra A] where
  atEdge : ℕ → ℕ
  gate : ℕ → Auto A
  size : ℕ → ℝ
  positive : ∀ i, 0 ≤ size i
  effect : ∀ i x, dist (gate i x) x ≤ size i * ‖x‖
  far : ∀ i l, atEdge l + 1 < atEdge i → ∀ x, gate i (gate l x) = gate l (gate i x)

namespace Wire
open Route
variable (R : Wire A)

def near (j : ℕ) (x : A) := ∀ i, j ≤ R.atEdge i → R.gate i x = x

def first (n i : ℕ) := if R.atEdge i < n then R.gate i else (StarAlgEquiv.refl .. : Auto A)

def toll (w : List ℕ) (n : ℕ) : ℝ :=
  (w.map (fun i => if n = R.atEdge i then R.size i else 0)).sum

def back : Wire A where
  atEdge := R.atEdge
  gate i := (R.gate i).symm
  size := R.size
  positive := R.positive
  effect i x := by
    rw [← (StarAlgEquiv.isometry (R.gate i)).dist_eq,StarAlgEquiv.apply_symm_apply,dist_comm]
    exact R.effect i x
  far i l h := commute_back _ _ (R.far i l h)

theorem backward {j : ℕ} {x : A} (h : R.near j x) : R.back.near j x := by
  intro i hi
  exact (congrArg (R.gate i).symm (h i hi)).symm.trans
    (StarAlgEquiv.symm_apply_apply _ _)

theorem back_first (n : ℕ) : R.back.first n = fun i => (R.first n i).symm := by
  funext i
  simp only [first,back]
  split <;> rfl

theorem back_toll (w : List ℕ) (n : ℕ) : R.back.toll w.reverse n = R.toll w n := by
  simp [toll,back]

end Wire

namespace Wire
open Route
variable (R : Wire A)

theorem remote {j n i : ℕ} {x : A} (p : R.near j x) (le : j ≤ n)
    (big : n < R.atEdge i) (w : List ℕ) :
    R.gate i (run (R.first n) w x) = run (R.first n) w x := by
  induction w with
  | nil => exact p i (le.trans big.le)
  | cons l w ih =>
    rw [cons]
    by_cases h : R.atEdge l < n
    · rw [first,if_pos h,R.far i l (by omega),ih]
    · rw [first,if_neg h]
      exact ih

/-- Removing all edges outside the cut costs only the pulses on the
first missing edge. The proof does not count sites beyond that edge. -/
theorem barrier {j n : ℕ} {x : A} (p : R.near j x) (le : j ≤ n) (w : List ℕ) :
    dist (run R.gate w x) (run (R.first n) w x) ≤ R.toll w n * ‖x‖ := by
  induction w with
  | nil => simp [toll]
  | cons i w ih =>
    rw [cons,cons,toll,List.map_cons,List.sum_cons,add_mul,add_comm]
    refine (dist_triangle _ (R.gate i (run (R.first n) w x)) _).trans ?_
    rw [(StarAlgEquiv.isometry (R.gate i)).dist_eq]
    apply add_le_add ih
    rcases lt_trichotomy (R.atEdge i) n with h|h|h
    · rw [first,if_pos h,if_neg h.ne',dist_self,zero_mul]
    · rw [first,if_neg (not_lt.mpr h.ge),if_pos h.symm]
      simpa only [StarAlgEquiv.norm_map] using R.effect i (run (R.first n) w x)
    · rw [first,if_neg h.not_gt,if_neg h.ne,R.remote p le h w,zero_mul]
      exact le_of_eq (dist_self _)

theorem reverse_barrier {j n : ℕ} {x : A} (p : R.near j x) (le : j ≤ n) (w : List ℕ) :
    dist ((run R.gate w).symm x) ((run (R.first n) w).symm x) ≤ R.toll w n * ‖x‖ := by
  have q := R.back.barrier (R.backward p) le w.reverse
  rw [R.back_toll,R.back_first,Route.inverse] at q
  change dist (run (fun i => (R.gate i).symm) w.reverse x) _ ≤ _ at q
  rwa [Route.inverse] at q

end Wire

namespace Wire
open Route
variable (R : Wire A)

def restrict (m : ℕ) : Wire A where
  atEdge := R.atEdge
  gate := R.first m
  size := R.size
  positive := R.positive
  effect i x := by
    rw [first]
    split
    · exact R.effect i x
    · change dist x x ≤ _
      rw [dist_self]
      exact mul_nonneg (R.positive i) (norm_nonneg _)
  far i j h x := by
    simp only [first]
    split <;> split
    · exact R.far i j h x
    all_goals rfl

theorem below {n m : ℕ} (p : n ≤ m) : (R.restrict m).first n = R.first n := by
  funext i
  simp only [first,restrict]
  split
  · rename_i h
    rw [if_pos (h.trans_le p)]
  · rfl

theorem finite_cut {j n m : ℕ} {x : A} (p : R.near j x) (h : j ≤ n) (k : n ≤ m)
    (w : List ℕ) :
    dist (run (R.first m) w x) (run (R.first n) w x) ≤ R.toll w n * ‖x‖ ∧
    dist ((run (R.first m) w).symm x) ((run (R.first n) w).symm x) ≤ R.toll w n * ‖x‖ := by
  have a : (R.restrict m).near j x := by
    intro i e
    change R.first m i x = x
    rw [first]
    split
    · exact p i e
    · rfl
  have b := (R.restrict m).barrier a h w
  have c := (R.restrict m).reverse_barrier a h w
  rw [R.below k] at b c
  exact ⟨b,c⟩

theorem whole_cut {j n m : ℕ} {x : A} (p : R.near j x) (h : j ≤ n) (k : n ≤ m)
    (w : List ℕ) :
    dist (run R.gate w x) (run (R.first m) w x) ≤ 2 * R.toll w n * ‖x‖ ∧
    dist ((run R.gate w).symm x) ((run (R.first m) w).symm x) ≤ 2 * R.toll w n * ‖x‖ := by
  rw [two_mul,add_mul]
  have a := R.finite_cut p h k w
  exact ⟨(dist_triangle_right _ _ _).trans (add_le_add (R.barrier p h w) a.1),
    (dist_triangle_right _ _ _).trans (add_le_add (R.reverse_barrier p h w) a.2)⟩

theorem accumulates (j : ℕ) : Monotone (fun l => R.toll (steps l) j) := by
  apply monotone_nat_of_le_succ
  intro i
  simp only [toll,next_step,List.map_append,List.sum_append,List.map_singleton,
    List.sum_singleton,le_add_iff_nonneg_right]
  split
  · exact R.positive _
  · exact le_rfl

end Wire

namespace Wire
variable (R : Wire A)

/-- A finite test. No choice of a point at infinity is used. -/
def charged (r : ℕ → ℝ) (T : ℝ) :=
  ∀ (l : ℕ) (E : Finset ℕ), ∑ n ∈ E, r n * R.toll (steps l) n ≤ T

theorem screen {r : ℕ → ℝ} {T : ℝ} (p : ∀ n, 0 < r n) (h : R.charged r T)
    (E : Finset ℕ) (a : E.Nonempty) :
    ∃ n ∈ E, ∀ l, R.toll (steps l) n ≤ T / E.sum r := by
  have b : 0 < E.sum r := Finset.sum_pos (fun i _ => p i) a
  by_contra! bad
  have all : ∀ᶠ l in atTop, ∀ n ∈ E, T / E.sum r < R.toll (steps l) n := by
    apply (eventually_all_finset _).mpr
    intro i hi
    obtain ⟨l,hl⟩ := bad i hi
    filter_upwards [eventually_ge_atTop l] with t ht
    exact hl.trans_le (R.accumulates _ ht)
  obtain ⟨l,e⟩ := all.exists
  have strict := Finset.sum_lt_sum_of_nonempty a (fun n hn =>
    mul_lt_mul_of_pos_left (e n hn) (p n))
  rw [← Finset.sum_mul,mul_div_cancel₀ _ b.ne'] at strict
  exact not_lt.mpr (h _ _) strict

/-- For a positive sequence no finite tail removal changes divergence. -/
theorem long {r : ℕ → ℝ} (p : ∀ n, 0 < r n) (h : ¬Summable r) (j : ℕ) (L : ℝ) :
    ∃ m, j < m ∧ L < (Finset.Ico j m).sum r := by
  have g := (not_summable_iff_tendsto_nat_atTop_of_nonneg (fun i => (p i).le)).mp h
  obtain ⟨m,hj,hm⟩ := ((eventually_gt_atTop j).and
    (g.eventually (eventually_gt_atTop (L + (Finset.range j).sum r)))).exists
  refine ⟨m,hj,?_⟩
  change L + (Finset.range j).sum r < (Finset.range m).sum r at hm
  rw [← Finset.sum_range_add_sum_Ico r hj.le] at hm
  linarith

theorem small {r : ℕ → ℝ} {T : ℝ} (p : ∀ n, 0 < r n) (h : R.charged r T)
    (slow : ¬Summable r) (j : ℕ) {ε : ℝ} (he : 0 < ε) :
    ∃ n, j ≤ n ∧ ∀ l, R.toll (steps l) n < ε := by
  obtain ⟨m,a,b⟩ := long p slow j (T/ε)
  have ne := Finset.nonempty_Ico.mpr a
  obtain ⟨n,i,e⟩ := R.screen p h _ ne
  have pos : 0 < (Finset.Ico j m).sum r := Finset.sum_pos (fun i _ => p i) ne
  refine ⟨n,(Finset.mem_Ico.mp i).1,fun l => (e l).trans_lt ?_⟩
  rw [div_lt_iff₀ pos,mul_comm]
  exact (div_lt_iff₀ he).mp b

end Wire

/-- Auxiliary analytic lemma, used once in each time direction. -/
theorem near_cauchy (x : A) (f : ℕ → A)
    (approx : ∀ ε > (0:ℝ), ∃ g : ℕ → A, CauchySeq g ∧
      ∀ n, dist (f n) (g n) ≤ ε * ‖x‖) : CauchySeq f := by
  apply Metric.cauchySeq_iff.mpr
  intro ε pos
  let δ := ε/4/(‖x‖+1)
  have e : 0 < δ := by unfold δ; positivity
  have b : δ * ‖x‖ < ε/4 := by
    unfold δ
    rw [div_mul_eq_mul_div,div_lt_iff₀ (by positivity)]
    linarith
  obtain ⟨g,c,a⟩ := approx δ e
  obtain ⟨N,hN⟩ := Metric.cauchySeq_iff.mp c (ε/2) (by positivity)
  refine ⟨N,fun m hm n hn => ?_⟩
  exact (dist_triangle4_right (f m) (f n) (g m) (g n)).trans_lt
    (by linarith [hN m hm n hn,a m,a n])

/-- Derived finite-window data. A Line below is specified without these
analytic hypotheses. -/
structure Windows (A : Type*) [CStarAlgebra A] where
  wire : Wire A
  probes : Dense {x | ∃ j, wire.near j x}
  r : ℕ → ℝ
  price : ∀ j, 0 < r j
  amount : ℝ
  budget : wire.charged r amount
  long : ¬Summable r
  short : ∀ n, tuned (fun m => Route.run (wire.first n) (steps m))

namespace Windows
open Route
variable (W : Windows A)

def movable (m : ℕ) := run W.wire.gate (steps m)
def slab (m n : ℕ) := run (W.wire.first n) (steps m)

theorem direct (x : A) : CauchySeq (fun m => W.movable m x) := by
  refine dense_extension W.movable W.probes ?_ x
  rintro y ⟨j,p⟩
  apply near_cauchy y
  intro ε he
  obtain ⟨n,hn,w⟩ := W.wire.small W.price W.budget W.long j he
  exact ⟨fun l => W.slab l n y,tuned_regular (W.short n) y,fun m =>
    (W.wire.barrier p hn _).trans (mul_le_mul_of_nonneg_right (w m).le (norm_nonneg _))⟩

theorem reversed (x : A) : CauchySeq (fun m => (W.movable m).symm x) := by
  refine dense_extension (fun m => (W.movable m).symm) W.probes ?_ x
  rintro y ⟨j,p⟩
  apply near_cauchy y
  intro ε he
  obtain ⟨n,hn,w⟩ := W.wire.small W.price W.budget W.long j he
  exact ⟨fun l => (W.slab l n).symm y,tuned_regular (tuned_back (W.short n)) y,fun m =>
    (W.wire.reverse_barrier p hn _).trans (mul_le_mul_of_nonneg_right (w m).le (norm_nonneg _))⟩

def system : Approx A := ⟨W.movable,W.direct⟩

theorem bijective : Function.Bijective W.system.pull := recovery _ W.reversed

def transport : Auto A := Propagation.equiv _ W.bijective

theorem forward (x : A) : Tendsto (fun m => W.movable m x) atTop (𝓝 (W.transport x)) :=
  W.system.point x

theorem inverse (x : A) :
    Tendsto (fun m => (W.movable m).symm x) atTop (𝓝 (W.transport.symm x)) :=
  reverse_limit _ _ W.forward _

def finite (n : ℕ) : Approx A := ⟨fun m => W.slab m n,tuned_regular (W.short n)⟩

def stop (n : ℕ) : Auto A :=
  Propagation.equiv (W.finite n) (recovery _ (tuned_regular (tuned_back (W.short n))))

theorem fixed (n : ℕ) (x : A) :
    Tendsto (fun m => W.slab m n x) atTop (𝓝 (W.stop n x)) := (W.finite n).point x

theorem fixed_back (n : ℕ) (x : A) :
    Tendsto (fun m => (W.slab m n).symm x) atTop (𝓝 ((W.stop n).symm x)) :=
  reverse_limit _ _ (W.fixed n) _

end Windows

namespace Windows

variable (W : Windows A)

theorem reach {x : A} {j : ℕ} (p : W.wire.near j x) (E : Finset ℕ) (ne : E.Nonempty)
    (right : ∀ n ∈ E, j ≤ n) :
    ∃ n ∈ E, let e := W.amount / E.sum W.r * ‖x‖
      dist (W.transport x) (W.stop n x) ≤ e ∧
      dist (W.transport.symm x) ((W.stop n).symm x) ≤ e ∧
      ∀ m ≥ n, dist (W.transport x) (W.stop m x) ≤ 2*e ∧
        dist (W.transport.symm x) ((W.stop m).symm x) ≤ 2*e := by
  obtain ⟨n,hn,b⟩ := W.wire.screen W.price W.budget E ne
  have jn := right n hn
  have a (l : ℕ) := mul_le_mul_of_nonneg_right (b l) (norm_nonneg x)
  refine ⟨n,hn,?_,?_,?_⟩
  · exact le_of_tendsto' ((W.forward x).dist (W.fixed n x)) (fun l =>
      (W.wire.barrier p jn _).trans (a l))
  · exact le_of_tendsto' ((W.inverse x).dist (W.fixed_back n x)) (fun l =>
      (W.wire.reverse_barrier p jn _).trans (a l))
  · intro m hm
    have t (l : ℕ) := W.wire.whole_cut p jn hm (steps l)
    simp only [mul_assoc] at t
    exact ⟨le_of_tendsto' ((W.forward x).dist (W.fixed m x)) (fun l =>
      (t l).1.trans (mul_le_mul_of_nonneg_left (a l) (by norm_num))),
      le_of_tendsto' ((W.inverse x).dist (W.fixed_back m x)) (fun l =>
      (t l).2.trans (mul_le_mul_of_nonneg_left (a l) (by norm_num)))⟩

theorem recover {x : A} {j : ℕ} (p : W.wire.near j x) {m : ℕ} (hm : j < m) :
    dist (W.transport ((W.stop m).symm x)) x ≤
      2*(W.amount / (Finset.Ico j m).sum W.r * ‖x‖) := by
  obtain ⟨n,hn,_,_,w⟩ := W.reach p (Finset.Ico j m) (Finset.nonempty_Ico.mpr hm)
    (fun _ h => (Finset.mem_Ico.mp h).1)
  have e := (w m (Finset.mem_Ico.mp hn).2.le).2
  rwa [← (StarAlgEquiv.isometry W.transport).dist_eq,StarAlgEquiv.apply_symm_apply,
    dist_comm] at e

theorem history : determines W.system.pull ∧ W.system.preserved :=
  let h : W.system.preserved := ClosedChannel.value _ W.bijective
  ⟨W.system.faithful h,h⟩

theorem past (p q : State A) (h : agree W.system.pull p q)
    (earlier : A →⋆ₐ[ℝ] A) (x : selfAdjoint A) :
    p.ev (earlier x) = q.ev (earlier x) := W.history.1 _ _ h (Tomography.image earlier x)

variable [PartialOrder A] [StarOrderedRing A]

theorem predict {x : A} {j : ℕ} (p : W.wire.near j x) (a : star x = x)
    (s t : State A) {m : ℕ} (hm : j < m) :
    let y := W.transport ((W.stop m).symm x)
    |Scores.pay s t x - Scores.pay s t y| ≤
      (1+‖x‖)*(2*(W.amount / (Finset.Ico j m).sum W.r * ‖x‖)) := by
  apply (Scores.rate s t a (by simp only [← map_star,a])
    (by simp only [StarAlgEquiv.norm_map])).trans
  rw [dist_comm]
  exact mul_le_mul_of_nonneg_left (W.recover p hm) (by positivity)

end Windows

namespace Windows
open Route
variable (W : Windows A)

/-- Uniformity over every prefix is a consequence of one finite-time
charge inequality for every finite choice of edges. -/
theorem uniform (x : A) {ε : ℝ} (p : 0 < ε) :
    ∃ N, ∀ n ≥ N, ∀ m, dist (W.movable m x) (W.slab m n x) < ε := by
  obtain ⟨y,⟨j,h⟩,a⟩ := W.probes.exists_dist_lt x (show 0 < ε/4 by positivity)
  let δ := ε/4/(‖y‖+1)
  have b : δ * ‖y‖ < ε/4 := by
    unfold δ
    rw [div_mul_eq_mul_div,div_lt_iff₀ (by positivity)]
    linarith
  obtain ⟨N,hn,c⟩ := W.wire.small W.price W.budget W.long j
    (show 0 < δ by unfold δ; positivity)
  refine ⟨N,fun n en m => ?_⟩
  have i := (W.wire.whole_cut h hn en (steps m)).1
  rw [mul_assoc] at i
  have k : dist (W.movable m y) (W.slab m n y) ≤ 2 * (δ*‖y‖) := i.trans
    (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right (c m).le (norm_nonneg _))
      (by norm_num))
  refine (dist_triangle4 _ (W.movable m y) (W.slab m n y) _).trans_lt ?_
  rw [(StarAlgEquiv.isometry _).dist_eq,(StarAlgEquiv.isometry _).dist_eq,dist_comm y x]
  linarith

theorem together {a b : ℕ → ℕ} (ha : Tendsto a atTop atTop) (hb : Tendsto b atTop atTop)
    (x : A) :
    Tendsto (fun l => W.slab (a l) (b l) x) atTop (𝓝 (W.transport x)) := by
  apply Metric.tendsto_nhds.mpr
  intro ε he
  obtain ⟨N,w⟩ := W.uniform x (show 0 < ε/2 by positivity)
  filter_upwards [tendsto_atTop.mp hb N,
    Metric.tendsto_nhds.mp ((W.forward x).comp ha) (ε/2) (by positivity)] with l b' a'
  change dist (W.movable (a l) x) (W.transport x) < ε/2 at a'
  refine (dist_triangle _ (W.movable (a l) x) _).trans_lt ?_
  rw [dist_comm]
  linarith [w (b l) b' (a l)]

theorem simultaneous {a b : ℕ → ℕ} (ha : Tendsto a atTop atTop) (hb : Tendsto b atTop atTop)
    (x : A) :
    Tendsto (fun l => W.slab (a l) (b l) x) atTop (𝓝 (W.transport x)) ∧
    Tendsto (fun l => (W.slab (a l) (b l)).symm x) atTop (𝓝 (W.transport.symm x)) :=
  ⟨W.together ha hb x,reverse_limit _ _ (W.together ha hb) x⟩

theorem cutoff (x : A) : Tendsto (fun n => W.stop n x) atTop (𝓝 (W.transport x)) := by
  apply Metric.tendsto_nhds.mpr
  intro ε he
  obtain ⟨N,w⟩ := W.uniform x (show 0 < ε/2 by positivity)
  filter_upwards [eventually_ge_atTop N] with n hn
  rw [dist_comm]
  exact (le_of_tendsto' ((W.forward x).dist (W.fixed n x)) (fun m => (w n hn m).le)).trans_lt
    (half_lt_self he)

theorem spatial (l : ℕ) (x : A) :
    Tendsto (fun n => W.slab l n x) atTop (𝓝 (W.movable l x)) := by
  apply tendsto_nhds_of_eventually_eq
  have stable (w : List ℕ) : ∀ᶠ n in atTop,
      run (W.wire.first n) w x = run W.wire.gate w x := by
    induction w with
    | nil => exact Eventually.of_forall (fun _ => rfl)
    | cons a w ih =>
      filter_upwards [ih,eventually_gt_atTop (W.wire.atEdge a)] with n p q
      rw [cons,cons,p,Wire.first,if_pos q]
  exact stable (steps l)

theorem interchange (x : A) :
    (∀ n y, Tendsto (fun l => W.slab l n y) atTop (𝓝 (W.stop n y))) ∧
    (∀ l y, Tendsto (fun n => W.slab l n y) atTop (𝓝 (W.movable l y))) ∧
    Tendsto (fun n => W.stop n x) atTop (𝓝 (W.transport x)) ∧
    Tendsto (fun l => W.movable l x) atTop (𝓝 (W.transport x)) ∧
    Tendsto (fun n => (W.stop n).symm x) atTop (𝓝 (W.transport.symm x)) ∧
    Tendsto (fun l => (W.movable l).symm x) atTop (𝓝 (W.transport.symm x)) :=
  ⟨W.fixed,W.spatial,W.cutoff x,W.forward x,reverse_limit _ _ W.cutoff x,W.inverse x⟩

end Windows

/-- The input data of a serial experiment contain no limiting maps,
strength estimates, assumed spatial tails or assumed temporal convergence. -/
structure Line (A : Type*) [CStarAlgebra A] (u : ℝ) where
  inlet : ℕ → Contact A u
  address : ℕ → ℕ
  time : Ticks
  tick : ∀ i, (inlet i).h = time.stamp (i+1) - time.stamp i
  far : ∀ i l, address l+1 < address i → Commute (inlet i).source.B (inlet l).source.B
  access : Dense {x : A | ∃ j, ∀ i, j ≤ address i → Commute x (inlet i).source.B}

/-- A measured site profile, with no boundedness at infinity. -/
structure Profile where
  W : ℕ → ℝ
  pos : ∀ n, 0 < W n

namespace Profile

def delay (P : Profile) (n : ℕ) := (P.W n)⁻¹

theorem positive (P : Profile) (n : ℕ) : 0 < P.delay n := inv_pos.mpr (P.pos n)

theorem before (P : Profile) (n : ℕ) : ∃ c : ℝ, 0 < c ∧ ∀ i < n, P.W i ≤ c := by
  obtain ⟨c,h⟩ := ((Finset.range n).finite_toSet.image P.W).bddAbove
  refine ⟨max 1 c,zero_lt_one.trans_le (le_max_left ..),fun j hj => ?_⟩
  exact (h (show P.W j ∈ P.W '' (↑(Finset.range n) : Set ℕ) from
    ⟨j,Finset.mem_range.mpr hj,rfl⟩)).trans (le_max_right ..)

end Profile

namespace Line
variable {u : ℝ} (D : Line A u)

def closed := ∀ i, (D.inlet i).port = 0

def reads (P : Profile) := ∀ i, (D.inlet i).cell.mass ≤ P.W (D.address i)

variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A]

def wire : Wire A where
  atEdge := D.address
  gate i := (D.inlet i).turn.act
  size i := 2*(D.inlet i).turn.angle
  positive i := mul_nonneg (by norm_num) (D.inlet i).turn.positive
  effect i x := by rw [Turn.compute]; exact Turn.jump _ _
  far i j h x := by
    have e : (D.inlet j).turn.act (D.inlet i).turn.z = (D.inlet i).turn.z := by
      rw [Turn.compute]
      exact Turn.fixes _ (signed_commute _ _ (D.far i j h))
    rw [Turn.compute,Turn.compute (D.inlet i).turn]
    exact Turn.switches _ _ e x

theorem full_gate (i : ℕ) (x : A) : D.wire.gate i x =
    star (D.inlet i).pulse * x * (D.inlet i).pulse := by
  change (D.inlet i).turn.act x = _
  rw [Turn.compute,Contact.read_pulse]

theorem probes : Dense {x | ∃ j, D.wire.near j x} :=
  D.access.mono (by
    rintro x ⟨j,h⟩
    refine ⟨j,fun i hi => ?_⟩
    change (D.inlet i).turn.act x = x
    rw [Turn.compute]
    exact Turn.fixes _ (local_commute _ (h i hi)))

end Line

namespace Wire

variable (R : Wire A)

theorem single (r : ℕ → ℝ) (E : Finset ℕ) (m : ℕ) :
    (∑ n ∈ E, r n * R.toll (steps (m+1)) n) =
    (∑ n ∈ E, r n * R.toll (steps m) n) +
      if R.atEdge m ∈ E then r (R.atEdge m) * R.size m else 0 := by
  have next (n : ℕ) : R.toll (steps (m+1)) n =
      R.toll (steps m) n + if n = R.atEdge m then R.size m else 0 := by
    simp [toll,next_step]
  simp only [next,mul_add,Finset.sum_add_distrib]
  simp [mul_ite,Finset.sum_ite_eq']

theorem charge (T : Ticks) {c : ℝ} (hc : 0 ≤ c) (r : ℕ → ℝ)
    (h : ∀ i, r (R.atEdge i) * R.size i ≤ c * (T.stamp (i+1) - T.stamp i)) :
    R.charged r (c*T.length) := by
  intro l E
  refine le_trans (b := c * (T.stamp l - T.stamp 0)) ?_
    (mul_le_mul_of_nonneg_left (sub_le_sub (T.before l) le_rfl) hc)
  induction l with
  | zero => simp [toll,steps]
  | succ m ih =>
    rw [R.single r E m]
    have e : c * (T.stamp m - T.stamp 0) +
        c * (T.stamp (m+1) - T.stamp m) = c * (T.stamp (m+1) - T.stamp 0) := by ring
    refine le_trans (add_le_add ih ?_) e.le
    split
    · exact h m
    · exact mul_nonneg hc (sub_nonneg.mpr (T.mono (Nat.le_succ m)))

end Wire

namespace Line

variable {u : ℝ} (D : Line A u) [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
variable (hu : 0 < u) (port : D.closed) {P : Profile} (g : D.reads P)

include hu port g

theorem allowance (i : ℕ) :
    D.wire.size i ≤ (2/u)*P.W (D.address i)*(D.inlet i).h := by
  change 2*(D.inlet i).turn.angle ≤ _
  refine (mul_le_mul_of_nonneg_left ((D.inlet i).advance hu (port i))
    (by norm_num : (0:ℝ) ≤ 2)).trans ?_
  have e := mul_le_mul_of_nonneg_right
    (div_le_div_of_nonneg_right (g i) hu.le) (D.inlet i).duration
  exact (mul_le_mul_of_nonneg_left e (by norm_num : (0:ℝ) ≤ 2)).trans_eq (by ring)

theorem budget : D.wire.charged P.delay ((2/u)*D.time.length) := by
  refine D.wire.charge D.time (by positivity) _ (fun i => ?_)
  refine (mul_le_mul_of_nonneg_left (D.allowance hu port g i)
    (P.positive (D.address i)).le).trans_eq ?_
  rw [D.tick,Profile.delay]
  have b := P.pos (D.address i)
  field_simp

theorem finite_time (n : ℕ) :
    tuned (fun l => Route.run (D.wire.first n) (steps l)) := by
  obtain ⟨b,pos,h⟩ := P.before n
  apply D.time.resolution _ (show 0 ≤ 2/u*b by positivity)
  intro l x
  dsimp only
  rw [Route.next,(StarAlgEquiv.isometry _).dist_eq,Wire.first]
  split
  · rename_i a
    refine (D.wire.effect _ _).trans (mul_le_mul_of_nonneg_right ?_ (norm_nonneg x))
    have e := mul_le_mul_of_nonneg_left (h (D.address l) a) (by positivity : 0 ≤ 2/u)
    have y := mul_le_mul_of_nonneg_right e (D.inlet l).duration
    rw [← D.tick l]
    exact (D.allowance hu port g l).trans y
  · change dist x x ≤ _
    rw [dist_self,← D.tick l]
    exact mul_nonneg (mul_nonneg (by positivity) (D.inlet l).duration) (norm_nonneg _)

end Line

namespace Line
variable {u : ℝ} (D : Line A u) [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
  (hu : 0 < u) (port : D.closed) {P : Profile} (g : D.reads P) (slow : ¬Summable P.delay)

def windows : Windows A where
  wire := D.wire
  probes := D.probes
  r := P.delay
  price := P.positive
  amount := 2/u*D.time.length
  budget := D.budget hu port g
  long := slow
  short := D.finite_time hu port g

/-- The proof of identification invokes no scan, total mass or energy law. -/
theorem recover :
    let W := D.windows hu port g slow
    (∀ i x, W.wire.gate i x = star (D.inlet i).pulse * x * (D.inlet i).pulse) ∧
    (∀ x, Tendsto (fun l => W.movable l x) atTop (𝓝 (W.transport x))) ∧
    (∀ x, Tendsto (fun l => (W.movable l).symm x) atTop (𝓝 (W.transport.symm x))) ∧
    determines W.system.pull ∧ W.system.preserved := by
  intro W
  exact ⟨D.full_gate,W.forward,W.inverse,W.history⟩

/-- A finite radius selected from local field data and clock readings. -/
theorem error {j m : ℕ} (h : j < m) {x : A}
    (small : ∀ i, j ≤ D.address i → Commute x (D.inlet i).source.B) :
    let W := D.windows hu port g slow
    dist (W.transport ((W.stop m).symm x)) x ≤
      4*D.time.length*‖x‖/(u*(Finset.Ico j m).sum P.delay) := by
  intro W
  have a : W.wire.near j x := by
    intro i hi
    change (D.inlet i).turn.act x = x
    rw [Turn.compute]
    exact Turn.fixes _ (local_commute _ (small i hi))
  refine (W.recover a h).trans_eq ?_
  change 2 * ((2/u*D.time.length)/(Finset.Ico j m).sum P.delay * ‖x‖) = _
  simp only [div_eq_mul_inv,mul_inv_rev]
  ring

/-- Preservation in the actual apparatus includes all four stress knobs. -/
theorem decode (a b ω : State A) (k : distinguish a b)
    (s : Source A) (L : Bench A) (d c q v α l : ℝ) :
    let W := D.windows hu port g slow
    let p := observe (restrictState a W.system.pull) (restrictState b W.system.pull)
    let i := ClosedChannel.gains W.system.pull a b ω
      (L.channel ((s.arms u).load d c q v)) α l
    determines W.system.pull ∧ 0 < i ∧ i = (observe a b).I ∧
    L.mean ω p i (s.arms u).all = s.actual ω u ∧
    (L.mean ω p i (s.wired u (-1)) - L.mean ω p i (s.wired u 1))/2 = s.split ω u := by
  intro W p i
  have e : i = (observe a b).I := W.history.2 _ _ _ _ _ _
  have r := e.symm ▸ Tomography.signal a b cstar k
  have t : i = p.I := (Joint.formulas _ _ _ _ _).2.2
  exact ⟨W.history.1,r,e,L.read_source ω p r t s u⟩

end Line

namespace Profile
variable (P : Profile)

/-- A field profile growing at most linearly need not be bounded. Each
doubling of the distance still adds a fixed positive crossing time. -/
theorem block {C : ℝ} (p : 0 < C) (g : ∀ i : ℕ, P.W i ≤ C*(i+1))
    (n : ℕ) (hn : 0 < n) :
    1/(2*C) ≤ (Finset.Ico n (2*n)).sum P.delay := by
  have t : 0 < (n:ℝ) := by exact_mod_cast hn
  have h : ∀ i ∈ Finset.Ico n (2*n), (C*(2*n:ℝ))⁻¹ ≤ P.delay i := by
    intro i hi
    have q : (i:ℝ)+1 ≤ 2*n := by
      exact_mod_cast Nat.succ_le_of_lt (Finset.mem_Ico.mp hi).2
    exact (inv_le_inv₀ (by positivity) (P.pos i)).mpr
      ((g i).trans (mul_le_mul_of_nonneg_left q p.le))
  refine le_trans (le_of_eq ?_) (Finset.sum_le_sum h)
  rw [Finset.sum_const,Nat.card_Ico,show 2*n-n=n by omega,nsmul_eq_mul]
  field_simp

theorem linear {C : ℝ} (p : 0 < C) (g : ∀ i : ℕ, P.W i ≤ C*(i+1)) :
    ¬Summable P.delay := by
  intro h
  have b : 0 < 1/(2*C) := by positivity
  obtain ⟨N,hN⟩ := Metric.cauchySeq_iff.mp
    h.hasSum.tendsto_sum_nat.cauchySeq (1/(2*C)) b
  let n := N+1
  have a := P.block p g n (by omega)
  rw [Finset.sum_Ico_eq_sub _ (by omega)] at a
  have t := hN (2*n) (by omega) n (by omega)
  rw [Real.dist_eq] at t
  exact not_lt.mpr a ((le_abs_self _).trans_lt t)

theorem gradient {M : ℝ} (h : ∀ n, P.W (n+1)-P.W n ≤ M) :
    ¬Summable P.delay := by
  apply P.linear ((P.pos 0).trans_le (le_max_left (P.W 0) M))
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    push_cast
    linarith [h n,le_max_right (P.W 0) M]

end Profile

/- All geometric conditions on the two surveys are separate from
the derivation of the limiting quantum readouts. -/
section
open MeasureTheory Intrinsic Intrinsic.Operator
open scoped ENNReal

variable {X Y Z V : Type*} [MeasurableSpace X] [MeasurableSpace Y] [MeasurableSpace Z]
variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A]

structure Observer (A : Type*) [CStarAlgebra A] where
  u : ℝ
  clock : 0 < u
  carrier : Line A u
  isolated : carrier.closed
  frame : Profile
  measurements : carrier.reads frame
  profile : ¬Summable frame.delay

namespace Observer

def system (D : Observer A) : Windows A :=
  D.carrier.windows D.clock D.isolated D.measurements D.profile

/-- The control stress used by the range test also enters the gain.
It is not added to the inferred geometrical reading a second time. -/
theorem survey (D H L : Observer A) (a b ω : State A) (p : distinguish a b)
    (R : Geometry A X V) {J : Set ℝ} {t w : ℝ} (ht : t ∈ J) (hw : w ∈ J)
    (μ : Measure X) {G k : ℝ} (hg : 0 < G) (hk : 0 ≤ k)
    (bench : Bench A) (i j : ℕ) (α l β m : ℝ)
    {ν : Measure Y} {v : Y → X} {d : Register Y}
    (me : Measurable (Coherent.panel ω R t G k)) (w₁ : Measurable v)
    (cov : covers ν v μ) (cell : Cells ν d) (T : Y → Arms A)
    {σ : Measure Z} {v' : Z → X} {d' : Register Z}
    (me' : Measurable (Coherent.panel ω R w G k)) (w₂ : Measurable v')
    (cov' : covers σ v' μ) (cell' : Cells σ d') (T' : Z → Arms A) :
    let M := D.system
    let Q := H.system
    let N := L.system
    let C := bench.channel ((D.carrier.inlet i).source.arms D.u).all
    let F := bench.channel ((L.carrier.inlet j).source.arms L.u).all
    let r := ClosedChannel.gains M.system.pull a b ω C α l
    let first := ClosedChannel.integrate Q.system.pull Q.bijective a b ω R t G k r d v
      (fun z => (T z).all)
    let last := ClosedChannel.integrate N.system.pull N.bijective a b ω R w G k r d' v'
      (fun z => (T' z).all)
    determines M.system.pull ∧ determines Q.system.pull ∧ determines N.system.pull ∧
    0 < r ∧ r = ClosedChannel.gains Q.system.pull a b ω F β m ∧
    r = ClosedChannel.gains N.system.pull a b ω F β m ∧
    (∀ z, 0 ≤ localMass ω (R.volume t z) G k (R.field t z)) ∧
    first = R.total μ G k ω t ∧ last = R.total μ G k ω w ∧
    (IsOpen J → R.fixed J → first = last) := by
  intro M Q N C F r first last
  have h : r = (observe a b).I := M.history.2 a b ω C α l
  have e : 0 < r := h.symm ▸ Tomography.signal a b cstar p
  have f : first = R.total μ G k ω t :=
    receive _ Q.bijective a b ω R e h me w₁ cov cell (fun z => (T z).all)
  have g : last = R.total μ G k ω w :=
    receive _ N.bijective a b ω R e h me' w₂ cov' cell' (fun z => (T' z).all)
  exact ⟨M.history.1,Q.history.1,N.history.1,e,h.trans (Q.history.2 a b ω F β m).symm,
    h.trans (N.history.2 a b ω F β m).symm,fun _ => mass_nn ω _ hg hk _,f,g,
    fun o r' => f.trans ((R.static μ G k ω o r' ht hw).trans g.symm)⟩

end Observer
end

namespace Line
variable {u : ℝ} (D : Line A u) [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
variable (hu : 0 < u) (port : D.closed) {P : Profile} (g : D.reads P)
include hu port g

/-- A limiting forward channel, if it exists, may lose a record.
This finite obstruction uses no divergence condition or inverse on the full line. -/
theorem test (F : Approx A) (link : ∀ l, F.model l = Route.run D.wire.gate (steps l))
    {j : ℕ} {x : A} (h : D.wire.near j x)
    (E : Finset ℕ) (ne : E.Nonempty) (b : ∀ n ∈ E, j ≤ n) :
    ∃ n ∈ E, ∃ y, Tendsto (fun l => (Route.run (D.wire.first n) (steps l)).symm x)
      atTop (𝓝 y) ∧ (star x = x → star y = y) ∧
      dist x (F.pull y) ≤ 2*D.time.length*‖x‖/(u*E.sum P.delay) := by
  obtain ⟨n,hn,w⟩ := D.wire.screen P.positive (D.budget hu port g) E ne
  obtain ⟨y,hy⟩ := cauchySeq_tendsto_of_complete
    (tuned_regular (tuned_back (D.finite_time hu port g n)) x)
  refine ⟨n,hn,y,hy,fun hx => tendsto_nhds_unique hy.star
    (by simpa only [← map_star,hx] using hy),?_⟩
  let f (l : ℕ) := Route.run (D.wire.first n) (steps l)
  have t : Tendsto (fun l => F.model l ((f l).symm x)) atTop (𝓝 (F.result y)) := by
    refine (F.point y).congr_dist ?_
    simp only [(StarAlgEquiv.isometry _).dist_eq]
    simpa only [dist_self] using (tendsto_const_nhds (x := y)).dist hy
  refine le_of_tendsto' ((tendsto_const_nhds (x := x)).dist t) (fun l => ?_)
  change dist x (F.model l ((f l).symm x)) ≤ _
  rw [← (StarAlgEquiv.isometry (F.model l).symm).dist_eq,
    StarAlgEquiv.symm_apply_apply,link]
  refine (D.wire.reverse_barrier h (b n hn) (steps l)).trans
    ((mul_le_mul_of_nonneg_right (w l) (norm_nonneg x)).trans_eq ?_)
  simp only [div_eq_mul_inv,mul_inv_rev]
  ring

theorem loss (F : Approx A) (link : ∀ l, F.model l = Route.run D.wire.gate (steps l))
    {j : ℕ} {x : A} (h : D.wire.near j x) (sa : star x = x)
    {s t : State A} (same : agree F.pull s t)
    (E : Finset ℕ) (ne : E.Nonempty) (b : ∀ n ∈ E, j ≤ n) :
    |s.ev x - t.ev x| * (u*E.sum P.delay) ≤ 4*D.time.length*‖x‖ := by
  obtain ⟨_,_,y,_,e,w⟩ := D.test hu port g F link h E ne b
  have p := same ⟨y,e sa⟩
  change s.ev (F.pull y) = t.ev (F.pull y) at p
  have a : star (F.pull y) = F.pull y := by rw [← map_star,e sa]
  have pos : 0 < E.sum P.delay := Finset.sum_pos (fun n _ => P.positive n) ne
  have z : |s.ev x - t.ev x| ≤ 2*dist x (F.pull y) := by
    have r := Scores.mean s a sa
    have q := Scores.mean t a sa
    rw [dist_comm] at r q
    exact abs_le.mpr ⟨by linarith [Scores.mean t sa a],by linarith [Scores.mean s sa a]⟩
  apply (mul_le_mul_of_nonneg_right z (by positivity : 0 ≤ u*E.sum P.delay)).trans
  linarith [(le_div_iff₀ (mul_pos hu pos)).mp w]

end Line

end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Route.append
#print axioms SymmetryOrder.Controller.Route.inverse
#print axioms SymmetryOrder.Controller.Route.next
#print axioms SymmetryOrder.Controller.Wire.backward
#print axioms SymmetryOrder.Controller.Wire.back_first
#print axioms SymmetryOrder.Controller.Wire.back_toll
#print axioms SymmetryOrder.Controller.Wire.remote
#print axioms SymmetryOrder.Controller.Wire.barrier
#print axioms SymmetryOrder.Controller.Wire.reverse_barrier
#print axioms SymmetryOrder.Controller.Wire.below
#print axioms SymmetryOrder.Controller.Wire.finite_cut
#print axioms SymmetryOrder.Controller.Wire.whole_cut
#print axioms SymmetryOrder.Controller.Wire.accumulates
#print axioms SymmetryOrder.Controller.Wire.screen
#print axioms SymmetryOrder.Controller.Wire.long
#print axioms SymmetryOrder.Controller.Wire.small
#print axioms SymmetryOrder.Controller.near_cauchy
#print axioms SymmetryOrder.Controller.Windows.direct
#print axioms SymmetryOrder.Controller.Windows.reversed
#print axioms SymmetryOrder.Controller.Windows.bijective
#print axioms SymmetryOrder.Controller.Windows.forward
#print axioms SymmetryOrder.Controller.Windows.inverse
#print axioms SymmetryOrder.Controller.Windows.fixed
#print axioms SymmetryOrder.Controller.Windows.fixed_back
#print axioms SymmetryOrder.Controller.Windows.reach
#print axioms SymmetryOrder.Controller.Windows.recover
#print axioms SymmetryOrder.Controller.Windows.history
#print axioms SymmetryOrder.Controller.Windows.past
#print axioms SymmetryOrder.Controller.Windows.predict
#print axioms SymmetryOrder.Controller.Windows.uniform
#print axioms SymmetryOrder.Controller.Windows.together
#print axioms SymmetryOrder.Controller.Windows.simultaneous
#print axioms SymmetryOrder.Controller.Windows.cutoff
#print axioms SymmetryOrder.Controller.Windows.spatial
#print axioms SymmetryOrder.Controller.Windows.interchange
#print axioms SymmetryOrder.Controller.Profile.positive
#print axioms SymmetryOrder.Controller.Profile.before
#print axioms SymmetryOrder.Controller.Line.full_gate
#print axioms SymmetryOrder.Controller.Line.probes
#print axioms SymmetryOrder.Controller.Wire.single
#print axioms SymmetryOrder.Controller.Wire.charge
#print axioms SymmetryOrder.Controller.Line.allowance
#print axioms SymmetryOrder.Controller.Line.budget
#print axioms SymmetryOrder.Controller.Line.finite_time
#print axioms SymmetryOrder.Controller.Line.recover
#print axioms SymmetryOrder.Controller.Line.error
#print axioms SymmetryOrder.Controller.Line.decode
#print axioms SymmetryOrder.Controller.Profile.block
#print axioms SymmetryOrder.Controller.Profile.linear
#print axioms SymmetryOrder.Controller.Profile.gradient
#print axioms SymmetryOrder.Controller.Observer.survey
#print axioms SymmetryOrder.Controller.Line.test
#print axioms SymmetryOrder.Controller.Line.loss
