import SymmetryOrder.Intrinsic.Twins
import SymmetryOrder.Intrinsic.GainMass

/-!
# Which gravitational predictions are actually forced by a conserved datum?

Two logical tests are separated here. An unrestricted implication quantifies
over every reversible rearrangement of a set. A physical implication concerns
only the transitions supplied by a theory. No swap of different stars is
asserted to be a solution of Einstein's equations.
-/

noncomputable section

open Set Real

namespace SymmetryOrder.ScaleTest

open Intrinsic Intrinsic.Star Intrinsic.Spherical
open Directional.Axes (Six)
open Rate

section Logic

variable {X Y : Type*} (readout : X → Y) (energy : X → ℝ)

def decodes := ∃ f : Y → ℝ, ∀ x, f (readout x) = energy x

def reversible := ∀ step : X → X, Function.Involutive step →
    (∀ x, readout (step x) = readout x) → ∀ x, energy (step x) = energy x

theorem levels :
    decodes readout energy ↔ ∀ a b, readout a = readout b → energy a = energy b := by
  classical
  constructor
  · rintro ⟨f,h⟩ a b e
    rw [← h a,← h b,e]
  · intro h
    refine ⟨fun y => if r : ∃ x, readout x = y then energy r.choose else 0,?_⟩
    intro a
    have r : ∃ x, readout x = readout a := ⟨a,rfl⟩
    dsimp only
    rw [dif_pos r]
    exact h _ _ r.choose_spec

/-- Involutions already detect all failures of the unrestricted implication. -/
theorem factorization : reversible readout energy ↔ decodes readout energy := by
  classical
  rw [levels]
  constructor
  · intro h a b e
    by_cases q : a = b
    · rw [q]
    let step (x : X) := if x = a then b else if x = b then a else x
    have u : Function.Involutive step := by
      intro x
      by_cases w : x = a
      · simp [step,w,Ne.symm q]
      by_cases v : x = b
      · simp [step,v,Ne.symm q]
      · simp [step,v,w]
    have p : ∀ x, readout (step x) = readout x := by
      intro x
      by_cases v : x = a
      · simp [step,v,e]
      by_cases z : x = b
      · simp [step,z,e,Ne.symm q]
      · simp [step,v,z]
    simpa [step] using (h step u p a).symm
  · intro h step _ s x
    exact h _ _ (s x)

/-- Allowed transitions preserving the measured datum. The relation
may encode constraints on dynamics, geometry and boundary conditions. -/
def edges (R : X → X → Prop) (a b : X) := R a b ∧ readout a = readout b

theorem allowed (R : X → X → Prop) :
    (∀ a b, edges readout R a b → energy a = energy b) ↔
    ∀ a b, Relation.EqvGen (edges readout R) a b → energy a = energy b := by
  constructor
  · intro h a b path
    induction path with
    | rel a b r => exact h a b r
    | refl => rfl
    | symm _ _ _ u => exact u.symm
    | trans _ _ _ _ _ u w => exact u.trans w
  · intro h a b e
    exact h _ _ (.rel _ _ e)

theorem reachability (R : X → X → Prop) :
    (∀ E : X → ℝ, (∀ a b, edges readout R a b → E a = E b) → decodes readout E) ↔
    ∀ a b, readout a = readout b → Relation.EqvGen (edges readout R) a b := by
  classical
  constructor
  · intro h a b e
    let P (x : X) := Relation.EqvGen (edges readout R) a x
    let E (x : X) : ℝ := if P x then 1 else 0
    have s : ∀ x y, edges readout R x y → E x = E y := by
      intro x y v
      have g : Relation.EqvGen (edges readout R) x y := .rel x y v
      have k : P x ↔ P y := ⟨fun w => .trans _ _ _ w g,
        fun w => .trans _ _ _ w (.symm _ _ g)⟩
      simp [E,k]
    have f := (levels _ _).mp (h E s) _ _ e
    have yes : P a := .refl _
    by_contra n
    have no : ¬ P b := n
    simp [E,yes,no] at f
  · intro h E s
    exact (levels _ _).mpr fun x y e => (allowed _ _ _).mp s _ _ (h x y e)

end Logic

abbrev Profile := ℝ → Six ℝ × Six ℝ

/-- The dimensionless coordinate is lambda = areal radius / surface radius.
Only C,H are read in the marked orthonormal frame. At the interface use
the interior limit. Nonpositive labels are dummy values. -/
def profile (B : Body) : Profile := fun l =>
  if 0 < l then
    let j := if l ≤ 1 then B.insideJet (l*B.R) 0 else B.outsideJet (l*B.R) 0
    (j.spatial,j.speeds)
  else (0,0)

