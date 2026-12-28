import SymmetryOrder.Reaction.Backwards

noncomputable section

open Set Real MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Reaction.Coherent

open Prediction Rate Rate.Tomography Intrinsic Intrinsic.Operator
open Directional.Axes (Six)

/-!
# Four gains on a full joint slice

Each receiver can synthesize the exact joint score. The stress
observable can be different at every visit. Only the resulting
local value needs to be measurable for the aggregate identity.
-/

variable {A : Type*} [CStarAlgebra A] {U : A} {X Y V : Type*}

def net (D : A) (k : ℝ) (B : Six (selfAdjoint A)) :=
  wrap D ⟨Series.root (load k B),IsSelfAdjoint.cfc⟩ -
    k • (⟨star D*D,IsSelfAdjoint.star_mul_self D⟩ : selfAdjoint A)

theorem expect (ω : State A) (D : A) (k G : ℝ) (B : Six (selfAdjoint A)) :
    ω.ev (net D k B : A)/(8*π*G) = localMass ω D G k B := by
  change ω.ev (star D * Series.root (load k B) * D - k • (star D * D)) / _ = _
  rw [map_sub,scale_sa ω (IsSelfAdjoint.star_mul_self D)]
  rfl

variable (u : U ∈ unitary A) (p q ω : State A)

def localRead (D : A) (k G i : ℝ) (B : Six (selfAdjoint A)) (T : selfAdjoint A) :=
  Joint.read (restrictState ω (channel u)) (compare u p q)
    (carry U (net D k B)) T i / (8*π*G)

theorem value (D : A) (k G : ℝ) (B : Six (selfAdjoint A)) (T : selfAdjoint A)
    {i : ℝ} (hi : 0 < i) (r : i = (observe p q).I) :
    localRead u p q ω D k G i B T = localMass ω D G k B := by
  rw [localRead,Joint.read,Joint.transfer _ _ _ hi (r.trans (index u p q).symm)]
  change ω.ev ((Test.lift (channel u) (carry U (net D k B)) : selfAdjoint A) : A) / _ = _
  rw [recovery,expect]

variable [MeasurableSpace X] [MeasurableSpace Y] (R : Geometry A X V)

def panel (t G k : ℝ) (x : X) :=
  ENNReal.ofReal (localMass ω (R.volume t x) G k (R.field t x))

def integrate (t G k i : ℝ) (d : Register Y) (v : Y → X) (T : Y → selfAdjoint A) :=
  d (fun y => ENNReal.ofReal (localRead u p q ω (R.volume t (v y)) k G i
    (R.field t (v y)) (T y)))

theorem receive {t k G i : ℝ} (hi : 0 < i) (r : i = (observe p q).I)
    {μ : Measure X} {ν : Measure Y} {v : Y → X} {d : Register Y}
    (m : Measurable (panel ω R t G k)) (w : Measurable v) (c : covers ν v μ)
    (l : Cells ν d) (T : Y → selfAdjoint A) :
    integrate u p q ω R t G k i d v T = R.total μ G k ω t := by
  have e : (fun y => ENNReal.ofReal (localRead u p q ω (R.volume t (v y)) k G i
      (R.field t (v y)) (T y))) = panel ω R t G k ∘ v := by
    funext y
    rw [value _ _ _ _ _ _ _ _ _ hi r]
    rfl
  rw [integrate,e]
  exact scan w c l m

end SymmetryOrder.Reaction.Coherent
