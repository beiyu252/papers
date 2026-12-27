import Mathlib.Analysis.Calculus.DerivativeTest
import Mathlib.Analysis.Calculus.Deriv.Inverse
import Mathlib.Analysis.Calculus.Deriv.Abs
import Mathlib.Tactic.Linarith

noncomputable section

open Real Set Filter Topology

namespace SymmetryOrder.Directional.Berger.Output


/-!
# A strict maximum test with a positive multiplier

It suffices to differentiate the sign-bearing factor once at
the event. In the application the other factor includes the
lapse, which needs no time derivative.
-/

variable {f g : ℝ → ℝ} {s r : ℝ}

theorem peak_test (law : ∀ᶠ t in 𝓝 s, ∃ c : ℝ, 0 < c ∧ HasDerivAt f (c*g t) t)
    (zero : g s = 0) (d : HasDerivAt g r s) (neg : r < 0) :
    ∀ᶠ t in 𝓝[≠] s, f t < f s := by
  have a : deriv g s < 0 := d.deriv.trans_lt neg
  have localSign := eventually_nhdsWithin_sign_eq_of_deriv_neg a zero
  obtain ⟨l,u,hs,h⟩ := mem_nhds_iff_exists_Ioo_subset.mp (law.and localSign)
  have dx : DifferentiableOn ℝ f (Ioo l u) := by
    intro x hx
    obtain ⟨c,_,dc⟩ := (h hx).1
    exact dc.differentiableAt.differentiableWithinAt
  filter_upwards [mem_nhdsWithin_of_mem_nhds (Ioo_mem_nhds hs.1 hs.2),
    self_mem_nhdsWithin] with x hx ne
  change x ≠ s at ne
  rcases ne.lt_or_gt with xs | sx
  · have sub : Icc x s ⊆ Ioo l u :=
      fun _ ht => ⟨hx.1.trans_le ht.1,ht.2.trans_lt hs.2⟩
    obtain ⟨t,ht,eq⟩ := exists_deriv_eq_slope f xs
      (dx.continuousOn.mono sub) (dx.mono (Ioo_subset_Icc_self.trans sub))
    obtain ⟨⟨c,hc,dc⟩,sign⟩ := h (sub (Ioo_subset_Icc_self ht))
    have pos : 0 < g t := sign_eq_one_iff.mp (sign.trans (sign_pos (sub_pos.mpr ht.2)))
    rw [dc.deriv,eq_div_iff (sub_pos.mpr xs).ne'] at eq
    apply sub_pos.mp
    rw [← eq]
    exact mul_pos (mul_pos hc pos) (sub_pos.mpr xs)
  · have sub : Icc s x ⊆ Ioo l u :=
      fun _ ht => ⟨hs.1.trans_le ht.1,ht.2.trans_lt hx.2⟩
    obtain ⟨t,ht,eq⟩ := exists_deriv_eq_slope f sx
      (dx.continuousOn.mono sub) (dx.mono (Ioo_subset_Icc_self.trans sub))
    obtain ⟨⟨c,hc,dc⟩,sign⟩ := h (sub (Ioo_subset_Icc_self ht))
    have hn : g t < 0 := sign_eq_neg_one_iff.mp (sign.trans (sign_neg (sub_neg.mpr ht.1)))
    rw [dc.deriv,eq_div_iff (sub_pos.mpr sx).ne'] at eq
    apply sub_neg.mp
    rw [← eq]
    exact mul_neg_of_neg_of_pos (mul_neg_of_pos_of_neg hc hn) (sub_pos.mpr sx)

end SymmetryOrder.Directional.Berger.Output
