import SymmetryOrder.Directional.Rows
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order

noncomputable section

open Filter Set Topology
open scoped Interval

namespace SymmetryOrder.Directional.Response

/-!
# Finite local expansions with an absolute coefficient bound
-/

variable {I J : Type*} {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]

def Expansion (z : I → X) (w : ℝ) (v : X) : Prop :=
  ∃ (m : ℕ) (j : Fin m → I) (c : Fin m → ℝ),
    (∑ k, |c k|) ≤ w ∧ v = ∑ k, c k • z (j k)

namespace Expansion

variable {z : I → X} {a b : ℝ} {u v : X}

theorem row (h : Expansion z a v) : Row z a v := by
  obtain ⟨m,j,c,hc,rfl⟩ := h
  exact exact_row j c hc

theorem zero (z : I → X) (h : 0 ≤ a) : Expansion z a 0 :=
  ⟨0,Fin.elim0,Fin.elim0,by simpa,by simp⟩

theorem mono (h : Expansion z a v) (e : a ≤ b) : Expansion z b v := by
  obtain ⟨m,j,c,hc,he⟩ := h
  exact ⟨m,j,c,hc.trans e,he⟩

theorem basis (z : I → X) (i : I) (r : ℝ) : Expansion z |r| (r • z i) :=
  ⟨1,fun _ => i,fun _ => r,by simp,by simp⟩

theorem add (h : Expansion z a u) (e : Expansion z b v) : Expansion z (a+b) (u+v) := by
  obtain ⟨m,j,c,hc,rfl⟩ := h
  obtain ⟨n,k,d,hd,rfl⟩ := e
  refine ⟨m+n,Fin.append j k,Fin.append c d,?_,?_⟩
  · rw [Fin.sum_univ_add]
    simpa only [Fin.append_left,Fin.append_right] using add_le_add hc hd
  rw [Fin.sum_univ_add]
  simp only [Fin.append_left,Fin.append_right]

theorem map (h : Expansion z a v) (T : X →ₗ[ℝ] X) {y : J → X}
    (g : ∀ i, ∃ j, T (z i) = y j) : Expansion y a (T v) := by
  obtain ⟨m,j,c,hc,rfl⟩ := h
  choose f hf using g
  exact ⟨m,fun k => f (j k),c,hc,by simp only [map_sum,map_smul,hf]⟩

end Expansion

end SymmetryOrder.Directional.Response
