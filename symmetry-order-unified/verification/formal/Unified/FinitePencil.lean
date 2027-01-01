import Unified.RemoveKernel
import Unified.SpectralRisk

/-! A finite decision space gives an atomic model for every prior at once.
A zero coordinate of the identity carries zero weight and is never divided out. -/
noncomputable section
namespace Unified.Pencil
open Set Cosmos Divergence

def complement (x : Axis) : ℝ := 1 - (x : ℝ)

theorem nonneg (x : Axis) : 0 ≤ complement x := sub_nonneg.mpr x.property.2

def response (t : ℝ) (x : Axis) : ℝ := fraction x (complement x) t

def value (t : ℝ) (x : Axis) : ℝ := errorAt x (complement x) t (response t x)

theorem denom {t : ℝ} (ht : t ∈ Ioo (0:ℝ) 1) (x : Axis) :
    0 < t*(x:ℝ) + (1-t)*complement x := by
  rcases x.property.1.eq_or_lt with e|l
  · simp [complement,← e,ht.2]
  exact add_pos_of_pos_of_nonneg (mul_pos ht.1 l)
    (mul_nonneg (sub_nonneg.mpr ht.2.le) (nonneg x))

theorem continuous_value {t : ℝ} (ht : t ∈ Ioo (0:ℝ) 1) : Continuous (value t) := by
  have d : ∀ x : Axis, t*(x:ℝ) + (1-t)*(1-(x:ℝ)) ≠ 0 := fun x => (denom ht x).ne'
  unfold value errorAt response fraction complement
  fun_prop (disch := exact d)

theorem weighted_gap {t : ℝ} (ht : t ∈ Ioo (0:ℝ) 1) (x : Axis) (a z : ℝ) :
    t*((a-z)^2*(x:ℝ))+(1-t)*(z^2*complement x) =
      a^2*value t x+(t*(x:ℝ)+(1-t)*complement x)*(z-a*response t x)^2 := by
  have h := denom ht x
  unfold value errorAt response fraction
  field_simp
  ring

structure Packet where
  n : ℕ
  s : Fin n → Axis
  w : Fin n → ℝ
  pos : ∀ i, 0 ≤ w i
  first : ∑ i, w i * (s i : ℝ) = 1
  second : ∑ i, w i * complement (s i) = 1

def Packet.eval (L : Packet) (f : Axis → ℝ) := ∑ i, L.w i * f (L.s i)

theorem mass (L : Packet) : ∑ i, L.w i = 2 := by
  have h := L.second
  simp only [complement,mul_sub,mul_one,Finset.sum_sub_distrib,L.first] at h
  linarith

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

def objective (B : Forms V) (u : V) (t : ℝ) (z : V) :=
  t*B.P (u-z) (u-z)+(1-t)*B.Q z z

def chart {B : Forms V} (D : Diagonal B) {u : V} (p : B.P u u = 1) (q : B.Q u u = 1) :
    Packet where
  n := D.n
  s := D.s
  w i := D.r u i ^ 2
  pos _ := sq_nonneg _
  first := (D.first u).symm.trans p
  second := (D.second u).symm.trans q

theorem diagonal_gap {B : Forms V} (D : Diagonal B) {u : V} (p : B.P u u = 1)
    (q : B.Q u u = 1) {t : ℝ} (ht : t ∈ Ioo (0:ℝ) 1) (z : V) :
    objective B u t z = (chart D p q).eval (value t) +
      ∑ i, (t*(D.s i : ℝ)+(1-t)*complement (D.s i))*
        (D.r z i-D.r u i*response t (D.s i))^2 := by
  rw [objective,D.first,D.second,map_sub,Finset.mul_sum,Finset.mul_sum,← Finset.sum_add_distrib]
  simp only [Packet.eval,chart,← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun i _ => weighted_gap ht (D.s i) (D.r u i) (D.r z i)

theorem finite_model [FiniteDimensional ℝ V] (B : Forms V) (u : V)
    (p : B.P u u = 1) (q : B.Q u u = 1) :
    ∃ L : Packet, ∀ t ∈ Ioo (0:ℝ) 1,
      (∀ z, L.eval (value t) ≤ objective B u t z) ∧
      ∃ z, objective B u t z = L.eval (value t) := by
  obtain ⟨D⟩ := finite_diagonal B
  refine ⟨chart D p q,fun t ht => ⟨fun z => ?_,?_⟩⟩
  · rw [diagonal_gap D p q ht z]
    exact le_add_of_nonneg_right (Finset.sum_nonneg fun i _ =>
      mul_nonneg (denom ht (D.s i)).le (sq_nonneg _))
  · obtain ⟨z,hz⟩ := D.onto (fun i => D.r u i * response t (D.s i))
    exact ⟨z,by rw [diagonal_gap D p q ht z]; simp [hz]⟩

end Unified.Pencil