theorem external (B : Body) {l : ℝ} (h : 1 < l) :
    let v := B.c/(2*l^3)
    profile B l = (diagonal (2*v) (-v) (-v),diagonal 0 0 0) := by
  have x := B.radius
  have q := one_pos.trans h
  have p : B.R ≤ l*B.R := le_mul_of_one_le_left x.le h.le
  have d := Twins.data B p 0
  have e : B.tide (l*B.R) = B.c/(2*l^3) := by
    rw [Body.tide,Body.m]
    field_simp
  unfold profile
  simp only [if_pos q,if_neg h.not_ge,d.1,d.2,e]

theorem internal (B : Body) {l : ℝ} (x : 0 < l) (h : l ≤ 1) :
    profile B l = (diagonal B.c B.c B.c,diagonal 0 0 0) := by
  have p : l*B.R ∈ Ioc (0:ℝ) B.R :=
    ⟨mul_pos x B.radius,mul_le_of_le_one_left B.radius.le h⟩
  obtain ⟨v,w,_⟩ := B.inside_curvature p 0
  have m : (B.insideJet (l*B.R) 0).spatial = diagonal B.c B.c B.c := by
    simp only [Jet.spatial,Jet.round,Jet.cross,Body.insideJet] at v w ⊢
    congr 1 <;> linarith
  unfold profile
  rw [if_pos x,if_pos h]
  exact Prod.ext m rfl

theorem profiles (A B : Body) : profile A = profile B ↔ A.c = B.c := by
  constructor
  · intro e
    have d := congrFun e 1
    rw [internal A one_pos le_rfl,internal B one_pos le_rfl] at d
    exact congrFun (congrArg Prod.fst d) 0
  · intro q
    funext l
    by_cases k : 0 < l
    · rcases le_or_gt l 1 with h | h
      · rw [internal A k h,internal B k h,q]
      · rw [external A h,external B h,q]
    · simp [profile,k]

/-! All component values, at all relative radii and all programmed
offsets for a fixed prediction task. -/
variable {V : Type*} [AddCommGroup V] [Module ℝ V] (P : Experiment V)

def readings (B : Body) (l : ℝ) (control : Six ℝ → Six ℝ → Six ℝ × Six ℝ) :=
  let u := profile B l
  let a := control u.1 u.2
  (sym P a.1 a.2,ord P a.1 a.2)

def sums (B : Body) (l : ℝ) (control : Six ℝ → Six ℝ → Six ℝ × Six ℝ) :=
  (readings P B l control).1 + (readings P B l control).2

theorem two_outputs {A B : Body} (q : A.c = B.c) :
    readings P A = readings P B := by
  funext l test
  rw [readings,readings,(profiles A B).mpr q]

theorem one_output (A B : Body) : sums P A = sums P B := by
  funext l test
  exact (Intrinsic.sum P _ _).trans (Intrinsic.sum P _ _).symm

theorem metric (B : Body) (G : ℝ) :
    Jet.mass G B.R 0 (B.outer B.R) = B.c * B.R^3 / (2*G) := by
  rw [B.sphere_mass le_rfl,Body.mass,Body.m,div_div]

variable {G : ℝ} (g : 0 < G)

include g

theorem positive (B : Body) : 0 < B.mass G := div_pos B.mpos g

theorem mass_order {A B : Body} (q : A.c = B.c) (r : A.R < B.R) :
    A.mass G < B.mass G := by
  have k := pow_lt_pow_left₀ r A.radius.le (by decide : 3 ≠ 0)
  rw [Body.mass,Body.mass,Body.m,Body.m,← q]
  exact div_lt_div_of_pos_right
    (div_lt_div_of_pos_right (mul_lt_mul_of_pos_left k A.positive) (by norm_num)) g

theorem same_mass {A B : Body} (q : profile A = profile B) :
    A.mass G = B.mass G ↔ A.R = B.R := by
  have e := (profiles A B).mp q
  constructor
  · intro w
    exact le_antisymm (le_of_not_gt fun h => (mass_order g e.symm h).ne w.symm)
      (le_of_not_gt fun h => (mass_order g e h).ne w)
  · intro r
    rw [Body.mass,Body.mass,Body.m,Body.m,e,r]

