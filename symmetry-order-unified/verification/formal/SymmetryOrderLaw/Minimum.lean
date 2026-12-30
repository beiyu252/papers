import Mathlib.Analysis.InnerProductSpace.Projection.Minimal
import Mathlib.Analysis.Convex.Topology
import Mathlib.Analysis.InnerProductSpace.Continuous
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-!
A compact proof of the lowest-layer criterion in a real inner product
space. For Hermitian matrices the pairing is Tr(XY), y is P/r and a is
the trial density matrix. No basis is chosen inside the minimum eigenspace.
-/

namespace SymmetryOrderLaw

open Set
open InnerProductSpace

variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
variable {K : Set E} {a y : E}

/-- The target y can be matched or beaten in every linear minimization
whose test direction is an actual preparation. -/
def Beats (K : Set E) (y : E) : Prop :=
  ∀ u ∈ K, ∃ w ∈ K, ⟪u, w - y⟫_ℝ ≤ 0

/-- A supporting hyperplane determined by an actual trial a. -/
def lowestFace (K : Set E) (a y : E) := {x ∈ K | ⟪a, x - y⟫_ℝ = 0}

theorem compact_face (hk : IsCompact K) (a y : E) :
    IsCompact (lowestFace K a y) :=
  hk.inter_right (isClosed_eq (continuous_const.inner (continuous_id.sub continuous_const))
    continuous_const)

theorem convex_face (hv : Convex ℝ K) (a y : E) :
    Convex ℝ (lowestFace K a y) := by
  intro x hx w hw c b hc hb e
  refine ⟨hv hx.1 hw.1 hc hb e, ?_⟩
  have ex := hx.2
  have ew := hw.2
  rw [inner_sub_right, sub_eq_zero] at ex ew
  rw [inner_sub_right, inner_add_right, real_inner_smul_right, real_inner_smul_right,
    ex, ew, ← add_mul, e, one_mul, sub_self]

