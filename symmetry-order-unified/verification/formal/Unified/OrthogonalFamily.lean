import Unified.RealNormOrder
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dimension.Finite

/-!
A maximal orthogonal family of polynomial expressions. Orthogonality
holds on a punctured interval. Dimension is estimated at one ordinary
point, with no dimension comparison between fields of germs.
-/
noncomputable section
namespace Unified.Splitting

open Filter Topology Finset SpectralChart

variable {I : Type} [Fintype I] {p q : Tuple I} {a : ℝ} {s : Finset (Tuple I)}

structure Frame (p : Tuple I) (a : ℝ) (s : Finset (Tuple I)) : Prop where
  expr : ∀ q ∈ s, Expr p a q
  normal : ∀ q ∈ s, Normal q a
  orth : ∀ q ∈ s, ∀ r ∈ s, q ≠ r → ∀ᶠ t in 𝓝[≠] a, pair q r t = 0

theorem Frame.regular (h : Frame p a s) :
    ∀ᶠ t in 𝓝[≠] a, (∀ q ∈ s, pair q q t ≠ 0) ∧
      ∀ q ∈ s, ∀ r ∈ s, q ≠ r → pair q r t = 0 := by
  refine Eventually.and (s.eventually_all.mpr fun q hq => (h.normal q hq).ne) ?_
  refine s.eventually_all.mpr fun q hq => s.eventually_all.mpr fun r hr => ?_
  exact Filter.eventually_all.mpr (h.orth q hq r hr)

theorem Frame.bound (h : Frame p a s) : s.card ≤ Fintype.card I := by
  classical
  obtain ⟨t,ne,orth⟩ := h.regular.exists
  have lin : LinearIndependent ℝ (fun q : s => q.val t) := by
    refine Fintype.linearIndependent_iff.mpr ?_
    intro g hg q
    have z : ∑ r : s, g r * pair r.val q.val t = 0 := by
      simp only [pair,mul_sum]
      rw [sum_comm]
      refine sum_eq_zero (fun i _ => ?_)
      simp only [← mul_assoc,← sum_mul]
      have hi := congrFun hg i
      simp only [sum_apply,Pi.smul_apply,smul_eq_mul,Pi.zero_apply] at hi
      rw [hi,zero_mul]
    rw [sum_eq_single q] at z
    · exact (mul_eq_zero.mp z).resolve_right (ne _ q.property)
    · intro r _ hr
      rw [orth _ r.property _ q.property (mt Subtype.ext hr),mul_zero]
    · simp
  simpa only [Fintype.card_coe,Module.finrank_pi] using lin.fintype_card_le_finrank

theorem Frame.enlarge [DecidableEq (Tuple I)] (h : Frame p a s)
    (hq : Expr p a q) (hn : Normal q a)
    (ho : ∀ v ∈ s, ∀ᶠ t in 𝓝[≠] a, pair q v t = 0) :
    q ∉ s ∧ Frame p a (insert q s) := by
  constructor
  · intro hmem
    obtain ⟨_,z,nz⟩ := ((ho q hmem).and hn.ne).exists
    exact nz z
  refine ⟨?_,?_,?_⟩
  · intro v hv
    exact (mem_insert.mp hv).elim (fun e => e.symm ▸ hq) (h.expr v)
  · intro v hv
    exact (mem_insert.mp hv).elim (fun e => e.symm ▸ hn) (h.normal v)
  intro u hu v hv ne
  rcases mem_insert.mp hu with rfl|hsu <;> rcases mem_insert.mp hv with rfl|hsv
  · exact False.elim (ne rfl)
  · exact ho v hsv
  · simpa only [pair,mul_comm] using ho u hsu
  · exact h.orth u hsu v hsv ne

def Complete (a : ℝ) (p : Tuple I) (s : Finset (Tuple I)) : Prop :=
  ∀ q : Tuple I, Expr p a q → (∀ v ∈ s, ∀ᶠ t in 𝓝[≠] a, pair q v t = 0) →
    ∀ᶠ t in 𝓝[≠] a, q t = 0

theorem maximal (m : MomentAnalytic p) (a : ℝ) :
    ∃ s, Frame p a s ∧ Complete a p s := by
  classical
  let P (n : ℕ) := ∃ s, Frame p a s ∧ s.card = n
  have init : P 0 := ⟨∅,by constructor <;> simp,rfl⟩
  obtain ⟨s,hs,hsize⟩ := Nat.findGreatest_spec (Nat.zero_le (Fintype.card I)) init
  refine ⟨s,hs,?_⟩
  intro q hq ho
  by_contra he
  obtain ⟨c,hc,hn⟩ := normalize hq m he
  have orth (v) (hv : v ∈ s) :
      ∀ᶠ t in 𝓝[≠] a, pair (fun t i => c t * q t i) v t = 0 := by
    filter_upwards [ho v hv] with t ht
    simpa only [pair,mul_assoc,← mul_sum,mul_zero] using congrArg (c t * ·) ht
  obtain ⟨outside,big⟩ := hs.enlarge (hq.scale hc) hn orth
  have bound := Nat.le_findGreatest big.bound (show P _ from ⟨_,big,rfl⟩)
  rw [card_insert_of_notMem outside,hsize] at bound
  exact Nat.not_succ_le_self _ bound

end Unified.Splitting
