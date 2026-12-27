import SymmetryOrder.Directional.SameClock

noncomputable section

open Real Set Filter Topology

namespace SymmetryOrder.Directional.Taub

open Berger

/-!
# One standard Borel population for both regular Taub events

Labels identify physical trajectories by readings at zero.
Every other snapshot is proved injective by the vacuum equations.
-/

def matched {J : Set ℝ} (M : Ensemble Bool J) (r : ℝ) :=
  IsOpen J ∧ (0:ℝ) ∈ J ∧ M.Λ = 0 ∧ (∀ t, M.N t = 1) ∧
  ∀ x, (M.orbit x).snapshot 0 = (1,1,label r x,transverse (label r x))

theorem synchronized {r : ℝ} (hr : r ≠ 0) :
    ∃ (J : Set ℝ) (M : Ensemble Bool J), matched M r := by
  have hn : -1/r ≠ 0 := div_ne_zero (by norm_num) hr
  obtain ⟨v,hv,sv⟩ := calibrated hr
  obtain ⟨w,hw,sw⟩ := calibrated hn
  obtain ⟨l,u,h0,sub⟩ := mem_nhds_iff_exists_Ioo_subset.mp (sv.and sw)
  let J := Ioo l u
  let o := fun x : Bool => if x then w else v
  have snap (x) : (o x).snapshot 0 = (1,1,label r x,transverse (label r x)) := by
    cases x
    · exact hv
    exact hw
  have sol (x) : (o x).Solves (fun _ => 1) 0 J := by
    intro t ht
    cases x
    · exact (sub ht).1
    exact (sub ht).2
  have sep (x y) (all : ∀ t ∈ J, (o x).snapshot t = (o y).snapshot t) : x = y := by
    have a := all 0 h0
    rw [snap,snap] at a
    exact apart hr (congrArg (fun z => z.2.2.1) a)
  let M : Ensemble Bool J :=
    ⟨o,fun _ => 1,0,ordConnected_Ioo,continuousOn_const,sol,sep,
      fun _ _ => measurable_of_countable _⟩
  exact ⟨J,M,isOpen_Ioo,h0,rfl,fun _ => rfl,snap⟩

end SymmetryOrder.Directional.Taub
