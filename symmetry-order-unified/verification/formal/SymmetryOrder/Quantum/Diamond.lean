import SymmetryOrder.Quantum.TraceDuality

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus

/-!
# Deterministic diamond distance, Theorem 3

The supremum ranges over all auxiliary dimensions, over the entire
trace-norm unit ball and over the dual operator-norm unit ball.
There is no factor of one half in this convention.
-/

open Probe
variable {ι α : Type*} [Fintype ι] [Fintype α]

def readings (E F : Mat ι → Mat ι) : Set ℝ :=
  {r | ∃ (n : ℕ) (X Y : Mat (ι × Fin n)), traceUnit X ∧ test Y ∧
    r = ‖trace (Y*(amplify E X - amplify F X))‖}

def diamond (E F : Mat ι → Mat ι) := sSup (readings E F)

lemma readings_nonempty (E F : Mat ι → Mat ι) : (readings E F).Nonempty := by
  have ht : test (0 : Mat (ι × Fin 1)) := by
    intro x y
    simpa using mul_nonneg (len_nonneg x) (len_nonneg y)
  exact ⟨_,1,0,0,traceUnit_zero,ht,rfl⟩

variable [DecidableEq ι]

lemma reading_le_two {K : α → Mat ι} (tp : TP K) {U : Mat ι} (hu : Uᴴ*U = 1)
    {r : ℝ} (hr : r ∈ readings (channel K) (rotate U)) : r ≤ 2 := by
  obtain ⟨n,X,Y,hx,hy,rfl⟩ := hr
  rw [amplify_channel,amplify_rotate,Matrix.mul_sub,trace_sub]
  refine (norm_sub_le _ _).trans ?_
  exact (add_le_add (traceUnit_channel (extend_tp _ tp) hx _ hy)
    (traceUnit_rotate (bound_unit (extend_unit _ hu)) hx _ hy)).trans_eq (by norm_num)

lemma diamond_cap {K : α → Mat ι} (tp : TP K) {U : Mat ι} (hu : Uᴴ*U = 1) :
    diamond (channel K) (rotate U) ≤ 2 :=
  csSup_le (readings_nonempty _ _) (fun _ h => reading_le_two tp hu h)

lemma diamond_witness {K : α → Mat ι} (tp : TP K) {U : Mat ι} (hu : Uᴴ*U = 1)
    {n : ℕ} {X Y : Mat (ι × Fin n)} (hx : traceUnit X) (hy : test Y) :
    ‖trace (Y*(amplify (channel K) X - amplify (rotate U) X))‖ ≤
      diamond (channel K) (rotate U) :=
  le_csSup (s := readings (channel K) (rotate U))
    ⟨2,fun _ h => reading_le_two tp hu h⟩ ⟨n,X,Y,hx,hy,rfl⟩

lemma diamond_pivot {K : α → Mat ι} (tp : TP K) (a : α) {U : Mat ι}
    (hu : Uᴴ*U = 1) {r : ℝ} (hr : 0 ≤ r)
    (hs : dim ι - size (K a) ≤ r) (hd : bounds (K a - U) r) :
    diamond (channel K) (rotate U) ≤ 3*r := by
  classical
  have tail : ∑ i ∈ Finset.univ.erase a, size (K i) ≤ r := by
    have h := Finset.sum_erase_add Finset.univ (fun i => size (K i)) (Finset.mem_univ a)
    rw [sizes_sum tp] at h
    linarith
  apply csSup_le (readings_nonempty _ _)
  rintro _ ⟨n,X,Y,hx,hy,rfl⟩
  rw [amplify_channel,amplify_rotate]
  have he := extend_bound (Fin n) hr hd
  rw [extend_sub] at he
  refine (trace_error (extend_tp _ tp) a (extend_unit _ hu) hr he (fun i => size (K i))
    (fun i => size_nonneg _) (fun i => extend_bound _ (Real.sqrt_nonneg _) (hs_bound _))
    hx hy).trans ?_
  linarith only [tail]

theorem diamond_leak [Nonempty ι] {K : α → Mat ι} (tp : TP K) :
    ∃ U : Mat ι, Uᴴ*U = 1 ∧ U*Uᴴ = 1 ∧
      diamond (channel K) (rotate U) ≤ min 2 (3*leak K) := by
  by_cases h : 2 ≤ 3*leak K
  · have he : (1 : Mat ι)ᴴ * 1 = 1 := by simp
    exact ⟨1,he,by simp,(diamond_cap tp he).trans_eq (min_eq_left h).symm⟩
  have hn : 0 ≤ leak K := Finset.sum_nonneg fun _ _ =>
    Finset.sum_nonneg fun _ _ => size_nonneg _
  obtain ⟨L,a,hl,he,hs⟩ := pivot tp
  obtain ⟨U,hu,hd⟩ := polar_close (tp_bound hl a) hn hs (by linarith)
  refine ⟨U,hu,Matrix.mul_eq_one_comm.mp hu, le_min (diamond_cap tp hu) ?_⟩
  rw [← he]
  exact diamond_pivot hl a hu hn hs hd

/-- Equation (12). Any positive lower bound for the probe's minimum
eigenvalue spacing can be used, including the minimum itself. -/
theorem eq12 [Nontrivial ι] {K : α → Mat ι} (tp : TP K)
    {p : ι → ℝ} (hp : Prob p) {g : ℝ} (hg : 0 < g)
    (sep : ∀ i j, i ≠ j → g ≤ |p i-p j|) {c eu ed ep : ℝ}
    (hc : 0 ≤ c) (ht : c ≤ 4/3)
    (hu : err c K (mixed ι) ≤ eu) (hd : err c K (diag p) ≤ ed)
    (hb : err c K (plus ι) ≤ ep) :
    ∃ U : Mat ι, Uᴴ*U = 1 ∧ U*Uᴴ = 1 ∧
      diamond (channel K) (rotate U) ≤ min 2 (6*totalBudget c (dim ι) g eu ed ep) := by
  obtain ⟨U,h1,h2,he⟩ := diamond_leak tp
  refine ⟨U,h1,h2,he.trans (min_le_min le_rfl ?_)⟩
  linarith only [leak_bound tp hp hg sep hc ht hu hd hb]

end Kraus

end SymmetryOrder

end
