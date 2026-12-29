import Capture

/-!
# An operator that drives the exchange and supplies the entire stress

Both test connections have scalar levels. The gravitating operator
has precisely those levels on the two active spectral subspaces.
The apparatus, controller, clock and interference have nonzero
individual variances. A shaped pulse, including its scalar phase,
implements the same contact as its average.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Matched
open Real

structure Binary (A : Type*) [CStarAlgebra A] where
  z : A
  self : star z = z
  unit : z*z = 1

variable (B : Binary A)

def pair (a b : ℝ) : A := ((a+b)/2) • (1:A) + ((a-b)/2) • B.z

theorem real (a b : ℝ) : star (pair B a b) = pair B a b := by
  simp [pair,B.self,star_smul]

theorem prod (a b c d : ℝ) : pair B a b * pair B c d = pair B (a*c) (b*d) := by
  simp only [pair,add_mul,mul_add,smul_mul_assoc,mul_smul_comm,one_mul,mul_one,B.unit]
  module

theorem times (a b : ℝ) : B.z * pair B a b = pair B a (-b) := by
  simp only [pair,mul_add,mul_smul_comm,mul_one,B.unit]
  module

def test (a b : ℝ) : selfAdjoint A := ⟨pair B a b,real B a b⟩

theorem plus (a b c d : ℝ) : test B a b + test B c d = test B (a+c) (b+d) := by
  apply Subtype.ext
  simp only [test,AddSubgroup.coe_add,pair]
  module

theorem scale (a b c : ℝ) : c • test B a b = test B (c*a) (c*b) := by
  apply Subtype.ext
  change c • pair B a b = pair B _ _
  unfold pair
  module

theorem squares (a b : ℝ) : sq (pair B a b) = test B (a^2) (b^2) := by
  apply Subtype.ext
  change star _ * _ = pair B _ _
  rw [real,prod,pow_two,pow_two]

theorem cross (a b c d : ℝ) :
    mix (pair B a b) (pair B c d) = test B (2*a*c) (2*b*d) := by
  apply Subtype.ext
  change star _ * _ + star _ * _ = pair B _ _
  rw [real,real,prod,prod]
  unfold pair
  module

theorem mean (ω : State A) (a b : ℝ) :
    ave ω (test B a b) = (a+b)/2+(a-b)/2*ω.ev B.z := by
  change ω.ev (pair B a b) = _
  rw [pair,map_add,scale_sa ω (star_one A),scale_sa ω B.self,ω.unit,mul_one]

end Matched

namespace Matched
open Real
variable (B : Binary A)

def Ready (m p f : ℝ) := 0 ≤ f ∧ 5/2*f ≤ m+p*f

def circuit (m p f : ℝ) : Source A where
  d := pair B (√(m+p*f-2*f)) (√(m+p*f-5/2*f))
  c := pair B (-√f) (-√(2*f))
  k := pair B (√f/2) (√(2*f)/4)
  B := B.z
  self := B.self
  invol := B.unit

variable {m p f : ℝ} (c : Ready m p f)
include c

theorem arms : (circuit B m p f).arms 1 =
    ⟨test B (m+p*f-2*f) (m+p*f-5/2*f),test B f (2*f),
      test B f (f/2),test B (-f) f⟩ := by
  obtain ⟨a,b⟩ := c
  have k : 0 ≤ 2*f := by positivity
  simp only [circuit,Source.arms,squares,scale,times,cross,neg_sq,div_pow,
    Real.sq_sqrt a,Real.sq_sqrt k,Real.sq_sqrt (sub_nonneg.mpr b),
    Real.sq_sqrt (show 0 ≤ m+p*f-2*f by linarith)]
  congr 2
  · ring
  · ring
  · linear_combination - Real.sq_sqrt a
  · linear_combination 1/2 * Real.sq_sqrt k

theorem wired : mix (circuit B m p f).c (circuit B m p f).k = test B (-f) (-f) := by
  have a := c.1
  simp only [circuit,cross]
  congr 1
  · linear_combination - Real.sq_sqrt a
  · linear_combination -1/2 * Real.sq_sqrt (show 0 ≤ 2*f by positivity)

theorem joint : ((circuit B m p f).arms 1).all =
    test B (m+p*f-f) (m+p*f+f) := by
  rw [arms B c]
  simp only [Arms.all,Arms.load,one_smul,plus]
  congr 1 <;> ring

