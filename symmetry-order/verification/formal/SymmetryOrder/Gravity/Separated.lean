import SymmetryOrder.Gravity.Evolving

noncomputable section

namespace SymmetryOrder.Radial.Frame

open Real Axis

/-!
# Deriving the moving frame from a metric

The diagonal metric is -N(t)² dt² + X(t)² dx² + Y(t)² f(x)² dΩ².
The angular coordinates are regular where sin θ ≠ 0. This family
includes both compact cosmological examples in Appendix D. All
derivatives used below are derivatives of the displayed functions.
-/

structure Separated where
  N : ℝ → ℝ
  X : ℝ → ℝ
  Y : ℝ → ℝ
  f : ℝ → ℝ

namespace Separated

variable (g : Separated)

def R (t x : ℝ) := g.Y t * g.f x
def expansion (F : ℝ → ℝ) (t : ℝ) := deriv F t / (g.N t*F t)
def accel (F : ℝ → ℝ) (t : ℝ) :=
  (deriv (deriv F) t * g.N t - deriv F t * deriv g.N t) / (g.N t^3*F t)
def jet (t x θ : ℝ) : Evolving where
  a := g.expansion g.X t
  b := g.expansion g.Y t
  h := deriv g.f x/(g.X t*g.f x)
  c := cos θ/sin θ/g.R t x
  u := g.accel g.X t
  v := g.accel g.Y t
  rxx := deriv (deriv g.f) x/(g.X t^2*g.f x)
  invArea := 1/g.R t x^2

structure Regular (t x θ : ℝ) : Prop where
  clock : 0 < g.N t
  long : 0 < g.X t
  angular : 0 < g.Y t
  profile : 0 < g.f x
  polar : sin θ ≠ 0
  dN : DifferentiableAt ℝ g.N t
  dX : DifferentiableAt ℝ g.X t
  dY : DifferentiableAt ℝ g.Y t
  df : DifferentiableAt ℝ g.f x
  dX₂ : DifferentiableAt ℝ (deriv g.X) t
  dY₂ : DifferentiableAt ℝ (deriv g.Y) t
  df₂ : DifferentiableAt ℝ (deriv g.f) x

def component (t x θ : ℝ) : Axis → ℝ
  | time => -(g.N t)^2
  | ray => (g.X t)^2
  | pol => g.R t x^2
  | azi => (g.R t x*sin θ)^2

def scale (t x θ : ℝ) : Axis → ℝ
  | time => (g.N t)⁻¹
  | ray => (g.X t)⁻¹
  | pol => (g.R t x)⁻¹
  | azi => (g.R t x*sin θ)⁻¹

def D (t x θ : ℝ) (F : ℝ → ℝ → ℝ → ℝ) : Axis → ℝ
  | time => deriv (fun u => F u x θ) t / g.N t
  | ray => deriv (fun y => F t y θ) x / g.X t
  | pol => deriv (fun β => F t x β) θ / g.R t x
  | azi => 0

def rate (t x θ : ℝ) (i j : Axis) :=
  g.D t x θ (fun u y β => g.scale u y β j) i / g.scale t x θ j

def bracket (t x θ : ℝ) (i j k : Axis) :=
  (if j = k then g.rate t x θ i j else 0) - (if i = k then g.rate t x θ j i else 0)

def nt (t : ℝ) := -deriv g.N t / (g.N t)^2

variable {g} {t x θ : ℝ} (h : g.Regular t x θ)

theorem D_neg (g : Separated) (F : ℝ → ℝ → ℝ → ℝ) (i : Axis) :
    g.D t x θ (fun u y α => -F u y α) i = -g.D t x θ F i := by
  cases i <;> simp [D,deriv.fun_neg,neg_div]

theorem D_const (g : Separated) (c : ℝ) (i : Axis) :
    g.D t x θ (fun _ _ _ => c) i = 0 := by cases i <;> simp [D]

