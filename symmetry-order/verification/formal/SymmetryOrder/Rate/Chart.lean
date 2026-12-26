import SymmetryOrder.Rate.Rates

noncomputable section

open Real

namespace SymmetryOrder.Rate.Shape

variable {P : Type} [Motion P]

open Radial.Frame Radial.Frame.Axis

/-!
# Orthonormal frame calculated from the metric

The derivative of the radial basis vector along itself cancels in
the bracket. No separation of radial and time dependence is made.
-/

def entry (ε : P) (t x θ : ℝ) : Axis → ℝ
  | time => -1
  | ray => X ε t x^2
  | pol => R ε t x^2
  | azi => (R ε t x*sin θ)^2

def basis (ε : P) (t x θ : ℝ) : Axis → ℝ
  | time => 1
  | ray => (X ε t x)⁻¹
  | pol => (R ε t x)⁻¹
  | azi => (R ε t x*sin θ)⁻¹

def diff (ε : P) (t x θ : ℝ) (F : ℝ → ℝ → ℝ → ℝ) : Axis → ℝ
  | time => deriv (fun z => F z x θ) t
  | ray => deriv (fun z => F t z θ) x / X ε t x
  | pol => deriv (fun z => F t x z) θ / R ε t x
  | azi => 0

def logRate (ε : P) (t x θ : ℝ) (i j : Axis) :=
  diff ε t x θ (fun u y z => basis ε u y z j) i / basis ε t x θ j

def bracket (ε : P) (t x θ : ℝ) (i j k : Axis) :=
  (if j = k then logRate ε t x θ i j else 0) -
  (if i = k then logRate ε t x θ j i else 0)

variable {ε : P} {t x θ : ℝ} (ha : 0 < scale ε t) (hw : 0 < W ε t x) (hx : 0 < sin x)
    (hs : sin θ ≠ 0)

theorem diff_neg (F : ℝ → ℝ → ℝ → ℝ) (i : Axis) :
    diff ε t x θ (fun u y z => -F u y z) i = -diff ε t x θ F i := by
  cases i <;> simp [diff,deriv.fun_neg,neg_div]

theorem diff_zero (i : Axis) : diff ε t x θ (fun _ _ _ => 0) i = 0 := by
  cases i <;> simp [diff]

include ha hw hx hs

theorem orthonormal (i : Axis) : entry ε t x θ i * (basis ε t x θ i)^2 = sign i := by
  obtain ⟨hb,hr⟩ := regular ha hw hx
  cases i <;> simp only [entry,basis,sign] <;> field_simp

theorem directional (i j : Axis) (h : i ≠ j) :
    logRate ε t x θ i j = (jet ε t x θ).dlog 0 i j := by
  obtain ⟨hb,hr⟩ := regular ha hw hx
  have hu := mul_ne_zero hr.ne' hs
  have xt := ((first ha hw).1.fun_inv hb.ne').deriv
  have rt := ((first ha hw).2.fun_inv hr.ne').deriv
  have rx : HasDerivAt (R ε t) (Q ε t x*X ε t x) x := by
    apply (Rx ε t x).congr_deriv
    unfold Q X
    field_simp
  have rs := (rx.fun_inv hr.ne').deriv
  have at' := (((first ha hw).2.mul_const (sin θ)).fun_inv hu).deriv
  have ax := ((rx.mul_const (sin θ)).fun_inv hu).deriv
  have az := (((hasDerivAt_sin θ).const_mul (R ε t x)).fun_inv hu).deriv
  cases i <;> cases j <;> try contradiction
  all_goals simp only [logRate,diff,basis,jet,Evolving.dlog,xt,rt,rs,at',ax,az,deriv_const,zero_div]
  all_goals field_simp

theorem commutators (i j k : Axis) :
    bracket ε t x θ i j k = (jet ε t x θ).bracket 0 i j k := by
  by_cases e : i = j
  · subst j
    simp [bracket,Evolving.bracket]
  · rw [bracket,directional ha hw hx hs i j e,directional ha hw hx hs j i (Ne.symm e)]
    rfl

theorem levi_civita (L : Axis → Axis → Axis → ℝ) :
    ((∀ i j k, L i j k - L j i k = bracket ε t x θ i j k) ∧
      (∀ i j k, sign k*L i j k+sign j*L i k j = 0)) ↔ L = (jet ε t x θ).gamma := by
  simp_rw [commutators ha hw hx hs]
  exact ⟨fun h => (jet ε t x θ).connection_unique 0 L h.1 h.2,
    fun e => e.symm ▸ ⟨(jet ε t x θ).torsion_free 0,(jet ε t x θ).metric_compatible⟩⟩

end SymmetryOrder.Rate.Shape
