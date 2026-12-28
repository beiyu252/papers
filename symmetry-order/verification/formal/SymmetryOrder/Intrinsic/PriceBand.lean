import SymmetryOrder.Intrinsic.PhysicalBox

noncomputable section

open Set Real

namespace SymmetryOrder.Intrinsic.Star.Box

/-!
# A sharp error bar for two independent calibrated intervals

The midpoint minimizes maximum absolute mass error. Each endpoint
of the claimed band is an actual vacuum experiment, with a regular
centre inside its source. No uniform prior over stars is used.
-/

structure Window where
  p : ℝ
  P : ℝ
  d : ℝ
  D : ℝ
  hp : 0 < p
  pc : p ≤ P
  safe : 2*P ≤ d
  dc : d ≤ D

variable (W : Window)

def fits (B : Body) (r : ℝ) :=
  ∃ u ∈ Icc W.p W.P, ∃ v ∈ Icc W.d W.D, test B r u v

def low (G : ℝ) := predict G W.p W.D
def high (G : ℝ) := predict G W.P W.d

theorem ends (G : ℝ) :
    (∃ B r, fits W B r ∧ B.mass G = low W G) ∧
    (∃ B r, fits W B r ∧ B.mass G = high W G) := by
  have a := W.pc
  have b := W.dc
  have c := W.safe
  obtain ⟨B,r,h⟩ := realizes W.hp (show 2*W.p ≤ W.D by linarith)
  obtain ⟨C,t,k⟩ := realizes (W.hp.trans_le a) c
  exact ⟨⟨B,r,⟨W.p,left_mem_Icc.mpr a,W.D,right_mem_Icc.mpr b,h⟩,price G h⟩,
    C,t,⟨W.P,right_mem_Icc.mpr a,W.d,left_mem_Icc.mpr b,k⟩,price G k⟩

variable {G : ℝ} (g : 0 < G)
include g

theorem interval {B : Body} {r : ℝ} (t : fits W B r) :
    B.mass G ∈ Icc (low W G) (high W G) := by
  obtain ⟨u,⟨l,b⟩,v,⟨y,z⟩,a⟩ := t
  have h : 0 < W.d := by linarith [W.hp,W.pc,W.safe]
  rw [price G a]
  exact ⟨order g W.hp l (h.trans_le y) z,order g (W.hp.trans_le l) b h y⟩

def center (G : ℝ) := (low W G + high W G)/2
def error (G : ℝ) := (high W G - low W G)/2

theorem minimax :
    (∀ B r, fits W B r → |B.mass G-center W G| ≤ error W G) ∧
    ∀ m e, (∀ B r, fits W B r → |B.mass G-m| ≤ e) →
      error W G ≤ e ∧ (e = error W G → m = center W G) := by
  constructor
  · intro B r h
    obtain ⟨a,b⟩ := interval W g h
    unfold center error
    exact abs_le.mpr ⟨by linarith,by linarith⟩
  intro m e u
  obtain ⟨⟨B,r,h,k⟩,⟨C,s,d,f⟩⟩ := ends W G
  have l := (abs_le.mp (u B r h)).1
  have w := (abs_le.mp (u C s d)).2
  unfold error center
  exact ⟨by linarith,fun _ => by linarith⟩

end SymmetryOrder.Intrinsic.Star.Box