/-- Among all possible supplements, resolving the absolute radius is
necessary and sufficient. A supplement may measure a derivative instead. -/
theorem supplement {Y : Type*} (extra : Body → Y) :
    decodes (fun B => (profile B,extra B)) (fun B => B.mass G) ↔
    decodes (fun B => (profile B,extra B)) Body.R := by
  rw [levels,levels]
  exact ⟨fun h A B e => (same_mass g (congrArg Prod.fst e)).mp (h A B e),
    fun h A B e => (same_mass g (congrArg Prod.fst e)).mpr (h A B e)⟩

theorem radius_suffices :
    decodes (fun B : Body => (profile B,B.R)) (fun B => B.mass G) :=
  (supplement g Body.R).mpr ⟨Prod.snd,fun _ => rfl⟩

omit g in
theorem absolute_scale (B : Body) {l : ℝ} (h : 1 < l) (γ : ℝ) :
    let j := B.outsideJet (l*B.R) 0
    (l*B.R)^3 * j.round / (2*γ) = B.mass γ := by
  have p := B.radius
  have q := one_pos.trans h
  have r : B.R ≤ l*B.R := le_mul_of_one_le_left p.le h.le
  dsimp only
  rw [(B.outside_curvature r 0).1,Body.tide,Body.mass,
    mul_left_comm, mul_div_cancel₀ _ (by positivity : (l*B.R)^3 ≠ 0)]
  ring

/-- Every strictly positive mass is attained at fixed G and fixed
compactness 1/2, without modifying the experiment or its normalization. -/
theorem every_mass (m : ℝ) (u : 0 < m) :
    ∃ B : Body, B.c * B.R^2 = 1/2 ∧ B.mass G = m := by
  let r := 4*G*m
  have p : 0 < r := by unfold r; positivity
  have h : 1/(2*r^2)*r^2 = 1/2 := by field_simp
  refine ⟨⟨1/(2*r^2),r,by positivity,p,by rw [h]; norm_num⟩,h,?_⟩
  change 1/(2*r^2)*r^3/2/G = m
  unfold r
  field_simp
  norm_num

theorem no_calibration_from_sum :
    ¬ reversible (sums P) (fun B => B.mass G) := by
  obtain ⟨A,_,a⟩ := every_mass g 1 one_pos
  obtain ⟨B,_,b⟩ := every_mass g 2 (by norm_num)
  intro h
  have w := (levels _ _).mp ((factorization _ _).mp h) A B (one_output P A B)
  rw [a,b] at w
  norm_num at w

