import SymmetryOrder.Directional.HopfSweep
import SymmetryOrder.Kasner.Recovery
import SymmetryOrder.Kasner.Absolute

/-!
# Exact input tests for the numerical receiver

A separate client of the published library. We study arbitrary reported data,
including inconsistent data, before supplying a state or a physical history.
All operations below are over the reals. Numerical quadrature and rounding in
readout.py are outside these theorems.
-/

noncomputable section

open Real Set MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Receiver

section Tensor

open Directional Directional.Axes Rate Rate.Directions

/-- The seven raw gains, in order 0, xy±, yz±, zx±. -/
def fits (i z : ℝ) (s K : Six ℝ) : Prop :=
  signal i (read K) 0 = z ∧ ∀ j, signal i (read K) (offset j) = s j

def rays (i z : ℝ) (s : Six ℝ) (j : Fin 6) :=
  (1+6*(squared i z - squared i (s j)))/2

variable {i z : ℝ} {s K : Six ℝ}

theorem detected (hi : 0 < i) (h : fits i z s K) :
    rays i z s = read K ∧ squared i z = square (read K) := by
  have h1 := calibrated hi (read K)
  refine ⟨?_, by rw [← h.1, h1.1]⟩
  funext j
  rw [rays, ← h.1, ← h.2 j]
  change coordinate (fun c => squared i (signal i (read K) c)) j = _
  rw [h1.2, Directional.Axes.recover]

theorem decode_unique (hi : 0 < i) (h : fits i z s K) :
    K = decode (rays i z s) := by rw [(detected hi h).1, inverse]

theorem from_distance (hi : 0 < i) (hz : 0 < z)
    {x c : Six ℝ} (h : Directional.Axes.dist x c = squared i z) : signal i x c = z := by
  rw [signal,h,squared,show 1+(i/z-1) = i/z by ring]
  field_simp

/-- The check used by the receiver is sufficient as well as necessary.
    This is exact consistency within the seven-setting instrument model. -/
theorem seven_test (hi : 0 < i) (hz : 0 < z) (hp : ∀ j, 0 < s j) :
    (∃! K, fits i z s K) ↔ square (rays i z s) = squared i z := by
  constructor
  · rintro ⟨K,h,_⟩
    rw [(detected hi h).1, (detected hi h).2]
  intro h
  refine ⟨decode (rays i z s), ?_, fun _ hk => decode_unique hi hk⟩
  simp only [fits,onto]
  have e : Directional.Axes.dist (rays i z s) 0 = squared i z := by rw [Directional.Axes.dist,sub_zero,h]
  refine ⟨from_distance hi hz e,fun j => from_distance hi (hp j) ?_⟩
  have k := Directional.Axes.diff (rays i z s) j
  rw [e] at k
  dsimp only [rays] at k ⊢
  linarith only [k]

/-- Conversion to physical rates uses the central torus area radius. -/
def hopfReport (i z : ℝ) (s : Six ℝ) (G a b : ℝ) :=
  let H := decode (rays i z s)
  Hopf.energy G a b (H 0/Hopf.peak a b) (H 2/Hopf.peak a b)

