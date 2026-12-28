import SymmetryOrder.Reaction.Supports

noncomputable section

open Real Set MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Reaction.Support

open Material Intrinsic Intrinsic.Spherical

/-!
# Zero and infinite responses with a nonzero conserved reference

The two geometries have the same local spin and density meter.
The cosmological term in the flat example is kept explicit.
-/

def line (t : ℝ) : Sample :=
  ⟨(cylinder 1 0).spatial,(cylinder 1 0).speeds,D.device,D.live t,D.allowed t⟩

def flatSite (t : ℝ) : Sample := ⟨0,0,D.device,D.live t,D.allowed t⟩

theorem strength (t : ℝ) :
    (line t).stress = 1 ∧ (line t).moment = 5/4 ∧ (line t).trace = 1 ∧
    (line t).shearCost = 4/5 := by
  have a := (line t).variance.1
  have b : (line t).stress = 1 := (source t).1
  have e : (line t).arm.dispersion (line t).r = 1/4 := (source t).2.1
  have f : (line t).B = diagonal (1/(1:ℝ)^2) 0 0 := (field _ _).2.2
  refine ⟨b,by rw [b,e] at a; linarith,?_,?_⟩
  · rw [Sample.trace,f]
    norm_num [trace3,Intrinsic.diagonal]
  rw [Sample.shearCost,f,Intrinsic.diagonal,pairwise]
  norm_num

theorem unchanging (t : ℝ) :
    symmetry (D.test t) (line t) 0 1 0 = 10/81 ∧
    D.info t (line t) 0 1 0 = 1/2 ∧ D.info t (flatSite t) 0 1 0 = 1/2 := by
  obtain ⟨_,a,b,c⟩ := strength t
  have i := (source t).2.2.2.2
  rw [(partition _ _ _ _ _).1,Sample.price,b,c,i,
    show (line t).arm.raw (line t).r 0 = 5/4 from a,
    Medium.info,sum,Medium.info,sum,i]
  norm_num

variable {G k : ℝ} (g : 0 < G) (p : 0 ≤ k)

include g p

theorem whole (s t : ℝ) {d : Register ℝ} (l : Cells volume d) :
    let i := D.info s (line s) 0 1 0
    let y := (send (D.test t) (line t) k 1).read i G k
    0 < y ∧ d (fun _ => ENNReal.ofReal (4*π*y)) = ⊤ := by
  have i : D.info s (line s) 0 1 0 = (D.test t).I :=
    (unchanging s).2.1.trans (source t).2.2.2.2.symm
  have r : 0 < (D.test t).I := by rw [(source t).2.2.2.2]; norm_num
  have f : (line t).B = diagonal (1/(1:ℝ)^2) 0 0 := (field _ _).2.2
  dsimp only
  rw [i,decoder r _ _ p,f]
  have v := cost one_pos g p
  have a := divergent one_pos g p l
  rw [lineCost,one_pow,mul_one] at v
  simp only [lineCost,one_pow,mul_one] at a
  simp only [one_pow]
  exact ⟨pos_of_mul_pos_right v (by positivity : (0:ℝ) ≤ 4*π),a⟩

theorem balanced (s t : ℝ) {X : Type*} [MeasurableSpace X] {μ : Measure X}
    {d : Register X} (l : Cells μ d) :
    let i := D.info s (flatSite s) 0 1 0
    let y := (send (D.test t) (flatSite t) k 1).read i G k
    i = 1/2 ∧ d (fun _ => ENNReal.ofReal y) = 0 := by
  have r : 0 < (D.test t).I := by rw [(source t).2.2.2.2]; norm_num
  dsimp only
  rw [(unchanging s).2.2,← (source t).2.2.2.2,decoder r _ _ p]
  exact ⟨rfl,flat μ l g p⟩

end SymmetryOrder.Reaction.Support
