import SymmetryOrder.Gravity.RealizedData

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-!
# Both sides of the finite-positive characterization

The three examples below are instantiations of the *same* field-data
structure and use no extra variables in the conservation law.
-/

namespace Standards.Lab
variable (D : Lab)

theorem regular_body (L : ℝ) : ContinuousOn (D.body L).u (Ici 0) := by
  intro x hx
  rcases (show 0 ≤ x from hx).eq_or_lt with h|h
  · subst x
    have hn : (D.body L).u =ᶠ[𝓝 (0:ℝ)] (fun _ => (0:ℝ)) := by
      filter_upwards [gt_mem_nhds (pow_pos (D.inner_pos L) 3)] with t ht
      change D.G*D.m L t / radius t = 0
      rw [D.inside ht.le,mul_zero,zero_div]
    exact (continuousAt_const.congr_of_eventuallyEq hn).continuousWithinAt
  · exact (continuousWithinAt_const.mul ((D.body L).cm x hx)).div
      radius_cont.continuousWithinAt (radius_pos h).ne'

def specimen (L : ℝ) := (D.body L).data (D.regular_body L)

lemma specimen_mass (L : ℝ) : (D.specimen L).massEnergy = ENNReal.ofReal D.M :=
  ((D.body L).data_energy _).trans (D.body_mass L)

theorem positive_finite_case (L : ℝ) :
    History.physical (fun _ : ℝ => D.specimen L) D.M := by
  let e := fun _ : ℝ => D.specimen L
  have law : History.law e 0 := fun _ _ _ => rfl
  have hf : Cluster.tailBound (e 0).reading := by
    rw [← History.finite_iff,show e 0 = D.specimen L from rfl,D.specimen_mass]
    exact ENNReal.ofReal_ne_top
  have hp : ∃ s > 0, (e 0).reading s ≠ 0 := by
    rw [← History.present_iff,show e 0 = D.specimen L from rfl,D.specimen_mass]
    exact ENNReal.ofReal_pos.mpr D.mass
  obtain ⟨M,hM,_⟩ := History.unique_finite_positive e 0 law hf hp
  have he := (hM.2 0).1.symm.trans (D.specimen_mass L)
  have he' : M = D.M := by
    simpa [ENNReal.toReal_ofReal hM.1.le,ENNReal.toReal_ofReal D.mass.le] using
      congrArg ENNReal.toReal he
  exact he' ▸ hM

end Standards.Lab

namespace Vacuum

def empty : Cluster 1 where
  grav := zero_lt_one
  m := fun _ => 0
  p := fun _ => 0
  center := rfl
  cm := continuousOn_const
  cp := continuousOn_const
  deriv := fun _ _ => hasDerivAt_const _ _
  density := fun _ _ => le_rfl
  weak := fun _ _ => by norm_num

lemma regular : ContinuousOn empty.u (Ici 0) := by
  unfold Cluster.u
  simp [empty,continuousOn_const]

def space := empty.data regular

theorem zero_case :
    History.law (fun _ : ℝ => space) 0 ∧ (∀ s, space.reading s = 0) ∧
    space.massEnergy = 0 ∧ Cluster.tailBound space.reading ∧
    ¬ ∃! M, History.physical (fun _ : ℝ => space) M := by
  have he : space.massEnergy = 0 := by
    rw [space,Cluster.data_energy]
    simp [Cluster.energy,empty]
  refine ⟨fun _ _ _ => rfl,?_,he,?_,?_⟩
  · intro s
    rw [space,Cluster.data_total]
    simp [Cluster.total,Cluster.DS,Cluster.DO,Cluster.A,Cluster.B,empty,integralPlus,phi]
  · apply (History.finite_iff (fun _ : ℝ => space) 0).mp
    exact he ▸ ENNReal.zero_ne_top
  · rintro ⟨M,hM,_⟩
    exact (ENNReal.ofReal_pos.mpr hM.1).ne (he.symm.trans (hM.2 0).1)

end Vacuum

namespace LogStar

def universeData := star.data regular

theorem infinite_case :
    History.law (fun _ : ℝ => universeData) 0 ∧
    0 < logIntegral (universeData.spatial.symmetry universeData.J) ∧
    logIntegral (universeData.spatial.symmetry universeData.J) ≠ ∞ ∧
    0 < logIntegral (universeData.spatial.order universeData.J) ∧
    logIntegral (universeData.spatial.order universeData.J) ≠ ∞ ∧
    universeData.massEnergy = ∞ ∧
    (∃ s > 0, universeData.reading s ≠ 0) ∧
    ¬ Cluster.tailBound universeData.reading ∧
    ¬ ∃! M, History.physical (fun _ : ℝ => universeData) M := by
  have h := star.data_channels regular
  have he : universeData.massEnergy = ∞ := (star.data_energy regular).trans infinite_energy
  have h1 : universeData.spatial.symmetry universeData.J = star.DS := h.1
  have h2 : universeData.spatial.order universeData.J = star.DO := h.2
  rw [h1,h2]
  obtain ⟨a,b,c,d,_⟩ := finite_information_infinite_energy
  refine ⟨fun _ _ _ => rfl,a,b,c,d,he,?_,?_,?_⟩
  · exact (History.present_iff (fun _ : ℝ => universeData) 0).mp (by
      rw [he]
      exact ENNReal.zero_lt_top)
  · exact fun ht => (History.finite_iff (fun _ : ℝ => universeData) 0).mpr ht he
  · rintro ⟨M,hM,_⟩
    exact ENNReal.ofReal_ne_top ((hM.2 0).1.symm.trans he)

end LogStar

end Radial

end SymmetryOrder

end
