import SymmetryOrder.Gravity.Rods
import SymmetryOrder.Gravity.SphericalWork

noncomputable section

open Filter
open scoped Topology

namespace SymmetryOrder.Radial.Rods

/-!
# Arbitrary radial and angular stretches in a comoving spherical chart

Metric -N²dt² + (β X)²dx² + (λ R)²dΩ². The functions R and X are a
positive reference ruler, not a prescribed energy. λ and β may depend
on both t and x. All mass identities here are kinematic; no stress law
or asymptotic expansion is used. The two observable scale factors can
be formed by dividing positive metric lengths by their reference values.
-/

structure Motion where
  N : ℝ → ℝ → ℝ
  R : ℝ → ℝ
  X : ℝ → ℝ
  angular : ℝ → ℝ → ℝ
  radial : ℝ → ℝ → ℝ

namespace Motion

variable (g : Motion)

def radius (t x : ℝ) := g.angular t x * g.R x
def width (t x : ℝ) := g.radial t x * g.X x
def U (t x : ℝ) := deriv (fun u => g.radius u x) t / g.N t x
def Q (t x : ℝ) := deriv (g.radius t) x / g.width t x
def mass (G t x : ℝ) := g.radius t x/(2*G) * (1 + g.U t x ^ 2 - g.Q t x ^ 2)

def factor (t u x : ℝ) := g.angular t x / g.angular u x
def correction (G t u x : ℝ) :=
  g.radius t x/(2*G)*(g.U t x^2-g.U u x^2+g.Q u x^2-g.Q t x^2)

structure SmoothAt (t x : ℝ) : Prop where
  clock : 0 < g.N t x
  area : 0 < g.radius t x
  proper : 0 < g.width t x
  ref : DifferentiableAt ℝ g.R x
  time : DifferentiableAt ℝ (fun s => g.angular s x) t
  space : DifferentiableAt ℝ (g.angular t) x

/-- The inverse of the normal two-metric is diag(-1/N²,1/width²). -/
theorem geometric (g : Motion) (t x : ℝ) (G : ℝ) :
    g.mass G t x = g.radius t x/(2*G) *
      (1 - (- (deriv (fun u => g.radius u x) t)^2 / g.N t x^2 +
        (deriv (g.radius t) x)^2 / g.width t x^2)) := by
  rw [mass,U,Q,div_pow,div_pow]
  ring

def read (G L : ℝ) (P : ℝ → Record) (t x : ℝ) :=
  let r := (P x).radius L
  let z := (P x).radial L
  let v := deriv (fun u => g.angular u x) t / g.N t x
  let w := (deriv (g.angular t) x * r + g.angular t x *
    deriv (fun y => (P y).radius L) x)/(g.radial t x*z)
  g.angular t x * r/(2*G)*(1+(r*v)^2-w^2)

variable {g} {G t u x L M E b : ℝ} {P : ℝ → Record}

theorem reconstruction (h : g.SmoothAt t x) (hl : 0 < L)
    (hc : carried L g.R g.X P x) :
    g.read G L P t x = g.mass G t x := by
  obtain ⟨hr,hx,hd⟩ := reconstruct hl hc
  have hv : g.U t x = g.R x * (deriv (fun u => g.angular u x) t / g.N t x) := by
    simp only [U,radius]
    erw [(h.time.hasDerivAt.mul_const (g.R x)).deriv]
    ring
  have hw : g.Q t x = (deriv (g.angular t) x * g.R x + g.angular t x * deriv g.R x) /
      (g.radial t x * g.X x) := by
    rw [Q]
    change deriv (g.angular t * g.R) x / _ = _
    rw [deriv_mul h.space h.ref]
    rfl
  simp only [read,hr,hx,hd,mass,hv,hw,radius]

