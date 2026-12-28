import SymmetryOrder.Reaction.Axial

noncomputable section

open Set Real

namespace SymmetryOrder.Reaction.Cell

/-!
# Quantum part and curvature part of the directional law
-/

def predict (D : Coupling) (y : Tri) (ε n i : ℝ) :=
  (K D y).a + (K D y).v.2.2 * (ε * √(n-2*i))

def inferEnergy (G k : ℝ) (D : Coupling) (y h : Tri) (ε n i : ℝ) :=
  volume y * Intrinsic.charge G k (invVol y*predict D y ε n i) (excess h)

namespace Family

variable {D : Coupling} {J : Set ℝ} {Ω : Type*} [MeasurableSpace Ω]
  (F : Family D J Ω) (axis : axial D) (j : Ω) {s t : ℝ}

include axis

theorem source_recovery (hs : s ∈ J) (ht : t ∈ J) (a l b : ℝ) :
    let i := F.localInfo j s hs a l b
    let ε := F.bit j s
    let n := norm2 (F.spin j s)
    let x := F.path j t
    predict D x.1 ε n i = cell D x.1 x.2.2 := by
  dsimp only
  rw [predict,F.branch axis j hs ht,cell,Meter.mean,axis]
  simp only [inner3,zero_mul,zero_add,spin]

theorem law3 (hs : s ∈ J) (ht : t ∈ J) (a l b G k : ℝ) :
    let i := F.localInfo j s hs a l b
    let ε := F.bit j s
    let n := norm2 (F.spin j s)
    let x := F.path j t
    let y := x.1
    let h := x.2.1
    pair h = invVol y * predict D y ε n i ∧
    energy G k y h = inferEnergy G k D y h ε n i ∧
    energy G k y h =
      Intrinsic.spatialLaw G k 1 1 (1/y.1) (1/y.2.1) (1/y.2.2)
        (h.1/y.1) (h.2.1/y.2.1) (h.2.2/y.2.2) 0 := by
  have v := F.admissible j _ ht
  dsimp only
  unfold inferEnergy
  rw [F.source_recovery axis j hs ht a l b]
  refine ⟨v.2.2,?_,proper G k v.1 _⟩
  rw [directional,v.2.2,density]

omit axis in
theorem work (ht : t ∈ J) :
    let x := F.path j t
    HasDerivAt (fun z => cell D (F.path j z).1 (F.path j z).2.2)
      (-(volume x.1)*inner3 x.2.1 (pressure D x.1 x.2.2)) t := by
  have h := F.derivative j ht
  have d := device_work (D := D) (h := (F.path j t).2.1) (fstD h) (sndD (sndD h))
  have v := npos (F.periods j _ ht)
  convert d using 1
  rw [volume,neg_mul,← mul_neg,← work_pairing,inv_mul_cancel_left₀ v.ne']

end Family

theorem superposed :
    ∃ r s : Tri, ∃ p : ball r, ∃ q : ball s,
      (contrast r p).I = (contrast s q).I ∧ norm2 r = norm2 s ∧
      (axis 2 1).mean r ≠ (axis 2 1).mean s := by
  refine ⟨(1/2,0,1/2),(1/2,0,-1/2),by norm_num [ball,sq_components],
    by norm_num [ball,sq_components],?_⟩
  norm_num [mixed,sq_components,Meter.mean,axis,inner3]

end SymmetryOrder.Reaction.Cell