/-- A trial with a large positive weight on a restricts minimization to
the lowest face. Compactness removes the residual weight exactly. -/
theorem beat_on_face (hk : IsCompact K) (hv : Convex ℝ K) (ha : a ∈ K)
    (hf : ∀ x ∈ K, 0 ≤ ⟪a, x - y⟫_ℝ) (hb : Beats K y) (z : E) (hz : z ∈ K) :
    ∃ w ∈ lowestFace K a y, ⟪z, w - y⟫_ℝ ≤ 0 := by
  let S := {x ∈ K | ⟪z, x - y⟫_ℝ ≤ 0}
  have cs : IsCompact S := hk.inter_right
    (isClosed_le (f := fun x : E => ⟪z, x - y⟫_ℝ) (g := fun _ => (0:ℝ))
      (continuous_const.inner (continuous_id.sub continuous_const)) continuous_const)
  obtain ⟨u, hu, hbu⟩ := hb z hz
  have ne : S.Nonempty := ⟨u, hu, hbu⟩
  obtain ⟨m, hm, hmin⟩ := cs.exists_isMinOn ne (f := fun x => ⟪a, x - y⟫_ℝ)
    (continuous_const.inner (continuous_id.sub continuous_const)).continuousOn
  rcases (hf m hm.1).eq_or_lt with he | hpos
  · exact ⟨m, ⟨hm.1, he.symm⟩, hm.2⟩
  obtain ⟨b, hbS, hlow⟩ := cs.exists_isMinOn ne (f := fun x => ⟪z, x - y⟫_ℝ)
    (continuous_const.inner (continuous_id.sub continuous_const)).continuousOn
  let c := (1 - ⟪z, b - y⟫_ℝ) / ⟪a, m - y⟫_ℝ
  have hc : 0 < c := div_pos (by linarith [hbS.2]) hpos
  have hc1 : 0 < c + 1 := by linarith
  have ht := hv ha hz (div_nonneg hc.le hc1.le) (div_nonneg zero_le_one hc1.le)
    (by rw [← add_div, div_self hc1.ne'])
  obtain ⟨w, hw, hscore⟩ := hb _ ht
  rw [inner_add_left, real_inner_smul_left, real_inner_smul_left, div_mul_eq_mul_div,
    div_mul_eq_mul_div (1:ℝ), ← add_div, one_mul, div_le_iff₀ hc1, zero_mul] at hscore
  have hwS : w ∈ S := ⟨hw, by linarith [mul_nonneg hc.le (hf w hw)]⟩
  have le1 : ⟪a, m - y⟫_ℝ ≤ ⟪a, w - y⟫_ℝ := hmin hwS
  have le2 : ⟪z, b - y⟫_ℝ ≤ ⟪z, w - y⟫_ℝ := hlow hwS
  have he : c * ⟪a, m - y⟫_ℝ = 1 - ⟪z, b - y⟫_ℝ := div_mul_cancel₀ _ hpos.ne'
  linarith [mul_le_mul_of_nonneg_left le1 hc.le]

/-- A flat target on an exposed face belongs to the compact preparation set.
The data require one minimizing state, with no prescribed rank or weights. -/
theorem minimum_layer (hk : IsCompact K) (hv : Convex ℝ K) (ha : a ∈ K)
    (hf : ∀ x ∈ K, 0 ≤ ⟪a, x - y⟫_ℝ) (hb : Beats K y)
    (flat : ∀ x ∈ lowestFace K a y, ⟪y, x - y⟫_ℝ = 0) : y ∈ K := by
  obtain ⟨x, hx, hscore⟩ := hb a ha
  have ne : (lowestFace K a y).Nonempty := ⟨x, hx, le_antisymm hscore (hf x hx)⟩
  obtain ⟨z, hz, hmin⟩ := exists_norm_eq_iInf_of_complete_convex ne
    (compact_face hk a y).isComplete (convex_face hv a y) (0 : E)
  have hopt := (norm_eq_iInf_iff_real_inner_le_zero (convex_face hv a y) hz).mp hmin
  obtain ⟨w, hw, hwz⟩ := beat_on_face hk hv ha hf hb z hz.1
  have le := hopt w hw
  rw [zero_sub, inner_neg_left, neg_nonpos] at le
  have eq : ⟪z - y, z - y⟫_ℝ ≤ 0 := by
    rw [inner_sub_left, flat z hz, sub_zero]
    rw [inner_sub_right] at le hwz ⊢
    linarith
  have hzy : z = y := sub_eq_zero.mp (inner_self_eq_zero.mp
    (le_antisymm eq real_inner_self_nonneg))
  exact hzy ▸ hz.1

/-- Dense trials suffice. Compactness is imposed only on the closed set K. -/
theorem beats_of_dense (hk : IsCompact K) (D : Set E) (hd : D ⊆ K)
    (hcl : K ⊆ closure D) (h : ∀ u ∈ D, ∃ w ∈ K, ⟪u, w - y⟫_ℝ ≤ 0) :
    Beats K y := by
  let S := (K ×ˢ K) ∩ {q : E × E | ⟪q.1, q.2 - y⟫_ℝ ≤ 0}
  have cs : IsCompact S := (hk.prod hk).inter_right
    (isClosed_le (continuous_fst.inner (continuous_snd.sub continuous_const)) continuous_const)
  have inc : D ⊆ Prod.fst '' S := by
    intro u hu
    obtain ⟨w, hw, hw'⟩ := h u hu
    exact ⟨(u,w), ⟨⟨hd hu, hw⟩, hw'⟩, rfl⟩
  have closed := (cs.image continuous_fst).isClosed
  intro u hu
  obtain ⟨⟨a,b⟩, hab, rfl⟩ := closure_minimal inc closed (hcl hu)
  exact ⟨b, hab.1.2, hab.2⟩

end SymmetryOrderLaw
