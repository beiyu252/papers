import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

noncomputable section

namespace SymmetryOrder.Directional.Berger.Trace

/-!
# Two derivatives suffice to recover the unknown round radius

u is the square of the mean. q, f, g are the value and the
first two proper-time derivatives of the normalized scalar record.
-/

def Fits (q f g u : ℝ) :=
  0 ≤ u ∧ 9*u < 5*q ∧ f^2 = u*(11*q-9*u)^2 ∧
  2*g = 15*q^2+186*q*u-189*u^2

def center (q : ℝ) := 31*q/63
def shift (q g : ℝ) := Real.sqrt (center q^2+(15*q^2-2*g)/189)
def lower (q g : ℝ) := center q-shift q g
def upper (q g : ℝ) := center q+shift q g

open Classical in
def select (q f g : ℝ) :=
  if Fits q f g (lower q g) then lower q g else upper q g

def inverseRadius (q f g : ℝ) := (5*q-9*select q f g)/4

theorem either_root {q f g u : ℝ} (h : Fits q f g u) :
    u = lower q g ∨ u = upper q g := by
  have eq : center q^2+(15*q^2-2*g)/189 = (u-center q)^2 := by
    rw [h.2.2.2,center]
    ring
  unfold lower upper shift
  rw [eq,Real.sqrt_sq_eq_abs]
  rcases le_total (u-center q) 0 with e|e
  · left
    rw [abs_of_nonpos e]
    ring
  right
  rw [abs_of_nonneg e]
  ring

theorem unique_root {q f g u v : ℝ} (a : Fits q f g u) (b : Fits q f g v) :
    u = v := by
  obtain ⟨hu,au,fu,gu⟩ := a
  obtain ⟨hv,av,fv,gv⟩ := b
  by_contra ne
  have h : 0 < q := by linarith
  have d : (u-v)*(63*(u+v)-62*q) = 0 := by linear_combination (gu-gv)/3
  have sum := (mul_eq_zero.mp d).resolve_left (sub_ne_zero.mpr ne)
  have p : (u-v)*((11*q-9*(u+v))^2-81*u*v) = 0 := by linear_combination fv-fu
  have prod := (mul_eq_zero.mp p).resolve_left (sub_ne_zero.mpr ne)
  have e : 11*q-9*(u+v) = 15*q/7 := by linarith
  rw [e] at prod
  have a' : 3*q/7 < u := by linarith
  have b' : 3*q/7 < v := by linarith
  have lt := mul_lt_mul_of_pos_right a' (by positivity : 0 < 3*q/7)
  have gt := mul_lt_mul_of_pos_left b' (by linarith : 0 < u)
  nlinarith [sq_pos_of_pos h]

theorem selects {q f g u : ℝ} (h : Fits q f g u) : select q f g = u := by
  unfold select
  split
  · exact unique_root (by assumption) h
  next hn =>
    rcases either_root h with l|r
    · exact (hn (l ▸ h)).elim
    exact r.symm

end SymmetryOrder.Directional.Berger.Trace
