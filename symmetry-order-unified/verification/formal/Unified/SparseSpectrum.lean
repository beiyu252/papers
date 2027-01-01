import Unified.PriorMoments
import Unified.AxisDetermination

/-! Interior accumulation suffices. Both entropy integrals may be infinite.
The decision spaces are arbitrary real linear spaces containing the identity. -/
noncomputable section
namespace Unified.Pencil
open Set Filter Topology MeasureTheory Cosmos

variable {μ ν : Measure Axis} {b d : ℝ → ℝ} {c : ℝ}

theorem test_unique (h : Represents μ b) (g : Represents ν d)
    (hc : c ∈ Ioo (0:ℝ) 1) {l : Filter ℝ} [NeBot l] (hl : l ≤ 𝓝[≠] c)
    (eq : b =ᶠ[l] d) : μ = ν := by
  letI := h.finite
  letI := g.finite
  have ht : ∀ᶠ t in l, t ∈ Ioo (0:ℝ) 1 :=
    hl (nhdsWithin_le_nhds (isOpen_Ioo.mem_nhds hc))
  have he : ∀ᶠ t in l, (∫ s, coord t s ∂μ) = ∫ s, coord t s ∂ν := by
    filter_upwards [eq,ht] with t e tmem
    rw [transform h tmem,transform g tmem,e]
  apply determined ⟨coord c,cont_coord hc⟩ (coord_inj hc)
  intro n
  cases n with
  | zero => simp only [pow_zero,mass_eq h,mass_eq g]
  | succ n => exact interior_moments hc hl he n

theorem uniqueness (h : Represents μ b) (g : Represents ν b) : μ = ν :=
  test_unique h g (by constructor <;> norm_num : (1:ℝ)/2 ∈ Ioo 0 1)
    (l := 𝓝[≠] ((1:ℝ)/2)) le_rfl EventuallyEq.rfl

theorem same_measure (h : Represents μ b) (g : Represents μ d) :
    EqOn b d (Ioo 0 1) :=
  fun t ht => (h.test t ht).trans (g.test t ht).symm

variable {A B : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
  [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
  (ω η : Input A) (ρ σ : Input B) (S : Submodule ℝ A) (T : Submodule ℝ B)

theorem unique_spectrum (unit : (1:A) ∈ S) :
    ∃! μ : Measure Axis, Represents μ (bayes (quantum ω η) S) := by
  obtain ⟨m,h⟩ := representation ω η S unit
  exact ⟨m,h,fun _ hg => uniqueness hg h⟩

theorem sparse_curve (sa : (1:A) ∈ S) (sb : (1:B) ∈ T)
    (hc : c ∈ Ioo (0:ℝ) 1) {l : Filter ℝ} [NeBot l] (hl : l ≤ 𝓝[≠] c)
    (eq : profile (quantum ω η) S =ᶠ[l] profile (quantum ρ σ) T) :
    EqOn (profile (quantum ω η) S) (profile (quantum ρ σ) T) (Ioo 0 1) := by
  obtain ⟨m,h⟩ := representation ω η S sa
  obtain ⟨n,g⟩ := representation ρ σ T sb
  have e : m = n := by
    apply test_unique h g hc hl
    filter_upwards [eq,hl (nhdsWithin_le_nhds (isOpen_Ioo.mem_nhds hc))] with t ht it
    exact (div_left_inj' (normalizer it).ne').mp (sub_right_inj.mp ht)
  subst n
  intro t ht
  rw [profile,profile,same_measure h g ht]

end Unified.Pencil
