import Mathlib.Analysis.ODE.PicardLindelof

/-! Local solutions with a uniform lower bound on the available time
step glue across a closed slab, including at every joining time. -/
noncomputable section
namespace Unified.Slab
open Set Filter Topology

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {f : ℝ → E → E} {a b c : ℝ}

def Solves (f : ℝ → E → E) (a b : ℝ) (u : ℝ → E) : Prop :=
  ∀ t ∈ Icc a b, HasDerivWithinAt u (f t (u t)) (Icc a b) t

theorem glue {u v : ℝ → E} (ac : a ≤ c) (cb : c ≤ b) (left : Solves f a c u)
    (right : Solves f c b v) (meet : u c = v c) :
    ∃ w, w a = u a ∧ Solves f a b w := by
  let w := fun t : ℝ => if t ≤ c then u t else v t
  have p (t : ℝ) (h : t ≤ c) : w t = u t := if_pos h
  have q (t : ℝ) (h : c ≤ t) : w t = v t := by
    rcases h.eq_or_lt with rfl|lt
    · exact (p _ le_rfl).trans meet
    · exact if_neg lt.not_ge
  have l (t : ℝ) (ht : t ∈ Icc a c) : HasDerivWithinAt w (f t (w t)) (Icc a c) t := by
    rw [p t ht.2]
    exact (left t ht).congr_of_mem (fun x hx => p x hx.2) ht
  have r (t : ℝ) (ht : t ∈ Icc c b) : HasDerivWithinAt w (f t (w t)) (Icc c b) t := by
    rw [q t ht.1]
    exact (right t ht).congr_of_mem (fun x hx => q x hx.1) ht
  refine ⟨w,p _ ac,fun t ht => ?_⟩
  rcases lt_trichotomy t c with h|rfl|h
  · apply (l t ⟨ht.1,h.le⟩).mono_of_mem_nhdsWithin
    filter_upwards [self_mem_nhdsWithin,mem_nhdsWithin_of_mem_nhds (gt_mem_nhds h)]
      with x hx hxc
    exact ⟨hx.1,le_of_lt hxc⟩
  · rw [← Icc_union_Icc_eq_Icc ac cb]
    exact (l _ ⟨ac,le_rfl⟩).union (r _ ⟨le_rfl,cb⟩)
  · apply (r t ⟨h.le,ht.2⟩).mono_of_mem_nhdsWithin
    filter_upwards [self_mem_nhdsWithin,mem_nhdsWithin_of_mem_nhds (lt_mem_nhds h)]
      with x hx hcx
    exact ⟨le_of_lt hcx,hx.2⟩

def LocalSteps (f : ℝ → E → E) (a b δ : ℝ) : Prop :=
  ∀ c d : ℝ, a ≤ c → c ≤ d → d ≤ b → d-c ≤ δ → ∀ x : E,
    ∃ u, u c = x ∧ Solves f c d u

theorem span_steps {δ : ℝ} (pos : 0 < δ) (steps : LocalSteps f a b δ)
    (x : E) (n : ℕ) {d : ℝ} (ad : a ≤ d) (db : d ≤ b) (len : d-a ≤ n*δ) :
    ∃ u, u a = x ∧ Solves f a d u := by
  induction n generalizing d with
  | zero =>
    simp only [Nat.cast_zero,zero_mul] at len
    exact steps _ _ le_rfl ad db (len.trans pos.le) _
  | succ n ih =>
    rw [Nat.cast_succ,add_mul,one_mul] at len
    by_cases short : d-a ≤ δ
    · exact steps _ _ le_rfl ad db short _
    have ac : a ≤ d-δ := by linarith
    have cd : d-δ ≤ d := by linarith
    obtain ⟨u,ux,hu⟩ := ih ac (cd.trans db) (by linarith)
    obtain ⟨v,e,hv⟩ := steps _ _ ac cd db (by linarith) (u (d-δ))
    obtain ⟨w,w0,hw⟩ := glue ac cd hu hv e.symm
    exact ⟨w,w0.trans ux,hw⟩

theorem across {δ : ℝ} (pos : 0 < δ) (steps : LocalSteps f a b δ) (ab : a ≤ b)
    (x : E) : ∃ u, u a = x ∧ Solves f a b u := by
  obtain ⟨n,h⟩ := exists_nat_gt ((b-a)/δ)
  exact span_steps pos steps x n ab le_rfl ((div_lt_iff₀ pos).mp h).le

end Unified.Slab