theorem actual (ω : State A) :
    (circuit B m p f).actual ω 1 = m+f*(p-ω.ev B.z) := by
  rw [Source.actual,joint B c,mean]
  ring

theorem split (ω : State A) : (circuit B m p f).split ω 1 = f := by
  rw [Source.measured,wired B c,mean]
  ring

end Matched

namespace Matched
open Real
variable (B : Binary A)
variable {m p f : ℝ} (c : Ready m p f)

include c

theorem levels (s : ℝ) (e : s^2 = 1) :
    (circuit B m p f).wired 1 s =
      test B (m+p*f-s*f) (m+p*f-s*f) := by
  have a := arms B c
  have d := congrArg Arms.device a
  have r := congrArg Arms.control a
  have k := congrArg Arms.clock a
  dsimp only [Source.arms] at d r k
  have h : (circuit B m p f).wired 1 s =
      sq (circuit B m p f).d + sq (circuit B m p f).c +
      (1+1:ℝ)^2 • sq (circuit B m p f).k +
      s • mix (circuit B m p f).c (circuit B m p f).k := by
    rw [Source.wired,sq_add,sq_scaled,e,mix_scaled]
    module
  rw [h,d,r,k,wired B c,scale,plus,plus,plus]
  congr 1 <;> ring

theorem trials (ω : State A) :
    ave ω ((circuit B m p f).wired 1 1) = m+p*f-f ∧
    ave ω ((circuit B m p f).wired 1 (-1)) = m+p*f+f := by
  rw [levels B c _ (by norm_num),levels B c _ (by norm_num),mean,mean]
  constructor <;> ring

/-- As an operator, with the common phase included. -/
theorem match_driver (ω : State A) :
    ((circuit B m p f).arms 1).all =
      test B (ave ω ((circuit B m p f).wired 1 1))
        (ave ω ((circuit B m p f).wired 1 (-1))) := by
  rw [(trials B c ω).1,(trials B c ω).2,joint B c]

end Matched

namespace Matched
open Real
variable (B : Binary A)
variable {m p f : ℝ} (c : Ready m p f)

def noise (ω : State A) (X : selfAdjoint A) :=
  ave ω (sq (X:A)) - (ave ω X)^2

theorem variance (ω : State A) (a b : ℝ) :
    noise ω (test B a b) = ((a-b)/2)^2 * (1-(ω.ev B.z)^2) := by
  change ave ω (sq (pair B a b)) - (ave ω (test B a b))^2 = _
  rw [squares,mean,mean]
  ring

include c
theorem fluctuations (ω : State A) :
    let H := (circuit B m p f).arms 1
    let w := f^2*(1-(ω.ev B.z)^2)
    noise ω H.device = w/16 ∧ noise ω H.control = w/4 ∧
    noise ω H.clock = w/16 ∧ noise ω H.interaction = w ∧ noise ω H.all = w := by
  intro H w
  unfold H w
  rw [joint B c,arms B c]
  dsimp only
  simp only [variance]
  refine ⟨?_,?_,?_,?_,?_⟩ <;> ring

theorem live (ω : State A) (hf : 0 < f) (e : |ω.ev B.z| < 1) :
    let H := (circuit B m p f).arms 1
    0 < noise ω H.device ∧ 0 < noise ω H.control ∧
    0 < noise ω H.clock ∧ 0 < noise ω H.interaction ∧ 0 < noise ω H.all := by
  intro H
  have v : 0 < 1 - (ω.ev B.z)^2 := by
    nlinarith [sq_abs (ω.ev B.z),abs_nonneg (ω.ev B.z)]
  obtain ⟨h,j,k,l,r⟩ := fluctuations B c ω
  unfold H
  rw [h,j,k,l,r]
  exact ⟨by positivity,by positivity,by positivity,by positivity,by positivity⟩

end Matched

namespace Matched
open Real
variable (B : Binary A)

def ramp (a t : ℝ) := max (t-a) 0
def area (t : ℝ) := π/2 * (3*ramp 1 t^2-2*ramp 1 t^3+3*ramp 2 t^2+2*ramp 2 t^3)
def rate (t : ℝ) := 3*π*(ramp 1 t-ramp 1 t^2+ramp 2 t+ramp 2 t^2)

