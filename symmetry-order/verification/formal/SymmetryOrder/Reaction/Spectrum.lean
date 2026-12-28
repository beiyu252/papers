import SymmetryOrder.Reaction.Closure

noncomputable section

open Real Set

namespace SymmetryOrder.Reaction.Spectrum

open Intrinsic Closed

/-!
# An independently measurable level curve on a closed universe

g(a) is the level scale in a virtual change of the spatial radius.
No evolution of the radius, stress work or total energy is encoded in g.
The inequality g(a) ≤ a selects the longitudinal sign on the normal
constraint. It is local to this class of devices.
-/

def density (g : ℝ → ℝ) (a : ℝ) := axis (3*g a/a^3) (g a/a^3)
def stress (g : ℝ → ℝ) (a : ℝ) := axis (-deriv g a/a^2) (-deriv g a/(3*a^2))
def generator (g : ℝ → ℝ) (a : ℝ) := K (g a)

theorem values (g : ℝ → ℝ) (a : ℝ) (r : Tri) :
    (density g a).mean r = g a*(3+r.2.2)/a^3 ∧
    (stress g a).mean r = -(deriv g a*(3+r.2.2))/(3*a^2) ∧
    (generator g a).mean r = V*g a*(3+r.2.2) := by
  simp only [density,stress,generator,K,axis,Meter.mean,inner3,zero_mul,zero_add]
  refine ⟨by ring,?_,by ring⟩
  rw [div_eq_mul_one_div,div_eq_mul_one_div (-(deriv g a*(3+r.2.2)))]
  simp only [div_eq_mul_inv,mul_inv_rev]
  ring

theorem virtual {g : ℝ → ℝ} {a : ℝ} (h : 0 < a) (d : DifferentiableAt ℝ g a)
    (r : Tri) :
    HasDerivAt (fun s => (generator g s).mean r)
      (-(stress g a).mean r * (3*V*a^2)) a := by
  simp_rw [fun s => (values g s r).2.2,(values g a r).2.1]
  convert (d.hasDerivAt.const_mul V).mul_const (3+r.2.2) using 1
  field_simp

structure Path (g : ℝ → ℝ) (J : Set ℝ) where
  a : ℝ → ℝ
  v : ℝ → ℝ
  r : ℝ → Tri
  port : ℝ → Tri
  op : IsOpen J
  interval : IsPreconnected J
  size : ∀ t ∈ J, 0 < a t
  levels : ∀ t ∈ J, 0 < g (a t) ∧ g (a t) ≤ a t
  kin : ∀ t ∈ J, HasDerivAt a (v t) t
  spin : ∀ t ∈ J, HasDerivAt r (turn (generator g (a t)).v (r t) + port t) t
  isolated : Flow.closed J port
  entry : ∃ s ∈ J, ball (r s)
  normal : ∀ t ∈ J, 3*(1+(v t)^2)/(a t)^2 = (density g (a t)).mean (r t)

namespace Path

variable {g : ℝ → ℝ} {J : Set ℝ} (P : Path g J) {s t : ℝ}

theorem torque (ht : t ∈ J) :
    HasDerivAt P.r (turn (0,0,V*g (P.a t)) (P.r t)) t := by
  simpa only [P.isolated _ ht,add_zero] using P.spin t ht

theorem norm (hs : s ∈ J) (ht : t ∈ J) : norm2 (P.r s) = norm2 (P.r t) :=
  Flow.steady P.op P.interval (fun _ h => isometric (P.torque h)) hs ht

theorem legal (ht : t ∈ J) : ball (P.r t) := by
  obtain ⟨i,hi,p⟩ := P.entry
  rw [ball,← P.norm hi ht]
  exact p

def sample (t : ℝ) (ht : t ∈ J) : Sample :=
  let a := P.a t
  let h := P.v t/a
  ⟨diagonal (1/a^2) (1/a^2) (1/a^2), diagonal h h h, density g a, P.r t, P.legal ht⟩

def measured (t : ℝ) (ht : t ∈ J) (x l b : ℝ) :=
  total (contrast (P.r t) (P.legal ht)) (P.sample t ht) x l b

theorem same (hs : s ∈ J) (ht : t ∈ J) (x l b u w d : ℝ) :
    P.measured s hs x l b = P.measured t ht u w d := by
  rw [measured,measured,sum,sum]
  exact Pauli.common (k := fun t => (0,0,V*g (P.a t)))
    (r := P.r) (s := fun x => mirror (P.r x)) P.op P.interval hs ht
    (fun _ h => P.torque h) (fun _ h => second_solution (P.torque h)) _ _ _ _

theorem balance (ht : t ∈ J) :
    3*P.a t*(1+(P.v t)^2) = g (P.a t)*(3+(P.r t).2.2) := by
  have p := (P.size t ht).ne'
  have h := P.normal t ht
  rw [(values _ _ _).1] at h
  field_simp at h
  linarith

theorem sign (ht : t ∈ J) : 0 ≤ (P.r t).2.2 := by
  obtain ⟨p,w⟩ := P.levels t ht
  apply nonneg_of_mul_nonneg_right _ p
  nlinarith [P.balance ht,mul_nonneg (P.size _ ht).le (sq_nonneg (P.v t))]

theorem recover (hs : s ∈ J) (ht : t ∈ J) (x l b : ℝ) :
    √(norm2 (P.r s)-2*P.measured s hs x l b) = (P.r t).2.2 := by
  rw [P.norm hs ht,P.same hs ht x l b 0 1 0,measured,sum,mixed,sq_components]
  convert sqrt_sq (P.sign ht) using 2
  ring

end Path

end SymmetryOrder.Reaction.Spectrum
