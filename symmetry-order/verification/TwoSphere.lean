import SymmetryOrder.Intrinsic.RatioLaw
import SymmetryOrder.Intrinsic.DustSignal

/-!
# Two symmetry readings, without a transported reference

The observations are made at two distinct radii on a *single* slice of
one exterior. This companion application is compiled separately. Its
receiver takes only the sixth powers of the radii and two raw symmetry
gains. The body, energy, apparatus and old sum are absent from it.
-/

noncomputable section

open Real Set

namespace SymmetryOrder.TwoSphere

open Prediction Rate Rate.Tomography Intrinsic Intrinsic.Spherical Intrinsic.Spherical.Body

/-- A two-point report uses raw gains u,v at sixth powers X,Y. -/
structure Report where
  X : ℝ
  Y : ℝ
  u : ℝ
  v : ℝ

namespace Report

variable (d : Report)

/-- The hardware checks these inequalities before dividing.
For a dark trial both gains vanish. In that case only the sum is known. -/
def ranged := 0 < d.X ∧ d.X < d.Y ∧ 0 < d.u ∧ 0 < d.v
def valid := d.ranged ∧ d.u ≤ d.v ∧ d.X * d.v < d.Y * d.u

def slope := d.Y / d.v - d.X / d.u
def anchor := (d.Y - d.X) / d.slope
def signal := d.X * (d.anchor / d.u - 1)
def mass2 (G : ℝ) := 5 * d.signal / (36 * G^2)
def mass (G : ℝ) := √(d.mass2 G)

/-- The data model. Neither the slope nor the inverse formula occurs in it. -/
def fits (i k : ℝ) :=
  d.X / d.u = (d.X + k) / i ∧ d.Y / d.v = (d.Y + k) / i

variable {d} {i k : ℝ}

