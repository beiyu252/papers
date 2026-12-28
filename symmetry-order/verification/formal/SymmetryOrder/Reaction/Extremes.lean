import SymmetryOrder.Reaction.Profiles

noncomputable section

open Real Filter Topology Set MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Reaction.Tail

open Intrinsic Intrinsic.Spherical Cloud

/-!
# No radial transport and no external input need not give a finite integral
-/

namespace Profile

variable (P : Profile) {c t x : ℝ} (h : 0 < time c t) (hx : 0 < x)
include h

include hx in
theorem no_flux (G : ℝ) :
    let M := P.model c
    (M.J t x).einstein .T .X = 0 ∧ (M.J t x).einstein .X .T = 0 ∧
    HasDerivAt ((M.track x).value G) 0 t := by
  dsimp only
  rw [P.tensor h hx]
  refine ⟨rfl,rfl,(hasDerivAt_const t (P.mass c G x)).congr_of_eventuallyEq ?_⟩
  filter_upwards [(timeD c t).continuousAt.eventually (lt_mem_nhds h)] with s hs
  exact P.enclosed hs hx G

include hx in
theorem layer (G : ℝ) :
    ((P.model c).slice t).cost ((P.model c).A t) G x = c^2*unit G*P.count x := by
  have d : HasDerivAt (P.mass c G) (c^2*unit G*P.count x) x := by
    convert (((P.derivative _ hx.le).pow 3).const_mul (c^2*2)).div_const (9*G) using 1
    norm_num [count,unit]
    ring
  have a := ((P.model c).slice t).radial (P.spatial h hx) G
  have w : ((P.model c).slice t).value G =ᶠ[𝓝 x] P.mass c G := by
    filter_upwards [lt_mem_nhds hx] with y hy
    exact P.enclosed h hy G
  exact a.unique (d.congr_of_eventuallyEq w)

theorem measurable (G : ℝ) :
    AEStronglyMeasurable (((P.model c).slice t).cost ((P.model c).A t) G) Body.Line.labels := by
  have b : ContinuousOn (fun x => c^2*unit G*P.count x) (Ioi 0) := by
    intro x hx
    have f := (P.derivative _ (mem_Ioi.mp hx).le).continuousAt
    have q := (P.regular _ hx).continuousAt
    exact (continuousAt_const.mul ((f.pow 2).mul q)).continuousWithinAt
  refine (b.aestronglyMeasurable measurableSet_Ioi).congr ?_
  filter_upwards [ae_restrict_mem (μ := MeasureTheory.volume)
    (measurableSet_Ioi (a := (0:ℝ)))] with x hx
  exact (P.layer h hx G).symm

omit h in
def total (c t G : ℝ) :=
  bulk Body.Line.labels (fun x => ENNReal.ofReal (((P.model c).slice t).cost ((P.model c).A t) G x))

theorem test (G : ℝ) (g : 0 < G) : P.total c t G ≠ ⊤ ↔ P.integrable c t G :=
  lintegral_ofReal_ne_top_iff_integrable (P.measurable h G)
    (Body.Line.positive_measure _ (P.active h).1 g)

end Profile

variable {c G t u z : ℝ}

theorem comparison (g : 0 < G) (h : 0 < time c t) (q : u^2+z^2 ≤ 1)
    (e : c = factor z) (a : u ≠ 0) :
    (∀ P : Profile, Tendsto (P.measured q G c t) atTop (𝓝 0) ∧
      Tendsto ((P.model c).R t) atTop atTop ∧
      (∀ x > 0, HasDerivAt (((P.model c).track x).value G) 0 t) ∧
      (P.total c t G ≠ ⊤ ↔ ∃ C, ∀ x > 0, ((P.model c).R t x)^6*P.measured q G c t x ≤ C)) ∧
    thin.total c t G ≠ ⊤ ∧ (thin.model c).energy G t = c^2*2/(9*G) ∧ wide.total c t G = ⊤ := by
  have w : 0 < c := e.symm ▸ (bound q).1
  obtain ⟨f,b⟩ := finite_mass h g
  refine ⟨?_,(thin.test h _ g).2 f,b,Classical.byContradiction fun y => (divergent h w g).2 ((wide.test h _ g).1 y)⟩
  intro P
  have m : P.measured q G c t = P.load q G c t := funext fun x => P.recover q a _ _ _ _
  rw [m]
  exact ⟨P.fades h q e G,P.unbounded _,fun x hx => (P.no_flux h hx G).2.2,
    (P.test h G g).trans (P.iff_weighted h q e g)⟩

end SymmetryOrder.Reaction.Tail
