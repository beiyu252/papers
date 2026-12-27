import SymmetryOrder.Directional.VacuumPair

noncomputable section

open Real Set

namespace SymmetryOrder.Directional.Taub

open Berger Hopf

/-!
# No bounded-factor reconstruction from the two scalar invariants

Data include the full function of reference length R and any contrast.
Only the zero offset is used here. The examples are events in two
solutions, not two visits in the same solution.
-/

def input (v : ℝ) :=
  (theta v,fun R : ℝ => Axes.square (Axes.read (K v R)))

theorem collapse {v : ℝ} (hv : v ≠ 0) : input v = input (-1/v) := by
  unfold input
  rw [(pair hv).1]
  congr 1
  funext R
  rw [K,K,(readout _ _).2,(readout _ _).2,(pair hv).1,(pair hv).2,neg_sq]

def Realized (v : ℝ) := Event (length v) (parameter v) v v (transverse v)

theorem no_factor {G B : ℝ} (hg : 0 < G) (hb : 0 < B) (f : (ℝ × (ℝ → ℝ)) → ℝ) :
    ∃ v, Realized v ∧ (E G v > B * f (input v) ∨ f (input v) > B * E G v) := by
  obtain ⟨v,hv,ha,hc,_,_,he⟩ := unbounded hg (B^2)
  by_contra! h
  have hu := (h v ha).1
  have hl := (h (-1/v) hc).2
  rw [collapse hv] at hu
  linarith only [he,hu,mul_le_mul_of_nonneg_left hl hb.le]

theorem anchor_pair (G : ℝ) :
    Event firstL firstM 2 2 (-7/4) ∧
    Event secondL secondM (-1/2) (-1/2) (13/4) ∧
    theta 2 = 3/4 ∧ shear 2 = 5/4 ∧
    Axes.square (Axes.read (K 2 1)) = 29/16 ∧
    energy G 1 1 2 (-7/4) = 4*energy G 1 1 (-1/2) (13/4) := by
  refine ⟨alpha,beta,by norm_num [theta,transverse],by norm_num [shear,transverse],?_,?_⟩
  · rw [K,(readout _ _).2]
    norm_num [theta,shear,transverse]
  rw [regular (initial alpha),regular (initial beta)]
  ring

end SymmetryOrder.Directional.Taub