/-- A two-time identity; the earlier sphere may already be moving. -/
theorem compare (g : Motion) (G t u x : ℝ) (hu : g.angular u x ≠ 0) :
    g.mass G t x - g.factor t u x * g.mass G u x = g.correction G t u x := by
  unfold mass factor correction radius
  rw [show g.angular t x / g.angular u x *
       (g.angular u x * g.R x / (2*G) * (1+g.U u x^2-g.Q u x^2)) =
       g.angular t x * g.R x / (2*G) * (1+g.U u x^2-g.Q u x^2) by
       rw [← mul_assoc,← mul_div_assoc,← mul_assoc,div_mul_cancel₀ _ hu]]
  ring

theorem moving_readout (h : g.SmoothAt t x) (h' : g.SmoothAt u x)
    (hu : g.angular u x ≠ 0) (hl : 0 < L) (hc : carried L g.R g.X P x)
    {P' : ℝ → Record} (hc' : carried L g.R g.X P' x) :
    g.read G L P t x - g.factor t u x * g.read G L P' u x = g.correction G t u x := by
  rw [reconstruction h hl hc,reconstruction h' hl hc',compare g G t u x hu]

/-- A necessary and sufficient tail test. No second finite limit is postulated. -/
theorem end_iff (hu : ∀ᶠ x in atTop, g.angular u x ≠ 0)
    (hm : Tendsto (g.mass G u) atTop (𝓝 M)) (hf : Tendsto (g.factor t u) atTop (𝓝 b)) :
    Tendsto (g.mass G t) atTop (𝓝 E) ↔
      Tendsto (g.correction G t u) atTop (𝓝 (E-b*M)) := by
  constructor
  · intro h
    exact (h.sub (hf.mul hm)).congr' (hu.mono fun x hx => compare _ _ _ _ _ hx)
  · intro h
    have hh := h.add (hf.mul hm)
    rw [sub_add_cancel] at hh
    apply hh.congr'
    filter_upwards [hu] with x hx
    simp only [← compare g G t u x hx,sub_add_cancel]

theorem measured_end (hl : 0 < L) (hc : ∀ᶠ x in atTop, carried L g.R g.X P x)
    (ht : ∀ᶠ x in atTop, g.SmoothAt t x) (hu : ∀ᶠ x in atTop, g.angular u x ≠ 0)
    (hm : Tendsto (g.mass G u) atTop (𝓝 M)) (hf : Tendsto (g.factor t u) atTop (𝓝 b)) :
    Tendsto (g.read G L P t) atTop (𝓝 E) ↔
      Tendsto (g.correction G t u) atTop (𝓝 (E-b*M)) := by
  have he : g.read G L P t =ᶠ[atTop] g.mass G t := by
    filter_upwards [ht,hc] with x h k
    exact reconstruction h hl k
  rw [tendsto_congr' he]
  exact end_iff hu hm hf

def fixed (g : Motion) := (∀ t x, g.angular t x = 1) ∧ (∀ t x, g.radial t x = 1)

theorem static (h : g.fixed) (G t x : ℝ) :
    g.mass G t x = g.R x/(2*G)*(1-(deriv g.R x/g.X x)^2) := by
  have e (u : ℝ) : g.radius u = g.R := by funext y; rw [radius,h.1,one_mul]
  simp [mass,U,Q,e,width,h.2]

theorem fixed_reading (h : g.fixed) (hl : 0 < L)
    (hc : carried L g.R g.X P x) (ht : g.SmoothAt t x) :
    g.read G L P t x = g.R x/(2*G)*(1-(deriv g.R x/g.X x)^2) := by
  rw [reconstruction ht hl hc,static h]

/-- Applies to a prescribed aggregation even without an exterior end.
It does not claim that the aggregation is uniquely prescribed. -/
theorem fixed_whole (h : g.fixed) (G t u : ℝ) {Z : Type*} (F : (ℝ → ℝ) → Z) :
    F (g.mass G t) = F (g.mass G u) := by
  congr 1
  funext x
  rw [static h,static h]

end Motion

end SymmetryOrder.Radial.Rods