/-- A physical upper endpoint in the admissible star class. -/
def largest (B : Body) : Body where
  c := B.c
  R := √((3/4)/B.c)
  positive := B.positive
  radius := sqrt_pos.mpr (div_pos (by norm_num) B.positive)
  compactness := by
    rw [sq_sqrt (div_nonneg (by norm_num) B.positive.le),mul_div_cancel₀ _ B.positive.ne']

omit g in
theorem extreme (B : Body) :
    profile (largest B) = profile B ∧
    (largest B).c * (largest B).R^2 = 3/4 := by
  refine ⟨(profiles _ _).mpr rfl,?_⟩
  change B.c * (√((3/4)/B.c))^2 = _
  rw [sq_sqrt (div_nonneg (by norm_num) B.positive.le),mul_div_cancel₀ _ B.positive.ne']

theorem upper {A B : Body} (e : profile A = profile B) :
    A.mass G ≤ (largest B).mass G := by
  have p := (profiles _ _).mp e
  have r : A.R ≤ (largest B).R := by
    change A.R ≤ √((3/4)/B.c)
    apply le_sqrt_of_sq_le
    rw [le_div_iff₀ B.positive,mul_comm,← p]
    exact A.compactness
  rcases r.eq_or_lt with q|q
  · exact ((same_mass g (e.trans (extreme B).1.symm)).mpr q).le
  · exact (mass_order g (B := largest B) p q).le

omit g in
theorem shrink (B : Body) {u : ℝ} (p : 0 < u) (q : u ≤ 1) :
    ∃ A : Body, profile A = profile B ∧ A.R = u*B.R ∧
    A.mass G = u^3 * B.mass G := by
  have r := mul_le_of_le_one_left B.radius.le q
  have w := mul_pos p B.radius
  have m : B.c * (u*B.R)^2 ≤ 3/4 :=
    (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ w.le r 2) B.positive.le).trans B.compactness
  refine ⟨⟨B.c,u*B.R,B.positive,w,m⟩,(profiles _ _).mpr rfl,rfl,?_⟩
  simp only [Body.mass,Body.m]
  ring

theorem tiny (B : Body) {ε : ℝ} (p : 0 < ε) :
    ∃ A : Body, profile A = profile B ∧ A.mass G < ε := by
  have k := positive g B
  let u := min 1 ((ε/2)/(B.mass G))
  have a : 0 < u := lt_min one_pos (div_pos (half_pos p) k)
  have b : u ≤ 1 := min_le_left _ _
  obtain ⟨A,e,_,v⟩ := shrink (G := G) B a b
  have l : u^3 ≤ u := by
    have d := pow_le_pow_left₀ a.le b 2
    rw [one_pow] at d
    rw [pow_succ]
    exact mul_le_of_le_one_left a.le d
  have q : u * B.mass G ≤ ε/2 := (le_div_iff₀ k).mp (min_le_right _ _)
  refine ⟨A,e,?_⟩
  rw [v]
  exact ((mul_le_mul_of_nonneg_right l k.le).trans q).trans_lt (half_lt_self p)

def fits (B : Body) (G y δ : ℝ) :=
  ∀ A, profile A = profile B → |y - A.mass G| ≤ δ

/-- Exact criterion for a guaranteed absolute error on one complete
profile. The endpoint 0 is approached and is never a star mass. -/
theorem interval (B : Body) (y δ : ℝ) :
    fits B G y δ ↔ (largest B).mass G - δ ≤ y ∧ y ≤ δ := by
  constructor
  · intro h
    have l := (abs_le.mp (h _ (extreme B).1)).1
    refine ⟨by linarith,?_⟩
    by_contra! y0
    obtain ⟨A,e,r⟩ := tiny g B (sub_pos.mpr y0)
    linarith [(abs_le.mp (h A e)).2]
  · rintro ⟨l,r⟩ A e
    rw [abs_le]
    have w := upper g e
    have p := positive g A
    constructor <;> linarith

theorem minimax (B : Body) (δ : ℝ) :
    (∃ y, fits B G y δ) ↔ (largest B).mass G/2 ≤ δ := by
  constructor
  · rintro ⟨y,u⟩
    obtain ⟨h,w⟩ := (interval g B y δ).mp u
    linarith
  · intro p
    exact ⟨(largest B).mass G/2,(interval g B _ _).mpr ⟨by linarith,p⟩⟩

theorem only_center (B : Body) (y : ℝ) :
    fits B G y ((largest B).mass G/2) ↔ y = (largest B).mass G/2 := by
  rw [interval g]
  constructor
  · rintro ⟨u,v⟩
    linarith
  · rintro rfl
    constructor <;> linarith

theorem no_factor (B : Body) {L : ℝ} (p : 0 < L) :
    ¬ ∃ y, ∀ A, profile A = profile B →
      A.mass G ≤ L*y ∧ y ≤ L*A.mass G := by
  rintro ⟨y,v⟩
  have u := (v B rfl).1
  have k : 0 < y := (mul_pos_iff_of_pos_left p).mp ((positive g B).trans_le u)
  obtain ⟨A,e,h⟩ := tiny g B (div_pos k p)
  have w := (lt_div_iff₀ p).mp h
  linarith [(v A e).2]

theorem unbounded_error (f : Profile → ℝ) (δ : ℝ) :
    ∃ A : Body, δ < |f (profile A) - A.mass G| := by
  by_contra! h
  obtain ⟨B,_,r⟩ := every_mass g (2*|δ|+1) (by positivity)
  have s : fits B G (f (profile B)) δ := by
    intro A e
    rw [← e]
    exact h A
  have a := (minimax g B δ).mp ⟨_,s⟩
  have b := upper g (A := B) rfl
  linarith [le_abs_self δ]

/-- Stronger than a single pair of exterior probes. The two stars give
identical profiles, hence identical ordered *pairs* of nonlinear gains
for every setting, yet their masses can have an arbitrarily large ratio. -/
theorem separation (B : Body) (L : ℝ) :
    ∃ A, profile A = profile B ∧ readings P A = readings P B ∧
    0 < A.mass G ∧ L * A.mass G < B.mass G := by
  let d := max 1 L
  have h : 0 < d := lt_of_lt_of_le one_pos (le_max_left _ _)
  obtain ⟨A,e,u⟩ := tiny g B (div_pos (positive g B) h)
  have s := (lt_div_iff₀ h).mp u
  refine ⟨A,e,two_outputs P ((profiles A B).mp e),positive g A,?_⟩
  rw [mul_comm]
  exact (mul_le_mul_of_nonneg_left (le_max_right 1 L) (positive g A).le).trans_lt s

/-- Write the actual symmetry reading for the unshifted exterior
protocol. No mass or absolute radius enters its control. -/
def wire (B : Body) (l : ℝ) :=
  (readings P B l (fun C H => (H,counter C 0))).1

theorem decoded (B : Body) {l : ℝ} (h : 1 < l) (a : 0 < P.I) :
    Radio.meter G (l*B.R) P.I (wire P B l) = B.mass G := by
  have p := mul_pos (one_pos.trans h) B.radius
  have q := le_mul_of_one_le_left B.radius.le h.le
  have e : wire P B l = Radio.send P (B.outsideJet (l*B.R) 0) := by
    simp [wire,readings,profile,one_pos.trans h,h.not_ge,Radio.send]
  rw [e,Radio.absolute P a (Intrinsic.sum P) g _ (Tidal.vacuum _ (B.exterior q 0).1) p (by rfl)]
  change |Jet.mass G (l*B.R) (l*B.R*0) (l*B.R*(B.outer (l*B.R)/(l*B.R)))| = _
  rw [mul_zero,mul_div_cancel₀ _ p.ne',B.sphere_mass q,abs_of_pos (positive g B)]

theorem single_gain {l : ℝ} (h : 1 < l) (a : 0 < P.I) :
    decodes (fun B : Body => (wire P B l,l*B.R)) (fun B => B.mass G) :=
  ⟨fun (z : ℝ × ℝ) => Radio.meter G z.2 P.I z.1,fun B => decoded P g B h a⟩

theorem one_radius {l : ℝ} (h : 1 < l) (a : 0 < P.I) (A B : Body)
    (u : wire P A l = wire P B l) :
    A.mass G = B.mass G ↔ A.R = B.R := by
  let v := l^3 * √((5/9) * Rate.squared P.I (wire P B l)) / (2*G)
  have q (D : Body) (w : wire P D l = wire P B l) : D.mass G = D.R^3 * v := by
    rw [← decoded P g D h a,w]
    unfold Radio.meter v
    ring
  have p : v ≠ 0 := by
    intro r
    have e := q B rfl
    rw [r,mul_zero] at e
    exact (positive g B).ne' e
  rw [q A u,q B rfl]
  constructor
  · intro z0
    have z := mul_right_cancel₀ p z0
    rcases lt_trichotomy A.R B.R with s|s|s
    · exact False.elim ((pow_lt_pow_left₀ s A.radius.le (by decide : 3 ≠ 0)).ne z)
    · exact s
    · exact False.elim ((pow_lt_pow_left₀ s B.radius.le (by decide : 3 ≠ 0)).ne z.symm)
  · intro z
    rw [z]

/-- Exact sufficiency test for an arbitrary further datum, given just
one gain rather than the entire profile. -/
theorem one_supplement {l : ℝ} (h : 1 < l) (a : 0 < P.I)
    {Y : Type*} (extra : Body → Y) :
    decodes (fun B => (wire P B l,extra B)) (fun B => B.mass G) ↔
    decodes (fun B => (wire P B l,extra B)) Body.R := by
  rw [levels,levels]
  exact ⟨fun u A B e => (one_radius P g h a A B (congrArg (@Prod.fst ℝ Y) e)).mp (u A B e),
    fun u A B e => (one_radius P g h a A B (congrArg (@Prod.fst ℝ Y) e)).mpr (u A B e)⟩

#print axioms levels
#print axioms factorization
#print axioms allowed
#print axioms reachability
#print axioms external
#print axioms internal
#print axioms profiles
#print axioms two_outputs
#print axioms one_output
#print axioms metric
#print axioms positive
#print axioms mass_order
#print axioms same_mass
#print axioms supplement
#print axioms radius_suffices
#print axioms absolute_scale
#print axioms every_mass
#print axioms no_calibration_from_sum
#print axioms extreme
#print axioms upper
#print axioms shrink
#print axioms tiny
#print axioms interval
#print axioms minimax
#print axioms only_center
#print axioms no_factor
#print axioms unbounded_error
#print axioms separation
#print axioms decoded
#print axioms single_gain
#print axioms one_radius
#print axioms one_supplement

end SymmetryOrder.ScaleTest
