import SymmetryOrder.Rate.WeakLoss

noncomputable section

open Filter Set
open scoped Topology

namespace SymmetryOrder.Rate.Test

open Prediction

/-!
# A necessary and sufficient infinitesimal test of completeness

Every centered score can generate physical tests, even without a
bounded score norm. The extra fourth moment enters only multiplied
by t². The measured zero-strength loss is an approximation distance.
-/

variable {A B : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    (p : State A) {H : selfAdjoint A} (h : meanZero p H) (j : B →⋆ₐ[ℝ] A)

def miss (H : selfAdjoint A) (j : B →⋆ₐ[ℝ] A) :=
  ⨅ b, noise p (lift j b-H)

theorem limit : Tendsto (loss p h j) (𝓝[≠] 0) (𝓝 (miss p H j)) := by
  have hL (b : selfAdjoint B) : miss p H j ≤ noise p (lift j b-H) :=
    ciInf_le (show BddBelow (range fun b => noise p (lift j b-H)) from
      ⟨0,by rintro _ ⟨a,rfl⟩; exact cost p _⟩) b
  apply tendsto_order.mpr
  constructor
  · intro c hc
    filter_upwards [self_mem_nhdsWithin] with t ht
    apply lt_of_lt_of_le hc
    apply lower p h j ht
    intro b
    exact (hL b).trans (le_add_of_nonneg_right (mul_nonneg (sq_nonneg t) (positive p H _)))
  · intro c hc
    obtain ⟨b,hb⟩ := exists_lt_of_ciInf_lt hc
    have he : ContinuousAt (fun t => error p H j t b) 0 := by unfold error; fun_prop
    have e : error p H j 0 b < c := by simpa [error] using hb
    filter_upwards [self_mem_nhdsWithin,
      (he.continuousWithinAt (s := {0}ᶜ)).tendsto.eventually (gt_mem_nhds e)]
      with t ht hl using lt_of_le_of_lt (upper p h j ht b) hl

def complete (p : State A) (j : B →⋆ₐ[ℝ] A) :=
  ∀ a : selfAdjoint A, ∀ ε : ℝ, 0 < ε → ∃ b, noise p (lift j b - a) < ε

def centering (x : selfAdjoint A) : selfAdjoint A :=
  ⟨(x:A) - p.ev x • (1:A),by
    change star ((x:A) - p.ev x • (1:A)) = _
    rw [star_sub,star_smul,show star (p.ev x) = p.ev x from star_trivial _,star_one,show star (x:A) = x from x.property]⟩

theorem centered (x : selfAdjoint A) : meanZero p (centering p x) := by
  change p.ev ((x:A) - p.ev x • (1:A)) = 0
  rw [map_sub,scale_sa p (star_one A),p.unit,mul_one,sub_self]

theorem criterion : complete p j ↔ ∀ X : selfAdjoint A, ∀ e : meanZero p X,
    Tendsto (loss p e j) (𝓝[≠] 0) (𝓝 0) := by
  constructor
  · intro a x e
    have hz : miss p x j = 0 := by
      refine le_antisymm ?_ (le_ciInf fun _ => cost p _)
      by_contra! hn
      obtain ⟨b,hb⟩ := a x _ hn
      exact (ciInf_le (show BddBelow (range fun b => noise p (lift j b-x)) from
        ⟨0,by rintro _ ⟨y,rfl⟩; exact cost p _⟩) b).not_gt hb
    simpa only [hz] using limit p e j
  intro a x ε he
  have hs := tendsto_nhds_unique (limit p (centered p x) j) (a _ (centered p x))
  have hm : miss p (centering p x) j < ε := hs.trans_lt he
  obtain ⟨b,hb⟩ := exists_lt_of_ciInf_lt hm
  let y : selfAdjoint B := ⟨(b:B)+p.ev x • (1:B),by
    change star ((b:B)+p.ev x • (1:B)) = _
    rw [star_add,star_smul,show star (p.ev x) = p.ev x from star_trivial _,star_one,show star (b:B) = b from b.property]⟩
  refine ⟨y,?_⟩
  have eq : lift j y - x = lift j b - centering p x := by
    apply Subtype.ext
    change j ((b:B)+p.ev x • (1:B)) - x = j b - ((x:A) - p.ev x • (1:A))
    rw [map_add,map_smul,map_one]
    abel
  rwa [eq]

theorem translate : complete p j ↔ (realization p p j).dense := by
  unfold complete Slice.dense
  have x (a : selfAdjoint A) (b : selfAdjoint B) :
      (observe p p).trial.cost (a-(realization p p j).read b) = noise p (lift j b-a) := by
    change (p.ev (((a:A)-j b)*((a:A)-j b))+p.ev (((a:A)-j b)*((a:A)-j b)))/2 =
      p.ev ((j b-(a:A))*(j b-(a:A)))
    rw [show j b-(a:A) = -((a:A)-j b) by abel,neg_mul_neg]
    ring
  simp only [x]

end SymmetryOrder.Rate.Test
