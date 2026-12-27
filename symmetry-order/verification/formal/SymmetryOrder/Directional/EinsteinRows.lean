import SymmetryOrder.Directional.Quadratic

noncomputable section

open Set
open scoped Interval

namespace SymmetryOrder.Directional.Field

open Response

inductive Coord
  | X | Y | U | V
  deriving DecidableEq

open Coord

variable {A : Type*}

/-!
# An explicit quadratic generator for compact homogeneous systems

For commuting observables X=1/a, Y=b/a², U=Da/a and V=Db/b,
this is the vacuum Einstein flow in a shared lapse N. The ordered
extension here is only a polynomial model on a general algebra.
-/

def rhs [Ring A] [Algebra ℝ A] (Λ : ℝ) (z : Coord → A) : Coord → A
  | X => -(z U*z X)
  | Y => z V*z Y - (2:ℝ) • (z U*z Y)
  | U => Λ • (1:A) - (4:ℝ) • (z X*z X) + (2:ℝ) • (z Y*z Y) -
    (2:ℝ) • (z U*z U) - z V*z U
  | V => Λ • (1:A) - (2:ℝ) • (z Y*z Y) - (2:ℝ) • (z U*z V) - z V*z V

variable [CStarAlgebra A] (z : Coord → ℝ → A) (t : ℝ) {m : ℝ} (hm : 0 < m)

def basis (m : ℝ) := terms (fun i u => m • z i u) t 2

include hm in
theorem pair (i j : Coord) (c N : ℝ) :
    Expansion (basis z t m) (|N| * |c|/m)
      ((m*N*c) • (z i t * z j t)) := by
  have e : basis z t m [i,j] = (m*m) • (z i t * z j t) := by
    simp [basis,terms,word,smul_smul]
  have h := Expansion.basis (basis z t m) [i,j] (N*c/m)
  rw [e,smul_smul,show N*c/m*(m*m)=m*N*c by field_simp,abs_div,abs_mul,abs_of_pos hm] at h
  exact h

theorem constant (m Λ N : ℝ) :
    Expansion (basis z t m) |m*N*Λ| ((m*N*Λ) • (1:A)) := by
  simpa [basis,terms,word] using Expansion.basis (basis z t m) [] (m*N*Λ)

include hm in
theorem row (Λ N : ℝ) (i : Coord) :
    Expansion (basis z t m) (|N| * (m*|Λ| + 9/m))
      (m • N • rhs Λ (fun k => z k t) i) := by
  have hp := pair z t hm
  have H : 0 ≤ |N| * m*|Λ| := by positivity
  have H' : 0 ≤ |N|/m := by positivity
  cases i with
  | X =>
    have a := hp U X (-1) N
    have e : m • N • rhs Λ (fun k => z k t) X = (m*N*(-1)) • (z U t * z X t) := by
      rw [rhs]; module
    rw [e]
    apply a.mono
    norm_num
    simp only [div_eq_mul_inv] at H' ⊢
    linarith only [H,H']
  | Y =>
    have a := (hp V Y 1 N).add (hp U Y (-2) N)
    rw [show m • N • rhs Λ (fun k => z k t) Y =
      (m*N*1) • (z V t * z Y t) + (m*N*(-2)) • (z U t * z Y t) by rw [rhs]; module]
    apply a.mono
    norm_num
    simp only [div_eq_mul_inv] at H' ⊢
    linarith only [H,H']
  | U =>
    have a := ((((constant z t m Λ N).add (hp X X (-4) N)).add
      (hp Y Y 2 N)).add (hp U U (-2) N)).add (hp V U (-1) N)
    rw [show m • N • rhs Λ (fun k => z k t) U =
      (m*N*Λ) • (1:A) + (m*N*(-4)) • (z X t * z X t) +
      (m*N*2) • (z Y t * z Y t) + (m*N*(-2)) • (z U t * z U t) +
      (m*N*(-1)) • (z V t * z U t) by rw [rhs]; module]
    apply a.mono
    norm_num [abs_mul,abs_of_pos hm]
    exact le_of_eq (by ring)
  | V =>
    have a := (((constant z t m Λ N).add (hp Y Y (-2) N)).add
      (hp U V (-2) N)).add (hp V V (-1) N)
    rw [show m • N • rhs Λ (fun k => z k t) V =
      (m*N*Λ) • (1:A) + (m*N*(-2)) • (z Y t * z Y t) +
      (m*N*(-2)) • (z U t * z V t) + (m*N*(-1)) • (z V t * z V t) by rw [rhs]; module]
    apply a.mono
    norm_num [abs_mul,abs_of_pos hm]
    simp only [div_eq_mul_inv] at H' ⊢
    linarith only [H']

end SymmetryOrder.Directional.Field
