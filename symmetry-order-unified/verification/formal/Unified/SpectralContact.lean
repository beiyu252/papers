import Unified.MomentGerms

/-! Rigidity based purely on the power sums. No matrix entries
or eigenvectors need to be continuous. -/
noncomputable section
namespace Unified.SpectralTest

open Set Filter Topology SymmetryOrderLaw Contact Germs
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] {a c : ℝ} {J : Set ℝ}
  {p : ℝ → I → ℝ} {f : I → ℝ → ℝ}

open IntermediateField

variable {B : IntermediateField ℂ (G a)}

def Hit (p : ℝ → I → ℝ) (c t : ℝ) : Prop :=
  (∀ i, 0 ≤ p t i) ∧ moment p 1 t = 1 ∧
    ∑ i, p t i * Real.log (p t i) = c

def Fixed (p : ℝ → I → ℝ) (J : Set ℝ) : Prop :=
  ∀ s ∈ J, ∀ t ∈ J, ∀ k, moment p k s = moment p k t

theorem fixed_near (ha : J ∈ 𝓝 a) (ok : SpectralChart.PositiveCriterion I B) (m : Moments p J)
    (h : ∃ᶠ t in 𝓝[≠] a, Hit p c t) (alg : AlgebraicAtPoint p a B) :
    ∀ᶠ t in 𝓝 a, ∀ k, moment p k t = moment p k a := by
  obtain ⟨g,hg,e⟩ := local_split ha m.all
  have q := algebraic_list hg e (m.all 1 _ (mem_of_mem_nhds ha))
    (h.mono fun _ ht => ht.2.1) alg
  have fit : ∃ᶠ t in 𝓝[≠] a, Fit g (fun _ => c) t := by
    apply (h.and_eventually (e.filter_mono nhdsWithin_le_nhds)).mono
    rintro t ⟨⟨nn,_,v⟩,et⟩
    refine ⟨fun i => ?_,(all_statistics (x := fun i => g i t) (y := p t) et
      (fun z => z * Real.log z)).trans v⟩
    obtain ⟨j,eq⟩ := Splitting.locate (x := fun i => g i t) (y := p t) et i
    exact eq.symm ▸ nn j
  have pos := neighborhood hg analyticAt_const fit
  have z := pattern hg analyticAt_const fit
  have fixed := SpectralChart.via_positive hg pos.self_of_nhds.1 B ok q (c := c)
    ((fit.and_eventually (z.filter_mono nhdsWithin_le_nhds)).mono (fun t ht =>
      ⟨fun i hi => ((ht.2 i).resolve_right (fun q => q.1.ne' hi)).2,ht.1.2⟩))
  filter_upwards [fixed,e] with t ht et k
  rw [← et k,← e.self_of_nhds k]
  exact Finset.sum_congr rfl fun i _ => congrArg (· ^ k) (ht i)

theorem exact_test (hc : IsPreconnected J) (ha : J ∈ 𝓝 a) (ok : SpectralChart.PositiveCriterion I B)
    (m : Moments p J) (h : ∃ᶠ t in 𝓝[≠] a, Hit p c t) :
    Fixed p J ↔ AlgebraicAtPoint p a B := by
  have ia := mem_of_mem_nhds ha
  constructor
  · exact fun f => from_constant a (fun k => Filter.eventually_of_mem ha fun t ht => f t ht a ia k)
  intro alg s hs t ht k
  have e := (m.all k).eqOn_of_preconnected_of_eventuallyEq
    (analyticOnNhd_const (v := moment p k a)) hc ia
    ((fixed_near ha ok m h alg).mono fun _ r => r k)
  exact (e hs).trans (e ht).symm

end Unified.SpectralTest