theorem calibrated_hopf (hi : 0 < i) {G a b U V : ℝ}
    (hg : 0 < G) (ha : 0 < a) (hb : 0 < b)
    (hs : fits i z s (pack (Hopf.peak a b*U) (Hopf.peak a b*U) (Hopf.peak a b*V) 0 0 0))
    {W : Type*} [Nonempty W] (F : W → ℝ → Rule) (d : W → ℝ → ℝ)
    (test : ∀ w x, Tests G (Hopf.R a b x) (F w x)) :
    ENNReal.ofReal (hopfReport i z s G a b) =
      low (Hopf.profile F d a b U V) (Icc 0 π) := by
  have h : 0 < Hopf.peak a b := by unfold Hopf.peak; positivity
  dsimp only [hopfReport]
  rw [← decode_unique hi hs, p0, p2, mul_div_cancel_left₀ _ h.ne',
    mul_div_cancel_left₀ _ h.ne', (Hopf.whole hg F d test U V).2]

theorem static_example :
    hopfReport (1/2) (1/2) (fun _ => 3/7) 1 1 (1/2) = (√π)^3/32 := by
  have h : rays (1/2) (1/2) (fun _ => 3/7) = 0 := by
    funext j
    norm_num [rays,squared]
  have e : decode (0 : Six ℝ) = 0 := by
    funext j
    fin_cases j <;> simp [decode,diag,cross,mean]
  have k : Hopf.peak 1 (1/2) = √π / 2 := by
    rw [Hopf.peak,show π*1*(1/2)/2 = π/2^2 by ring,
      Real.sqrt_div pi_pos.le,Real.sqrt_sq (by norm_num : (0:ℝ) ≤ 2)]
  simp only [hopfReport,h,e,Pi.zero_apply,zero_div,Hopf.energy,k,Hopf.psi,Hopf.twist]
  norm_num
  ring

end Tensor

open Kasner

/-! The sign convention for the cubic is f = -q and D = -det P. -/

def cubic (x : ℝ) := x^2*(1+x)

theorem increasing {a b : ℝ} (ha : 0 ≤ a) (hab : a < b) : cubic a < cubic b := by
  have u : a^2 < b^2 := pow_lt_pow_left₀ hab ha (by decide)
  calc
    cubic a < b^2*(1+a) := mul_lt_mul_of_pos_right u (by linarith)
    _ ≤ cubic b := mul_le_mul_of_nonneg_left (by linarith) (sq_nonneg _)

theorem cubic_image {x : ℝ} (hx : x ∈ Ioo (0:ℝ) (1/3)) :
    cubic x ∈ Ioo (0:ℝ) (4/27) := by
  have a := increasing le_rfl hx.1
  have b := increasing hx.1.le hx.2
  rw [show cubic 0 = 0 by norm_num [cubic]] at a
  rw [show cubic (1/3) = 4/27 by norm_num [cubic]] at b
  exact ⟨a,b⟩

theorem cubic_root {d : ℝ} (hd : d ∈ Ioo (0:ℝ) (4/27)) :
    ∃ x ∈ Ioo (0:ℝ) (1/3), cubic x = d := by
  have h : (0:ℝ) ≤ 1/3 := by norm_num
  have c : ContinuousOn cubic (Icc 0 (1/3)) := by unfold cubic; fun_prop
  have m := c.surjOn_Icc (left_mem_Icc.mpr h) (right_mem_Icc.mpr h)
  rw [show cubic 0 = 0 by norm_num [cubic],show cubic (1/3) = 4/27 by norm_num [cubic]] at m
  obtain ⟨x,hx,e⟩ := m (show d ∈ Icc (0:ℝ) (4/27) from ⟨hd.1.le,hd.2.le⟩)
  have l : x ≠ 0 := by
    intro hh
    rw [hh,show cubic 0 = 0 by norm_num [cubic]] at e
    exact hd.1.ne e
  have r : x ≠ 1/3 := by
    intro hh
    rw [hh,show cubic (1/3) = 4/27 by norm_num [cubic]] at e
    exact hd.2.ne' e
  exact ⟨x,⟨lt_of_le_of_ne hx.1 (Ne.symm l),lt_of_le_of_ne hx.2 r⟩,e⟩

theorem realize_contraction {x : ℝ} (hx : x ∈ Ioo (0:ℝ) (1/3)) :
    ∃ u : Sector, Noise.f (powers u) = x := by
  have hp := hx.1
  have hq : 0 < 1-3*x := by linarith only [hx.2]
  let a := √((1+x)*(1-3*x))
  have ha : a^2 = (1+x)*(1-3*x) := sq_sqrt (by positivity)
  let u := (1-x+a)/(2*x)
  have hu : 1 < u := by
    exact (lt_div_iff₀ (by positivity : 0 < 2*x)).mpr
      (by linarith only [hq,show 0 ≤ a from sqrt_nonneg _])
  have k : 2*x*u+x-1 = a := by
    unfold u
    field_simp
    ring
  have h : 4*x*(x*den u-u) = 0 := by
    unfold den
    linear_combination congrArg (fun z : ℝ => z^2) k + ha
  have hh : x*den u = u :=
    sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_left (by positivity))
  refine ⟨⟨u,hu⟩,?_⟩
  change -(-u / den u) = x
  rw [neg_div,neg_neg,div_eq_iff (den_pos u).ne']
  exact hh.symm

theorem determinant_range (d : ℝ) :
    (∃! u : Sector, Noise.D (powers u) = d) ↔ d ∈ Ioo (0:ℝ) (4/27) := by
  constructor
  · rintro ⟨u,rfl,_⟩
    rw [Noise.base]
    exact cubic_image ⟨Noise.positive _,by linarith only [Noise.below (powers u)]⟩
  intro hd
  obtain ⟨x,hx,h⟩ := cubic_root hd
  obtain ⟨u,e⟩ := realize_contraction hx
  have h1 : Noise.D (powers u) = d := by rw [Noise.base,e]; exact h
  refine ⟨u,h1,?_⟩
  intro v hv
  exact separate (Powers.det_injective (neg_injective (hv.trans h1.symm)))

def bracket (d : ℝ) : ℕ → ℝ × ℝ
  | 0 => (0,1/3)
  | n+1 =>
    let a := bracket d n
    let m := (a.1+a.2)/2
    if cubic m < d then (m,a.2) else (a.1,m)

/-- The exact bisection branch in readout.py encloses every compatible root.
    The estimate concerns interval length, independently of stopping time. -/
theorem bisection {x : ℝ} (hx : x ∈ Ioo (0:ℝ) (1/3)) (n : ℕ) :
    let a := bracket (cubic x) n
    0 ≤ a.1 ∧ a.1 ≤ x ∧ x ≤ a.2 ∧ a.2-a.1 = (1/3:ℝ)*(1/2:ℝ)^n := by
  induction n with
  | zero => exact ⟨le_rfl,hx.1.le,hx.2.le,by norm_num [bracket]⟩
  | succ n ih =>
    let a := bracket (cubic x) n
    let m := (a.1+a.2)/2
    obtain ⟨h0,h1,h2,h3⟩ := ih
    have hm : 0 ≤ m := by
      unfold m a
      linarith only [h0,h1,h2]
    rw [bracket,pow_succ]
    by_cases h : cubic m < cubic x
    · have hmx : m ≤ x := le_of_not_gt (fun g => h.asymm (increasing hx.1.le g))
      dsimp only [m,a] at h
      simp only [if_pos h]
      exact ⟨hm,hmx,h2,by linarith only [h3]⟩
    · have hxm : x ≤ m := le_of_not_gt (fun g => h (increasing hm g))
      dsimp only [m,a] at h
      simp only [if_neg h]
      exact ⟨h0,h1,hxm,by linarith only [h3]⟩

/-! The admissible open interval at a positive setting. -/

def base (l x : ℝ) := 1 + Powers.baseTerm l x
def bottom (l x : ℝ) := base l x - Powers.response l x * (4/27)

theorem bounds {l x : ℝ} (hl : 0 < l) (hx : 0 < x) :
    0 < Powers.response l x ∧ 0 < bottom l x ∧ 0 < base l x := by
  have e : bottom l x = 1+x^2/5+38*l*x^3/135+49*l^2*x^4/405 := by
    unfold bottom base Powers.baseTerm Powers.response
    ring
  rw [e]
  unfold Powers.response base Powers.baseTerm
  exact ⟨by positivity,by positivity,by positivity⟩

variable {i b c : ℝ}

theorem in_range (hi : 0 < i) (hc : 0 < c) (hb : 0 < b-c*(4/27))
    {d : ℝ} (hd : d ∈ Ioo (0:ℝ) (4/27)) :
    i/(b-c*d) ∈ Ioo (i/b) (i/(b-c*(4/27))) := by
  have h₁ := mul_pos hc hd.1
  have h₂ := mul_lt_mul_of_pos_left hd.2 hc
  have h₃ : 0 < b-c*d := by linarith only [h₂,hb]
  exact ⟨div_lt_div_of_pos_left hi h₃ (by linarith only [h₁]),
         div_lt_div_of_pos_left hi hb (by linarith only [h₂])⟩

theorem invert_range (hi : 0 < i) (hc : 0 < c) (hb : 0 < b-c*(4/27))
    {z : ℝ} (hz : z ∈ Ioo (i/b) (i/(b-c*(4/27)))) :
    (b-i/z)/c ∈ Ioo (0:ℝ) (4/27) ∧ i/(b-c*((b-i/z)/c)) = z := by
  have h : 0 < b := by linarith only [hb,hc]
  have hp := (div_pos hi h).trans hz.1
  have l := (div_lt_iff₀ h).mp hz.1
  have r := (lt_div_iff₀ hb).mp hz.2
  have h₁ : i/z < b := (div_lt_iff₀ hp).mpr (by linarith only [l])
  have h₂ : b-c*(4/27) < i/z := (lt_div_iff₀ hp).mpr (by linarith only [r])
  refine ⟨⟨div_pos (sub_pos.mpr h₁) hc,(div_lt_iff₀ hc).mpr (by linarith only [h₂])⟩,?_⟩
  rw [mul_div_cancel₀ _ hc.ne', sub_sub_cancel]
  field_simp

variable (μ ν : Measure Sector) [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (s : Time) (different : μ ≠ ν)
include different

theorem admissible (t : Time) {l R : ℝ} (hl : 0 < l) (hr : 0 < R) (z : ℝ) :
    let x := R/(t:ℝ)
    let i := saved μ ν s
    (∃! u : Sector, (signal μ ν l u t R).1 = z) ↔
      z ∈ Ioo (i/base l x) (i/bottom l x) := by
  let x := R/(t:ℝ)
  let i := saved μ ν s
  obtain ⟨hc,hb,_⟩ := bounds hl (div_pos hr t.property)
  have hi : 0 < i := (transfer μ ν s t different).2.1
  have shape (u : Sector) :
      (signal μ ν l u t R).1 = i / (base l x - Powers.response l x * Noise.D (powers u)) := by
    rw [(record μ ν s t different l u R).1]
    dsimp only [base,i,x,Noise.D]
    congr 1
    ring
  dsimp only
  constructor
  · rintro ⟨u,hu,_⟩
    rw [← hu, shape]
    exact in_range hi hc hb ((determinant_range _).mp
      ⟨u,rfl,fun _ h => separate (Powers.det_injective (neg_injective h))⟩)
  intro hz
  obtain ⟨hd,he⟩ := invert_range hi hc hb hz
  obtain ⟨u,hu,_⟩ := (determinant_range _).mpr hd
  have hs : (signal μ ν l u t R).1 = z := by rw [shape,hu]; exact he
  exact ⟨u,hs,fun v hv => distinguishes μ ν t different hl hr (hv.trans hs.symm)⟩

/-- No history label is supplied to this implication. The statement links the
    observed range to the calibrated measurement for every positive target. -/
theorem from_reading (t : Time) {l R G : ℝ} (hl : 0 < l) (hr : 0 < R) (hg : 0 < G)
    {z : ℝ} (hz : z ∈ Ioo (saved μ ν s / base l (R/(t:ℝ)))
      (saved μ ν s / bottom l (R/(t:ℝ)))) :
    ∃! u : Sector, (signal μ ν l u t R).1 = z ∧
      recover t l R (saved μ ν s) z = some u ∧
      ∀ y : Time, ∀ d L, (powers u).check G y L →
        (predict t l R (saved μ ν s) z G y).map ENNReal.ofReal =
          some (Rate.total ((powers u).sweep y d L) (Icc 0 (2*π))) := by
  obtain ⟨u,hu,uniq⟩ := (admissible μ ν s different t hl hr z).mpr hz
  refine ⟨u,⟨hu,?_,?_⟩,fun v hv => uniq v hv.1⟩
  · rw [← hu]
    exact exact_reading μ ν s t different hl hr u
  · intro y d L hL
    rw [← hu]
    exact calibrated_forecast μ ν s t different hl hr u hg y.property d hL

omit different in
theorem forecast_example :
    predict ⟨1,by norm_num⟩ 1 1 (1/2) (1715/5694) 1 3 = some ((powers Kasner.ref).energy 1 3) := by
  have h : invariant 1 (1/(1:ℝ)) (1/2) (1715/5694) = (powers Kasner.ref).det := by
    norm_num [invariant,Rate.squared,Powers.baseTerm,Powers.response,
      Powers.det,powers,Kasner.ref,family,den]
  rw [predict,recover,h,inverse]
  rfl

/-- The selected scalar is the midpoint of the overlap, not its open endpoint. -/
def selectGain (a b z ε : ℝ) := (max (z-ε) a + min (z+ε) b)/2

omit different in
theorem midpoint {a b w z ε : ℝ} (hw : w ∈ Ioo a b) (h : |w-z| ≤ ε) :
    selectGain a b z ε ∈ Ioo a b ∧ |selectGain a b z ε-z| ≤ ε := by
  let L := max (z-ε) a
  let H := min (z+ε) b
  have e := abs_le.mp h
  have l : L ≤ w := max_le (by linarith only [e.1]) hw.1.le
  have r : w ≤ H := le_min (by linarith only [e.2]) hw.2.le
  have ll : a ≤ L := le_max_right _ _
  have rr : H ≤ b := min_le_right _ _
  have lo : z-ε ≤ L := le_max_left _ _
  have up : H ≤ z+ε := min_le_left _ _
  change (L+H)/2 ∈ Ioo a b ∧ |(L+H)/2-z| ≤ ε
  rw [mem_Ioo,abs_le]
  constructor <;> constructor <;> linarith only [hw.1,hw.2,l,r,ll,rr,lo,up]

def selected (i z ε : ℝ) := selectGain (i/base 1 1) (i/bottom 1 1) z ε

/-- The concrete selection used on the unit slice attains (395) for every
    underlying history fitting the same noisy scalar, including zero noise. -/
theorem midpoint_guarantee {z ε G : ℝ} (hg : 0 < G)
    (ok : ∃ w, |Noise.sample μ ν w-z| ≤ ε) :
    ∃! v, Noise.sample μ ν v = selected (saved μ ν s) z ε ∧
      |Noise.sample μ ν v-z| ≤ ε ∧
      ∀ u, |Noise.sample μ ν u-z| ≤ ε →
        |(powers u).energy G 1 - (powers v).energy G 1| ≤
          2 * common G * √(5*ε/saved μ ν s) := by
  have test (a : ℝ) : (∃! v, Noise.sample μ ν v = a) ↔
      a ∈ Ioo (saved μ ν s / base 1 1) (saved μ ν s / bottom 1 1) := by
    simpa only [Noise.sample,div_one] using
      admissible μ ν s different ⟨1,by norm_num⟩ one_pos one_pos a
  obtain ⟨w,hw⟩ := ok
  have h := (test (Noise.sample μ ν w)).mp
    ⟨w,rfl,fun _ h => distinguishes μ ν ⟨1,by norm_num⟩ different one_pos one_pos h⟩
  obtain ⟨h₁,h₂⟩ := midpoint h hw
  obtain ⟨v,hv,uniq⟩ := (test (selected (saved μ ν s) z ε)).mpr h₁
  have hit : |Noise.sample μ ν v-z| ≤ ε := by rw [hv]; exact h₂
  exact ⟨v,⟨hv,hit,fun u hu => Noise.diameter μ ν s different hg u v z hu hit⟩,
    fun w hw => uniq w hw.1⟩

#print axioms detected
#print axioms decode_unique
#print axioms from_distance
#print axioms seven_test
#print axioms calibrated_hopf
#print axioms static_example
#print axioms increasing
#print axioms cubic_image
#print axioms cubic_root
#print axioms realize_contraction
#print axioms determinant_range
#print axioms bisection
#print axioms bounds
#print axioms in_range
#print axioms invert_range
#print axioms admissible
#print axioms from_reading
#print axioms forecast_example
#print axioms midpoint
#print axioms midpoint_guarantee

end SymmetryOrder.Receiver
