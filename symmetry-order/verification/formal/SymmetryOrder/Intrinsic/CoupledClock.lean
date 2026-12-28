import SymmetryOrder.Intrinsic.Squashed

noncomputable section

open Real Set MeasureTheory

namespace SymmetryOrder.Intrinsic.Squashed

open Directional Directional.Berger Directional.Berger.Matter
open Directional.Axes (Six)
open Prediction.Classical

/-!
# Nonlinear records in the coupled Einstein–Maxwell–dust system

Apply the propagation result for the polynomial frame system to
actual statistical preparations. The readout uses no torus foliation.
-/

variable {Ω : Type*} [MeasurableSpace Ω] [StandardBorelSpace Ω] {J : Set ℝ}
    (M : Laboratory Ω J) (p q : Measure Ω) [IsProbabilityMeasure p] [IsProbabilityMeasure q]
    (s t : J) (H c : Six ℝ)

def ref :=
  gain (M.sample.view.instrument p q s) H c

def displayed (G k : ℝ) (x : Ω) :=
  let v := M.path x
  size (v.a t) (v.b t) * screen (M.sample.view.instrument p q t)
    G k (ref M p q s H c) (spatial (v.a t) (v.b t)) (rates (v.U t) (v.V t))

theorem constant :
    ref M p q s H c = (Rate.observe (state p) (state q)).I :=
  M.sample.view.history p q s (setting H) c

theorem signal (ne : p ≠ q) :
    0 < ref M p q s H c ∧ ∀ K d, gain (M.sample.view.instrument p q t) K d = ref M p q s H c :=
  ⟨M.sample.view.positive p q s (setting H) c ne,fun K d =>
    (M.sample.view.history p q t (setting K) d).trans (constant M p q s H c).symm⟩

theorem measured (ne : p ≠ q) (G : ℝ) {k : ℝ} (hk : 0 ≤ k) (x : Ω) :
    let v := M.path x
    displayed M p q s t H c G k x = value G k (v.a t) (v.b t) (v.U t) (v.V t) ∧
    displayed M p q s t H c G k x =
      spatialLaw G k (2*π^2) (M.N t) (v.a t) (v.a t) (v.b t)
        (deriv v.a t) (deriv v.a t) (deriv v.b t) (spatial (v.a t) (v.b t)) ∧
    2*first (v.a t) (v.b t) (v.U t) (v.V t) + last (v.a t) (v.b t) (v.U t) =
      M.Λ + M.L x t + v.light t := by
  dsimp only
  obtain ⟨a,b⟩ := signal M p q s t H c ne
  have h := (Path.reduce.mp (M.field x t t.property)).1
  rw [displayed,decode _ a b _ hk,from_scale h,M.infer_dust x t t.property]
  exact ⟨amount_eq _ _ _ _ _ _,amount_eq _ _ _ _ _ _,constraint _ _ _⟩

theorem unchanged (ne : p ≠ q) (G : ℝ) {k : ℝ} (hk : 0 ≤ k) (x : Ω)
    {a b : ℝ} (fixed : ∀ t ∈ J, (M.path x).a t = a ∧ (M.path x).b t = b) :
    displayed M p q s t H c G k x = value G k a b 0 0 := by
  obtain ⟨u,v⟩ := M.rest fixed t
  obtain ⟨y,z⟩ := fixed t t.property
  rw [(measured M p q s t H c ne G hk x).1,y,z,u,v]

end SymmetryOrder.Intrinsic.Squashed
