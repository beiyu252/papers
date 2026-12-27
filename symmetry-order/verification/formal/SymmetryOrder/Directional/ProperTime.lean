import SymmetryOrder.Directional.VacuumFlow
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.Deriv
import Mathlib.Analysis.Calculus.Deriv.MeanValue

noncomputable section

open Real Set Filter Topology Function

namespace SymmetryOrder.Directional.Berger

/-!
# Synchronization by proper time

Global continuation of an orbit is unnecessary. Only the lapse
is extended for integration. The inverse clock is used locally.
-/

namespace Orbit

def pull (v : Orbit) (k : ℝ → ℝ) : Orbit :=
  ⟨v.a ∘ k,v.b ∘ k,v.U ∘ k,v.V ∘ k⟩

theorem change (v : Orbit) {k : ℝ → ℝ} {n Λ s : ℝ}
    (h : At v.a v.b v.U v.V n Λ (k s)) (d : HasDerivAt k n⁻¹ s) :
    At (v.pull k).a (v.pull k).b (v.pull k).U (v.pull k).V 1 Λ s := by
  have hn := h.lapse.ne'
  refine ⟨one_pos,h.horizontal,h.vertical,?_,?_,h.constraint,?_,?_⟩
  · convert h.ha.comp s d using 1
    simp only [pull,comp_apply,one_mul]
    field_simp
  · convert h.hb.comp s d using 1
    simp only [pull,comp_apply,one_mul]
    field_simp
  · convert h.hu.comp s d using 1
    simp only [pull,comp_apply,Y,one_mul]
    field_simp
  · convert h.hv.comp s d using 1
    simp only [pull,comp_apply,Y,one_mul]
    field_simp

theorem synchronize {N : ℝ → ℝ} (c : Continuous N) (n : ∀ s, 0 < N s)
    (v : Orbit) {Λ s : ℝ} (h : ∀ᶠ t in 𝓝 s, At v.a v.b v.U v.V (N t) Λ t) :
    ∃ k : ℝ → ℝ, k 0 = s ∧
      ∀ᶠ t in 𝓝 (0:ℝ), At (v.pull k).a (v.pull k).b (v.pull k).U (v.pull k).V 1 Λ t := by
  let τ (r : ℝ) := ∫ u in s..r, N u
  have d (r : ℝ) : HasStrictDerivAt τ (N r) r := c.integral_hasStrictDerivAt s r
  have pos : StrictMono τ := strictMono_of_deriv_pos fun x => by
    rw [(d x).hasDerivAt.deriv]
    exact n x
  let k := invFun τ
  have inv : LeftInverse k τ := leftInverse_invFun pos.injective
  have zero : τ s = 0 := by simp [τ]
  refine ⟨k,zero ▸ inv s,?_⟩
  rw [← zero,← (d s).map_nhds_eq (n s).ne',eventually_map]
  filter_upwards [h] with t ht
  have dk : HasDerivAt k (N t)⁻¹ (τ t) :=
    ((d t).to_local_left_inverse (n t).ne' (Eventually.of_forall inv)).hasDerivAt
  exact v.change (by rw [inv t];exact ht) dk

end Orbit

end SymmetryOrder.Directional.Berger