theorem raised (a t : ℝ) (n : ℕ) :
    HasDerivAt (fun s => ramp a s^(n+2)) (((n:ℝ)+2)*ramp a t^(n+1)) t := by
  simpa [ramp] using (Fork.smooth_join n (t-a)).comp t ((hasDerivAt_id' t).sub_const a)

theorem derivative (t : ℝ) : HasDerivAt area (rate t) t := by
  convert (((((raised 1 t 0).const_mul 3).sub ((raised 1 t 1).const_mul 2)).add
    ((raised 2 t 0).const_mul 3)).add ((raised 2 t 1).const_mul 2)).const_mul (π/2) using 1
  simp [rate]
  ring

theorem delay {t : ℝ} (h : t ≤ 1) : area t = 0 ∧ rate t = 0 := by
  simp [area,rate,ramp,max_eq_right (sub_nonpos.mpr h),max_eq_right (show t-2 ≤ 0 by linarith)]

theorem end_phase {t : ℝ} (h : 2 ≤ t) : area t = π/2 ∧ rate t = 0 := by
  simp only [area,rate,ramp,max_eq_left (sub_nonneg.mpr h),max_eq_left (show 0 ≤ t-1 by linarith)]
  constructor <;> ring

theorem shape (t : ℝ) : 0 ≤ rate t ∧ rate t ≤ 3*π/4 := by
  rcases le_or_gt t 1 with p|p
  · rw [(delay p).2];exact ⟨le_rfl,by positivity⟩
  rcases le_or_gt 2 t with q|q
  · rw [(end_phase q).2];exact ⟨le_rfl,by positivity⟩
  simp only [rate,ramp,max_eq_left (sub_nonneg.mpr p.le),max_eq_right (sub_nonpos.mpr q.le)]
  rw [show 3*π/4 = 3*π*(1/4) by ring]
  exact ⟨mul_nonneg (by positivity) (by nlinarith),
    mul_le_mul_of_nonneg_left (by nlinarith [sq_nonneg (t-3/2)]) (by positivity)⟩

theorem midpoint : rate (3/2) = 3*π/4 := by
  norm_num [rate,ramp,max_def]
  ring

theorem allowed {m p : ℝ} (u : 2*π ≤ m) (h : 0 ≤ p) (t : ℝ) : Ready m p (rate t) := by
  obtain ⟨a,d⟩ := shape t
  exact ⟨a,by linarith [mul_nonneg h a,Real.pi_pos]⟩

end Matched

namespace Matched
open Real
variable (B : Binary A)

theorem high (a b : ℝ) : pair B a b * (1+B.z) = (a:ℂ) • (1+B.z) := by
  rw [Complex.coe_smul]
  simp only [pair,add_mul,mul_add,smul_mul_assoc,one_mul,mul_one,B.unit]
  module

theorem low (a b : ℝ) : pair B a b * (1-B.z) = (b:ℂ) • (1-B.z) := by
  rw [Complex.coe_smul]
  simp only [pair,add_mul,mul_sub,smul_mul_assoc,one_mul,mul_one,B.unit]
  module

def clock (m z t : ℝ) := ph (-(m*t+z*area t))

theorem ticking (m z t : ℝ) : HasDerivAt (clock m z)
    ((-Complex.I)*(m+z*rate t:ℝ)*clock m z t) t := by
  have h := ((hasDerivAt_id' t).const_mul m).add ((derivative t).const_mul z)
  convert ((h.neg.ofReal_comp).mul_const Complex.I).cexp using 1
  simp [clock,ph]
  ring

def wave (m p t : ℝ) :=
  (clock m (p-1) t/2) • (1+B.z) + (clock m (p+1) t/2) • (1-B.z)

theorem differential (m p t : ℝ) :
    HasDerivAt (wave B m p)
      ((-Complex.I) • (pair B (m+(p-1)*rate t) (m+(p+1)*rate t)*wave B m p t)) t := by
  convert (((ticking m (p-1) t).div_const 2).smul_const (1+B.z)).add
    (((ticking m (p+1) t).div_const 2).smul_const (1-B.z)) using 1
  rw [wave,mul_add,mul_smul_comm,mul_smul_comm,high,low]
  module

theorem matched {m p : ℝ} (u : 2*π ≤ m) (h : 0 ≤ p) (t : ℝ) :
    HasDerivAt (wave B m p) ((-Complex.I) •
      ((((circuit B m p (rate t)).arms 1).all:A)*wave B m p t)) t := by
  rw [joint B (allowed u h t)]
  change HasDerivAt _ ((-Complex.I) • (pair B _ _ * _)) _
  rw [show m+p*rate t-rate t=m+(p-1)*rate t by ring,show m+p*rate t+rate t=m+(p+1)*rate t by ring]
  exact differential B m p t

end Matched

namespace Matched
open Real
variable (B : Binary A)

theorem common (m p t : ℝ) :
    wave B m p t = clock m p t • ClosedChannel.Pulse.gate B.z (area t) := by
  rw [wave,← branches,smul_add (clock m p t),smul_smul,smul_smul,← mul_div_assoc,← mul_div_assoc]
  simp only [clock,← ph_mul]
  rw [show -(m*t+(p-1)*area t)= -(m*t+p*area t)+area t by ring,
      show -(m*t+(p+1)*area t)= -(m*t+p*area t)+ -area t by ring]

theorem read (m p t : ℝ) (x : A) :
    star (wave B m p t) * x * wave B m p t =
    star (ClosedChannel.Pulse.gate B.z (area t))*x*ClosedChannel.Pulse.gate B.z (area t) := by
  rw [common,star_smul,smul_mul_assoc,smul_mul_assoc,mul_smul_comm,smul_smul,clock,ph_unit,one_smul]

theorem unitary (m p t : ℝ) : star (wave B m p t)*wave B m p t = 1 ∧
    wave B m p t * star (wave B m p t) = 1 := by
  have k : star (clock m p t) * clock m p t = 1 := ph_unit _
  rw [common,star_smul,smul_mul_assoc,mul_smul_comm,smul_smul,k,one_smul,
    smul_mul_assoc,mul_smul_comm,smul_smul,mul_comm _ (star _),k,one_smul,
    ClosedChannel.Pulse.reverse B.self,ClosedChannel.Pulse.add B.unit,ClosedChannel.Pulse.add B.unit]
  simp [ClosedChannel.Pulse.gate]

theorem early (m p : ℝ) {t : ℝ} (h : t ≤ 1) (x : A) :
    star (wave B m p t) * x * wave B m p t = x := by
  rw [read,(delay h).1]
  simp [ClosedChannel.Pulse.gate]

theorem stable (m p t : ℝ) :
    star (wave B m p t)*B.z*wave B m p t = B.z := by
  have e : Commute B.z (wave B m p t) := by
    rw [common]
    exact (((Commute.one_right _).smul_right _).add_right
      ((Commute.refl _).smul_right _)).smul_right _
  rw [mul_assoc,e.eq,← mul_assoc,(unitary B m p t).1,one_mul]

end Matched

namespace Matched
open Real
variable (B : Binary A)

theorem transfer (m p t a b : ℝ) :
    star (wave B m p t)*pair B a b*wave B m p t = pair B a b := by
  rw [pair,mul_add,add_mul,mul_smul_comm,mul_smul_comm,smul_mul_assoc,smul_mul_assoc,
    mul_one,(unitary B m p t).1,stable]

theorem reaction {m p : ℝ} (u : 2*π ≤ m) (h : 0 ≤ p)
    (ω : State A) (e : ω.ev B.z = p) (t : ℝ) :
    let U := wave B m p t
    let W := ((circuit B m p (rate t)).arms 1).all
    ω.ev (star U * (W:A) * U) = m := by
  intro U W
  unfold W U
  rw [joint B (allowed u h _)]
  change ω.ev (star _ * pair B _ _ * _) = _
  rw [transfer]
  change ave ω (test B _ _) = _
  rw [mean,e]
  ring

theorem finish {m p : ℝ} {L : Contact A 1} (u : 2*π ≤ m) (h : 0 ≤ p)
    (q : L.source = circuit B m p (π/4)) (r : L.port = 0)
    (v : L.h = 2) :
    L.pulse = wave B m p 2 := by
  have k := trials B (show Ready m p (π/4) from
    ⟨by positivity,by linarith [mul_nonneg h (show 0 ≤ π/4 by positivity),Real.pi_pos]⟩) L.state
  rw [Contact.pulse,Contact.plusLevel,Contact.minusLevel,r,q,k.1,k.2,v,wave,
    clock,clock,(end_phase le_rfl).1]
  change _ • (1+B.z) + _ • (1-B.z) = _
  congr 4 <;> ring

end Matched

namespace Source
open Real
variable (S : Source A)

def scale (r : ℝ) : Source A :=
  ⟨r • S.d,r • S.c,r • S.k,S.B,S.self,S.invol⟩

theorem rescaled (r : ℝ) (ω : State A) (u : ℝ) :
    (S.scale r).actual ω u = r^2 * S.actual ω u := by
  rw [Source.contact,Source.contact]
  simp only [scale,mul_smul_comm,← smul_add,sq_scaled,ave_add,ave_mul]
  ring

/-- Fractional changes of radial and two transverse lengths. -/
def virtual (ω : State A) (u a b c : ℝ) :=
  (S.scale (√(a/(b*c)))).actual ω u

theorem principal (ω : State A) (u : ℝ) :
    HasDerivAt (fun x => S.virtual ω u x 1 1) (S.actual ω u) 1 ∧
    HasDerivAt (fun x => S.virtual ω u 1 x 1) (-(S.actual ω u)) 1 ∧
    HasDerivAt (fun x => S.virtual ω u 1 1 x) (-(S.actual ω u)) 1 := by
  have a : HasDerivAt (fun x : ℝ => 1/x*S.actual ω u) (-(S.actual ω u)) 1 := by
    simpa using (((hasDerivAt_id' (1:ℝ)).inv (by norm_num)).mul_const (S.actual ω u))
  refine ⟨?_,?_,?_⟩
  · apply (show HasDerivAt (fun x : ℝ => x*S.actual ω u) (S.actual ω u) 1 by
      simpa using (hasDerivAt_id' (1:ℝ)).mul_const (S.actual ω u)).congr_of_eventuallyEq
    filter_upwards [lt_mem_nhds zero_lt_one] with y h
    simp [virtual,rescaled,Real.sq_sqrt h.le]
  · apply a.congr_of_eventuallyEq
    filter_upwards [lt_mem_nhds zero_lt_one] with y h
    simp only [virtual,rescaled,mul_one,Real.sq_sqrt (one_div_nonneg.mpr h.le)]
  · apply a.congr_of_eventuallyEq
    filter_upwards [lt_mem_nhds zero_lt_one] with y h
    simp only [virtual,rescaled,one_mul,Real.sq_sqrt (one_div_nonneg.mpr h.le)]

end Source

end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Matched.real
#print axioms SymmetryOrder.Controller.Matched.prod
#print axioms SymmetryOrder.Controller.Matched.times
#print axioms SymmetryOrder.Controller.Matched.plus
#print axioms SymmetryOrder.Controller.Matched.scale
#print axioms SymmetryOrder.Controller.Matched.squares
#print axioms SymmetryOrder.Controller.Matched.cross
#print axioms SymmetryOrder.Controller.Matched.mean
#print axioms SymmetryOrder.Controller.Matched.arms
#print axioms SymmetryOrder.Controller.Matched.wired
#print axioms SymmetryOrder.Controller.Matched.joint
#print axioms SymmetryOrder.Controller.Matched.actual
#print axioms SymmetryOrder.Controller.Matched.split
#print axioms SymmetryOrder.Controller.Matched.levels
#print axioms SymmetryOrder.Controller.Matched.trials
#print axioms SymmetryOrder.Controller.Matched.match_driver
#print axioms SymmetryOrder.Controller.Matched.variance
#print axioms SymmetryOrder.Controller.Matched.fluctuations
#print axioms SymmetryOrder.Controller.Matched.live
#print axioms SymmetryOrder.Controller.Matched.raised
#print axioms SymmetryOrder.Controller.Matched.derivative
#print axioms SymmetryOrder.Controller.Matched.delay
#print axioms SymmetryOrder.Controller.Matched.end_phase
#print axioms SymmetryOrder.Controller.Matched.shape
#print axioms SymmetryOrder.Controller.Matched.midpoint
#print axioms SymmetryOrder.Controller.Matched.allowed
#print axioms SymmetryOrder.Controller.Matched.high
#print axioms SymmetryOrder.Controller.Matched.low
#print axioms SymmetryOrder.Controller.Matched.ticking
#print axioms SymmetryOrder.Controller.Matched.differential
#print axioms SymmetryOrder.Controller.Matched.matched
#print axioms SymmetryOrder.Controller.Matched.common
#print axioms SymmetryOrder.Controller.Matched.read
#print axioms SymmetryOrder.Controller.Matched.unitary
#print axioms SymmetryOrder.Controller.Matched.early
#print axioms SymmetryOrder.Controller.Matched.stable
#print axioms SymmetryOrder.Controller.Matched.transfer
#print axioms SymmetryOrder.Controller.Matched.reaction
#print axioms SymmetryOrder.Controller.Matched.finish
#print axioms SymmetryOrder.Controller.Source.rescaled
#print axioms SymmetryOrder.Controller.Source.principal