/-- The total inverse on the reals returns zero on two zero reports.
The positive radius difference is indispensable, even in that case. -/
theorem restore (r : d.X < d.Y) (f : d.fits i k) : d.anchor = i := by
  rw [anchor,slope,f.1,f.2,← sub_div,add_sub_add_right_eq_sub,
      div_div_eq_mul_div,mul_comm, mul_div_cancel_right₀ _ (sub_pos.mpr r).ne']

theorem decoded (r : d.X < d.Y) (f : d.fits i k) (b : i ≠ 0) :
    d.signal = k := by
  have e := (eq_div_iff b).mp f.1
  rw [signal,restore r f,mul_sub,mul_one,mul_div_left_comm]
  have z : i * (d.X / d.u) = d.X + k := by rw [mul_comm]; exact e
  rw [z]
  ring

theorem unique (r : d.X < d.Y) {j l : ℝ} (f : d.fits i k) (g : d.fits j l)
    (b : i ≠ 0) : i = j ∧ k = l := by
  have a := (restore r f).symm.trans (restore r g)
  subst j
  exact ⟨rfl,(decoded r f b).symm.trans (decoded r g b)⟩

theorem positive_slope (r : d.ranged) :
    0 < d.slope ↔ d.X * d.v < d.Y * d.u := by
  rw [slope,sub_pos,div_lt_div_iff₀ r.2.2.1 r.2.2.2]

theorem admission (r : d.ranged) :
    d.valid ↔ ∃ i k, 0 < i ∧ 0 ≤ k ∧ d.fits i k := by
  have r0 := r
  obtain ⟨x,y,a,b⟩ := r0
  have t := x.trans y
  constructor
  · rintro ⟨_,m,n⟩
    have w : 0 < d.slope := (positive_slope r).mpr n
    have c : 0 < d.anchor := div_pos (sub_pos.mpr y) w
    have u : d.u ≤ d.anchor := by
      rw [anchor,le_div_iff₀ w,slope,mul_sub,mul_div_cancel₀ _ a.ne']
      have h := mul_le_mul_of_nonneg_right m t.le
      rw [← mul_div_assoc,sub_le_sub_iff_right,div_le_iff₀ b]
      linarith
    have p : 0 ≤ d.signal :=
      mul_nonneg x.le (sub_nonneg.mpr ((one_le_div a).mpr u))
    have l : d.X / d.u = (d.X + d.signal) / d.anchor := by
      rw [eq_div_iff c.ne',signal]
      field_simp
      ring
    have e : d.slope * d.anchor = d.Y - d.X := by
      rw [anchor,mul_div_cancel₀ _ w.ne']
    refine ⟨d.anchor,d.signal,c,p,l,?_⟩
    rw [slope,sub_mul, (eq_div_iff c.ne').mp l] at e
    rw [eq_div_iff c.ne']
    linarith
  · rintro ⟨j,l,hj,hl,f⟩
    have z : d.X * j = d.u * (d.X + l) := by
      rw [mul_comm d.u]
      exact (div_eq_div_iff a.ne' hj.ne').mp f.1
    have w : d.Y * j = d.v * (d.Y + l) := by
      rw [mul_comm d.v]
      exact (div_eq_div_iff b.ne' hj.ne').mp f.2
    have p : 0 < d.slope := by
      rw [slope,f.1,f.2,← sub_div,add_sub_add_right_eq_sub]
      exact div_pos (sub_pos.mpr y) hj
    refine ⟨r,?_,(positive_slope r).mp p⟩
    have m : 0 ≤ (d.Y - d.X) * l := mul_nonneg (sub_pos.mpr y).le hl
    have e : d.u = d.X * j / (d.X + l) := (eq_div_iff (by positivity)).mpr z.symm
    have o : d.v = d.Y * j / (d.Y + l) := (eq_div_iff (by positivity)).mpr w.symm
    rw [e,o,div_le_div_iff₀ (by positivity) (by positivity)]
    linarith [mul_nonneg hj.le m]

theorem strict (r : d.ranged) (f : d.fits i k) (b : 0 < i) :
    d.u < d.v ↔ 0 < k := by
  obtain ⟨x,y,a,l⟩ := r
  have z : d.X * i = (d.X + k) * d.u := (div_eq_div_iff a.ne' b.ne').mp f.1
  have w : d.Y * i = (d.Y + k) * d.v := (div_eq_div_iff l.ne' b.ne').mp f.2
  have e : (d.Y - d.X) * (d.u * d.v) * k = (d.X * d.Y * i) * (d.v - d.u) := by
    linear_combination d.X * d.u * w - d.Y * d.v * z
  have t := x.trans y
  rw [← sub_pos,← mul_pos_iff_of_pos_left (by positivity : 0 < d.X * d.Y * i),← e,
    mul_pos_iff_of_pos_left (mul_pos (sub_pos.mpr y) (mul_pos a l))]

theorem more (r : d.X < d.Y) (f : d.fits i k) (z w : ℝ) :
    z / w = (z + k) / i ↔
    (z / w - d.X / d.u) * (d.Y-d.X) = (z - d.X) * d.slope := by
  rw [slope,f.1,f.2,← sub_div,add_sub_add_right_eq_sub]
  have c := (sub_pos.mpr r).ne'
  constructor
  · intro h
    rw [h,← sub_div,add_sub_add_right_eq_sub]
    ring
  · intro h
    apply mul_right_cancel₀ c
    rw [sub_mul] at h
    rw [sub_eq_iff_eq_add.mp h]
    ring

end Report

/-- A snapshot can use any pair of suitable exterior labels.
The hypotheses do not mention a total, the gain sum or an energy zero. -/
structure Snapshot (P : Line) (A : ℝ → ℝ) where
  bound : ℝ
  x : ℝ
  y : ℝ
  good : P.interior A
  outside : P.surrounding bound
  near : bound < x
  far : bound < y
  radii : (P.R x)^6 < (P.R y)^6

open Radio
variable {V : Type*} [AddCommGroup V] [Module ℝ V]
    {P : Line} {A : ℝ → ℝ} (U : Snapshot P A) (B : Experiment V)

def data : Report :=
  ⟨(P.R U.x)^6,(P.R U.y)^6,send B (P.J U.x),send B (P.J U.y)⟩

theorem visible {z : ℝ} (w : U.bound < z) :
    send B (P.J z) = B.I / (1 + 9/5 * (P.J z).round^2) := by
  obtain ⟨m,f⟩ := Tidal.spread_eq (U.outside.2 z w)
  have p := (Intrinsic.predictions B (P.J z).spatial (P.J z).speeds 0).1
  rw [send,p,m,f,add_zero,zero_pow (by decide : 2 ≠ 0),zero_add]

theorem blank : (data U B).u = 0 ↔ B.I = 0 := by
  change send B (P.J U.x) = 0 ↔ B.I = 0
  rw [visible U B U.near,div_eq_zero_iff]
  exact or_iff_left (by positivity)

theorem usable (b : 0 < B.I) : (data U B).ranged := by
  have x := (U.good.2.1 U.x (U.outside.1.trans U.near)).2.1.1
  refine ⟨pow_pos x 6,U.radii,?_,?_⟩
  · change 0 < send B (P.J U.x)
    rw [visible U B U.near]
    positivity
  · change 0 < send B (P.J U.y)
    rw [visible U B U.far]
    positivity

variable {G : ℝ} (g : 0 < G)
include g

theorem straight {z : ℝ} (w : U.bound < z) :
    (P.R z)^6 / send B (P.J z) =
      ((P.R z)^6 + 36/5 * G^2 * (P.entire A G)^2) / B.I := by
  obtain ⟨r,l⟩ := (U.good.2.1 z (U.outside.1.trans w)).2.1
  have f : P.entire A G = (P.R z)^3*(P.J z).round/(2*G) :=
    (P.total U.good U.outside g w).trans ((P.J z).form r l G)
  rw [visible U B w,div_div_eq_mul_div,f]
  congr 1
  field_simp
  ring

theorem fit : (data U B).fits B.I (36/5 * G^2 * (P.entire A G)^2) :=
  ⟨straight U B g U.near,straight U B g U.far⟩

omit g in
theorem current : (data U B).anchor = B.I :=
  Report.restore (d := data U B) U.radii (fit U B (show (0:ℝ) < 1 from one_pos))

theorem succeeds (b : 0 < B.I) :
    (data U B).valid ∧ (data U B).mass2 G = (P.entire A G)^2 ∧
      (data U B).mass G = P.entire A G := by
  have h := fit U B g
  have a := Report.decoded (d := data U B) U.radii h b.ne'
  have c : (data U B).mass2 G = (P.entire A G)^2 := by
    rw [Report.mass2,a]
    field_simp
  refine ⟨(Report.admission (usable U B b)).mpr ⟨_,_,b,by positivity,h⟩,c,?_⟩
  rw [Report.mass,c,sqrt_sq_eq_abs,abs_of_nonneg (P.mass_nonneg U.good g)]

theorem detects_source (b : 0 < B.I) :
    (data U B).u < (data U B).v ↔ 0 < P.entire A G := by
  have e := P.mass_nonneg U.good g
  rw [Report.strict (usable U B b) (fit U B g) b,
    mul_pos_iff_of_pos_left (by positivity : 0 < (36/5:ℝ)*G^2)]
  constructor
  · intro z
    by_contra! p
    exact z.ne' (by rw [le_antisymm p e]; norm_num)
  · intro z
    exact pow_pos z 2

omit g in
theorem independent {W : Type*} [AddCommGroup W] [Module ℝ W]
    {Q : Line} {D : ℝ → ℝ} (T : Snapshot Q D) (C : Experiment W) :
    (data U B).anchor = (data T C).anchor ↔ B.I = C.I := by
  rw [current,current]

omit g in
theorem identifies {C D : Type*} [Ring C] [StarRing C] [Algebra ℝ C] [StarModule ℝ C]
    [Ring D] [StarRing D] [Algebra ℝ D] [StarModule ℝ D]
    (j : D →⋆ₐ[ℝ] C) (h : bounded C) :
    (∀ p q : State C, (data U (observe (restrictState p j) (restrictState q j))).anchor =
      (observe p q).I) ↔ determines j := by
  rw [← Intrinsic.criterion j h]
  constructor
  · intro z p q H K c d
    rw [Intrinsic.sum,Intrinsic.sum,← current U (observe (restrictState p j) (restrictState q j))]
    exact (z p q).symm
  · intro u p q
    rw [current]
    simpa only [Intrinsic.sum] using (u p q 0 0 0 0).symm

section

variable (M : Model) {J : Set ℝ} (o : IsOpen J) (c : IsPreconnected J)
    (h : ∀ t ∈ J, M.active t) (v : ∀ t ∈ J, M.isolated t) {s t : ℝ} (hs : s ∈ J) (ht : t ∈ J)

include o c h v hs ht in
theorem two_epochs {W : Type*} [AddCommGroup W] [Module ℝ W] (C : Experiment W)
    (left : Snapshot (M.slice s) (M.A s)) (right : Snapshot (M.slice t) (M.A t))
    (a : 0 < B.I) (b : 0 < C.I) :
    ((data left B).anchor = (data right C).anchor ↔ B.I = C.I) ∧
    (data left B).mass G = (data right C).mass G ∧
    (data right C).mass G = M.energy G t := by
  obtain ⟨_,_,u⟩ := succeeds left B g a
  obtain ⟨_,_,w⟩ := succeeds right C g b
  exact ⟨independent left B right C,
    u.trans ((M.conserved g o c h v hs ht).trans w.symm),w⟩

end

omit g in
theorem dark_failure : ∃ d : Report, d.X < d.Y ∧ d.u = 0 ∧ d.v = 0 ∧
    d.anchor = 0 ∧ (∀ k : ℝ, d.fits 0 k) := by
  refine ⟨⟨1,2,0,0⟩,by norm_num,rfl,rfl,?_,?_⟩
  · norm_num [Report.anchor,Report.slope]
  · intro k
    simp [Report.fits]

omit g in
theorem single_collision : ∃ i j k l u : ℝ, 0 < i ∧ i < j ∧ j ≤ 1/2 ∧
    0 ≤ k ∧ k < l ∧ 0 < u ∧ u = i/(1+k) ∧ u = j/(1+l) := by
  exact ⟨1/4,1/2,0,1,1/4,by norm_num⟩

omit g in
theorem indistinct_radii : ∃ d : Report, 0 < d.X ∧ d.X = d.Y ∧ 0 < d.u ∧
    d.fits (1/4) 0 ∧ d.fits (1/2) 1 := by
  refine ⟨⟨1,1,1/4,1/4⟩,?_⟩
  norm_num [Report.fits]

omit g in
theorem sample :
    let d : Report := ⟨1,64,1/4,32/65⟩
    d.valid ∧ d.anchor = 1/2 ∧ d.signal = 1 ∧ d.mass2 1 = 5/36 := by
  norm_num [Report.valid,Report.ranged,Report.mass2,Report.signal,Report.anchor,Report.slope]

omit g in
theorem spurious_third :
    let d : Report := ⟨1,64,1/4,32/65⟩
    d.valid ∧ ¬ ∃ i k : ℝ, 0 < i ∧ d.fits i k ∧ 729 / (1/4:ℝ) = (729+k)/i := by
  dsimp
  refine ⟨by norm_num [Report.valid,Report.ranged],?_⟩
  rintro ⟨i,k,a,w,b⟩
  have e := Report.unique (d := ⟨1,64,1/4,32/65⟩)
    (by norm_num) w (show Report.fits _ (1/2) 1 by norm_num [Report.fits]) a.ne'
  rw [e.1,e.2] at b
  norm_num at b

omit g

theorem normalized {d : Report} (r : d.ranged) :
    d.valid ∧ d.anchor ≤ 1/2 ↔
    ∃ i k, 0 < i ∧ i ≤ 1/2 ∧ 0 ≤ k ∧ d.fits i k := by
  constructor
  · rintro ⟨v,h⟩
    obtain ⟨i,k,u,w,f⟩ := (Report.admission r).mp v
    exact ⟨i,k,u,(Report.restore r.2.1 f) ▸ h,w,f⟩
  · rintro ⟨i,k,u,j,w,f⟩
    exact ⟨(Report.admission r).mpr ⟨i,k,u,w,f⟩,(Report.restore r.2.1 f).le.trans j⟩

theorem cap : (data U B).anchor ≤ 1/2 := by
  rw [current]
  exact B.bounds.2

theorem stale {d : Report} {i k : ℝ} (f : d.fits i k) (b : 0 < i)
    (x : 0 < d.X) (a : 0 < d.u) (old : ℝ) :
    d.X * (old/d.u - 1) - k = d.X * ((old-i)/d.u) ∧
    (d.X * (old/d.u - 1) = k ↔ old = i) := by
  have z := (div_eq_div_iff a.ne' b.ne').mp f.1
  have e : d.X * (old/d.u - 1) - k = d.X * ((old-i)/d.u) := by
    field_simp
    linarith
  refine ⟨e,?_⟩
  rw [← sub_eq_zero,e,mul_eq_zero,div_eq_zero_iff,sub_eq_zero]
  simp [x.ne',a.ne']

/-- Integer inequalities used by the receiver imply an outward enclosure. -/
theorem enclose {l u q : ℝ} (a : 0 ≤ l) (b : 0 ≤ u)
    (c : l^2 ≤ q) (d : q ≤ u^2) : l ≤ √q ∧ √q ≤ u := by
  exact ⟨(le_sqrt a ((sq_nonneg l).trans c)).mpr c,(sqrt_le_iff).mpr ⟨b,d⟩⟩

/-! A positive gain interval at an exactly known radius. No independence,
probability model or finite error distribution is assumed. -/
structure Band where
  X : ℝ
  lo : ℝ
  hi : ℝ
  x : 0 < X
  a : 0 < lo
  b : lo ≤ hi

def left (e : Band) (k : ℝ) := e.lo + (e.lo/e.X)*k
def right (e : Band) (k : ℝ) := e.hi + (e.hi/e.X)*k
def inside (e : Band) (i k : ℝ) :=
  e.lo ≤ i/(1 + k/e.X) ∧ i/(1 + k/e.X) ≤ e.hi

theorem bounds_raw (e : Band) (i : ℝ) {k : ℝ} (h : 0 ≤ k) :
    inside e i k ↔ left e k ≤ i ∧ i ≤ right e k := by
  have u := e.x
  have v : 0 < 1 + k/e.X := by positivity
  rw [inside,le_div_iff₀ v,div_le_iff₀ v,left,right]
  rw [show e.lo * (1+k/e.X) = e.lo + e.lo/e.X*k by ring,
    show e.hi * (1+k/e.X) = e.hi + e.hi/e.X*k by ring]

theorem sharp_bound (e : Band) {i k : ℝ} (h : 0 ≤ k)
    (v : inside e i k) (w : i ≤ 1/2) : k ≤ e.X * ((1/2)/e.lo - 1) := by
  have p := ((bounds_raw e i h).mp v).1.trans w
  have a := e.a
  have x := e.x
  unfold left at p
  field_simp at p ⊢
  linarith

variable {ι : Type*} (E : ι → Band)

/-- Lifting to the (gain, signal) plane is exact. -/
def possible (i k : ℝ) := 0 < i ∧ i ≤ 1/2 ∧ 0 ≤ k ∧ ∀ j, inside (E j) i k
def cuts (k : ℝ) :=
  0 ≤ k ∧ (∀ j, left (E j) k ≤ 1/2) ∧ ∀ j m, left (E j) k ≤ right (E m) k

theorem project [Nonempty ι] (k : ℝ) : (∃ i, possible E i k) ↔ cuts E k := by
  constructor
  · rintro ⟨i,_,a,h,w⟩
    have u j := (bounds_raw _ _ h).mp (w j)
    exact ⟨h,fun j => (u j).1.trans a,fun j m => (u j).1.trans (u m).2⟩
  · rintro ⟨h,a,c⟩
    let D := Set.range (fun j => left (E j) k)
    have w : BddAbove D := ⟨1/2,by rintro _ ⟨j,rfl⟩; exact a j⟩
    have n : D.Nonempty := Set.range_nonempty _
    have q (j : ι) : left (E j) k ≤ sSup D := le_csSup w ⟨j,rfl⟩
    let z := Classical.arbitrary ι
    have p := (E z).x
    have t := (E z).a
    have y : 0 < left (E z) k := by unfold left; positivity
    refine ⟨sSup D,y.trans_le (q z),csSup_le n ?_,h,fun j => (bounds_raw _ _ h).mpr ⟨q j,csSup_le n ?_⟩⟩
    · rintro _ ⟨j,rfl⟩
      exact a j
    · rintro _ ⟨m,rfl⟩
      exact c m _

theorem cross (e f : Band) (k : ℝ) :
    left e k ≤ right f k ↔ (e.lo/e.X - f.hi/f.X)*k ≤ f.hi-e.lo := by
  rw [left,right]
  constructor <;> intro h <;> linarith

/-- The three branches of intersection with a closed half-line. -/
theorem cut (c d k : ℝ) : c*k ≤ d ↔
    (if 0 < c then k ≤ d/c else if c < 0 then d/c ≤ k else 0 ≤ d) := by
  split_ifs with h w
  · rw [le_div_iff₀ h,mul_comm]
  · rw [div_le_iff_of_neg w,mul_comm]
  · rw [le_antisymm (le_of_not_gt h) (le_of_not_gt w),zero_mul]


/-- Positivity is forced precisely when the gain intervals have no
common allowed value. Use the feasibility test first to rule out empty data. -/
theorem zero_test [Nonempty ι] :
    (∃ i, possible E i 0) ↔
    (∀ j, (E j).lo ≤ 1/2) ∧ ∀ j m, (E j).lo ≤ (E m).hi := by
  simp [project E 0,cuts,left,right]

theorem endpoint {k w i j : ℝ}
   (a : ∃ n, i = left (E n) k)
    (b : j = 1/2 ∨ ∃ n, j = right (E n) w) :
    ∀ x y, k ≤ y → y ≤ w → possible E x y → i ≤ x ∧ x ≤ j := by
  intro x y l r u
  have z n := (bounds_raw _ _ u.2.2.1).mp (u.2.2.2 n)
  have p n := (E n).x
  have q n := (E n).a
  constructor
  · obtain ⟨n,rfl⟩ := a
    exact le_trans (add_le_add le_rfl (mul_le_mul_of_nonneg_left l
      (div_nonneg (q n).le (p n).le))) (z n).1
  · rcases b with rfl | ⟨n,rfl⟩
    · exact u.2.1
    · have b := (q n).le.trans (E n).b
      exact (z n).2.trans (add_le_add le_rfl
        (mul_le_mul_of_nonneg_left r (div_nonneg b (p n).le)))

/-- A real, nonstationary, positive-mass example with no stored reference.
The input pair can change between runs. -/
def dustPair {t x y : ℝ} (h : 0 < t) (p : 1 < x) (q : 1 < y)
    (u : (Dust.R t x)^6 < (Dust.R t y)^6) :
    Snapshot (Dust.system.slice t) (Dust.A t) :=
  ⟨1,x,y,(Dust.active h).1,Dust.outer h,p,q,u⟩

include g in
theorem expanding {t x y : ℝ} (h : 0 < t) (p : 1 < x) (q : 1 < y)
    (u : (Dust.R t x)^6 < (Dust.R t y)^6) (a : 0 < B.I) :
    let d := data (dustPair h p q u) B
    d.anchor = B.I ∧ d.mass G = 1024/(30375*G) ∧ d.u < d.v := by
  let T := dustPair h p q u
  have m := Dust.net h g
  have w : 2*(8/15)^3/(9*G) = 1024/(30375*G) := by ring
  exact ⟨current T B,(succeeds T B g a).2.2.trans (m.1.trans w),
    (detects_source T B g a).mpr m.2⟩

open Filter in
theorem available {t x : ℝ} (h : 0 < t) (p : 1 < x) :
    ∃ y, x < y ∧ (Dust.R t x)^6 < (Dust.R t y)^6 := by
  obtain ⟨y,a,b⟩ := ((eventually_gt_atTop x).and
    ((Dust.unbounded t h).eventually (eventually_gt_atTop (Dust.R t x)))).exists
  exact ⟨y,a,pow_lt_pow_left₀ b (Dust.geometry h (one_pos.trans p)).1.le (by decide)⟩

#print axioms Report.restore
#print axioms Report.decoded
#print axioms Report.unique
#print axioms Report.positive_slope
#print axioms Report.admission
#print axioms Report.strict
#print axioms Report.more
#print axioms visible
#print axioms blank
#print axioms usable
#print axioms straight
#print axioms fit
#print axioms current
#print axioms succeeds
#print axioms detects_source
#print axioms independent
#print axioms identifies
#print axioms two_epochs
#print axioms dark_failure
#print axioms single_collision
#print axioms indistinct_radii
#print axioms sample
#print axioms spurious_third
#print axioms normalized
#print axioms cap
#print axioms stale
#print axioms enclose
#print axioms bounds_raw
#print axioms sharp_bound
#print axioms project
#print axioms cross
#print axioms cut
#print axioms zero_test
#print axioms endpoint
#print axioms expanding
#print axioms available

end SymmetryOrder.TwoSphere