include h

theorem orthonormal (i : Axis) :
    g.component t x θ i * (g.scale t x θ i)^2 = Frame.sign i := by
  have hn := h.clock
  have hx := h.long
  have hr : 0 < g.R t x := mul_pos h.angular h.profile
  have ha := h.polar
  cases i <;> simp only [component,scale,Frame.sign] <;> field_simp

theorem rate_eq (i j : Axis) :
    g.rate t x θ i j = (g.jet t x θ).dlog (g.nt t) i j := by
  have hn := h.clock
  have hx := h.long
  have hy := h.angular
  have hf := h.profile
  have hs := h.polar
  have hr := mul_pos hy hf
  have hp := mul_ne_zero hr.ne' hs
  have hn₁ := (h.dN.hasDerivAt.fun_inv hn.ne').deriv
  have hx₁ := (h.dX.hasDerivAt.fun_inv hx.ne').deriv
  have ht := h.dY.hasDerivAt.mul_const (g.f x)
  have hz := h.df.hasDerivAt.const_mul (g.Y t)
  have ht₁ := (ht.fun_inv hr.ne').deriv
  have ht₂ := ((ht.mul_const (sin θ)).fun_inv hp).deriv
  have hz₁ := (hz.fun_inv hr.ne').deriv
  have hz₂ := ((hz.mul_const (sin θ)).fun_inv hp).deriv
  have hθ := (((hasDerivAt_sin θ).const_mul (g.Y t*g.f x)).fun_inv hp).deriv
  cases i <;> cases j <;>
    simp only [rate,D,scale,Evolving.dlog,jet,expansion,nt,R,hn₁,hx₁,ht₁,ht₂,hz₁,hz₂,hθ,
      deriv_const,zero_div] <;> field_simp

theorem bracket_eq (i j k : Axis) :
    g.bracket t x θ i j k = (g.jet t x θ).bracket 0 i j k := by
  rw [bracket,rate_eq h,rate_eq h]
  change (g.jet t x θ).bracket (g.nt t) i j k = _
  rw [← Evolving.torsion_free,← Evolving.torsion_free]

theorem connection (L : Axis → Axis → Axis → ℝ) :
    ((∀ i j k, L i j k - L j i k = g.bracket t x θ i j k) ∧
      (∀ i j k, Frame.sign k * L i j k + Frame.sign j * L i k j = 0)) ↔
    L = (g.jet t x θ).gamma := by
  simp_rw [bracket_eq h]
  exact ⟨fun h' => (g.jet t x θ).connection_unique 0 L h'.1 h'.2,
    fun e => e.symm ▸ ⟨(g.jet t x θ).torsion_free 0,(g.jet t x θ).metric_compatible⟩⟩

theorem D_expansion {F : ℝ → ℝ} (hp : 0 < F t) (hd : DifferentiableAt ℝ F t)
    (hd₂ : DifferentiableAt ℝ (deriv F) t) :
    deriv (g.expansion F) t / g.N t = g.accel F t - (g.expansion F t)^2 := by
  have hn := h.clock
  have eq := (hd₂.hasDerivAt.div (h.dN.hasDerivAt.mul hd.hasDerivAt)
    (mul_pos hn hp).ne').deriv
  rw [show g.expansion F = fun u => deriv F u / (g.N u * F u) from rfl]
  erw [eq]
  simp only [Pi.mul_apply]
  unfold accel
  field_simp
  ring

theorem D_a (i : Axis) :
    g.D t x θ (fun u y α => (g.jet u y α).a) i = ((g.jet t x θ).direction i).a := by
  cases i with
  | time => exact D_expansion h h.long h.dX h.dX₂
  | _ => simp [D,jet,Evolving.direction]

theorem D_b (i : Axis) :
    g.D t x θ (fun u y α => (g.jet u y α).b) i = ((g.jet t x θ).direction i).b := by
  cases i with
  | time => exact D_expansion h h.angular h.dY h.dY₂
  | _ => simp [D,jet,Evolving.direction]

theorem D_h (i : Axis) :
    g.D t x θ (fun u y α => (g.jet u y α).h) i = ((g.jet t x θ).direction i).h := by
  have hn := h.clock
  have hx := h.long
  have hf := h.profile
  have hd := (mul_pos hx hf).ne'
  cases i with
  | time =>
    have e := ((hasDerivAt_const t (deriv g.f x)).div
      (h.dX.hasDerivAt.mul_const (g.f x)) hd).deriv
    simp only [D,jet,Evolving.direction,expansion]
    erw [e]
    field_simp
    ring
  | ray =>
    have e := (h.df₂.hasDerivAt.div (h.df.hasDerivAt.const_mul (g.X t)) hd).deriv
    simp only [D,jet,Evolving.direction]
    erw [e]
    field_simp
  | _ => simp [D,jet,Evolving.direction]

theorem D_c (i : Axis) :
    g.D t x θ (fun u y α => (g.jet u y α).c) i = ((g.jet t x θ).direction i).c := by
  have hn := h.clock
  have hx := h.long
  have hy := h.angular
  have hf := h.profile
  have hr := (mul_pos hy hf).ne'
  have hs := h.polar
  cases i with
  | time =>
    have e := ((hasDerivAt_const t (cos θ/sin θ)).div
      (h.dY.hasDerivAt.mul_const (g.f x)) hr).deriv
    simp only [D,jet,Evolving.direction,expansion,R]
    erw [e]
    field_simp
    ring
  | ray =>
    have e := ((hasDerivAt_const x (cos θ/sin θ)).div
      (h.df.hasDerivAt.const_mul (g.Y t)) hr).deriv
    simp only [D,jet,Evolving.direction,R]
    erw [e]
    field_simp
    ring
  | pol =>
    have e := (((hasDerivAt_cos θ).div (hasDerivAt_sin θ) hs).div_const (g.R t x)).deriv
    simp only [D,jet,Evolving.direction]
    erw [e]
    unfold R
    field_simp
  | _ => simp [D,Evolving.direction]

theorem D_gamma (i j k l : Axis) :
    g.D t x θ (fun u y α => (g.jet u y α).gamma j k l) i =
      ((g.jet t x θ).direction i).gamma j k l := by
  cases j <;> cases k <;> cases l <;>
    simp only [Evolving.gamma,D_const,D_neg,D_a h,D_b h,D_h h,D_c h]

def curvature (g : Separated) (t x θ : ℝ) (i j k l : Axis) :=
  let Γ := (g.jet t x θ).gamma
  g.D t x θ (fun u y α => (g.jet u y α).gamma j k l) i -
    g.D t x θ (fun u y α => (g.jet u y α).gamma i k l) j +
      sum4 (fun b => Γ j k b * Γ i b l - Γ i k b * Γ j b l -
        g.bracket t x θ i j b * Γ b k l)

theorem curvature_eq (i j k l : Axis) :
    g.curvature t x θ i j k l = (g.jet t x θ).R i j k l := by
  simp only [curvature,D_gamma h,bracket_eq h,Evolving.R]

def ricci (g : Separated) (t x θ : ℝ) (j k : Axis) :=
  sum4 (fun i => g.curvature t x θ i j k i)

def einstein (g : Separated) (t x θ : ℝ) (i j : Axis) :=
  g.ricci t x θ i j - if i = j then
    Frame.sign i * sum4 (fun k => Frame.sign k * g.ricci t x θ k k) / 2 else 0

theorem einstein_eq (i j : Axis) :
    g.einstein t x θ i j = (g.jet t x θ).ein i j := by
  simp only [einstein,ricci,curvature_eq h,Evolving.ein,Evolving.scalar,Evolving.ric]

end Separated

end SymmetryOrder.Radial.Frame

end
