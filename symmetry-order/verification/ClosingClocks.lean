import ReferenceMotion

/-!
# A limit on continuous history tests

Two path labels remain distinct at all finite times and converge to
the same stationary phase. The three reference channels resolve them
even then at every finite time. This forces a loss of uniform stability
when the reference phases approach an excluded degeneracy.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

namespace Closing

def arm (r : ℝ) : Port := ⟨fun _ => 1/2,fun _ => 1/2,fun _ => r⟩

theorem read (r t z : ℝ) : (arm r).read t z = 1/2+r*sin z := by
  rw [Port.phase]
  simp only [arm]
  ring

def drive : Drive where
  left := arm (1/4)
  right := arm (-(1/4))
  supply t z := by rw [read,read]; ring
  lit t z := by
    rw [read,read]
    constructor <;> linarith [sin_le_one z,neg_one_le_sin z]

theorem speed (t z : ℝ) : drive.v t z = sin z/2 := by
  rw [Drive.v]
  change (arm _).read t z-(arm _).read t z = _
  rw [read,read]
  ring

def fixed (z : ℝ) : Moving.Path where
  a _ := z
  u _ := 0
  motion t := hasDerivAt_const t z
  slow _ := by norm_num

theorem rest (z : ℝ) (h : sin z = 0) : drive.operates (fixed z) := by
  apply (drive.equation _).mpr
  intro t
  rw [speed]
  simp [fixed,h]

def phase (k t : ℝ) := 2*arctan (k*exp (t/2))

theorem flow (k t : ℝ) : HasDerivAt (phase k) (drive.v t (phase k t)) t := by
  have a := (((hasDerivAt_id' t).div_const 2).exp).const_mul k
  have b := (hasDerivAt_arctan _).comp t a
  rw [speed]
  convert b.const_mul 2 using 1
  simp only [phase,sin_two_mul,sin_arctan,cos_arctan]
  have h : 0 < 1+(k*exp (t/2))^2 := by positivity
  have c := sqrt_pos.mpr h
  field_simp
  rw [sq_sqrt (by positivity)]

def path (k : ℝ) : Moving.Path where
  a := phase k
  u t := drive.v t (phase k t)
  motion := flow k
  slow _ := drive.light _ _

theorem operates (k : ℝ) : drive.operates (path k) :=
  (drive.equation _).mpr (fun _ => rfl)

theorem initial (k : ℝ) : (path k).a 0 = 2*arctan k := by
  simp [path,phase]

theorem separate {i j : ℝ} (h : i ≠ j) : path i ≠ path j := by
  intro e
  have u := congrArg (fun x : Moving.Path => x.a 0) e
  simp only [initial] at u
  exact h (arctan_strictMono.injective (by linarith))

theorem approaching {k : ℝ} (h : 0 < k) : Tendsto (path k).a atTop (𝓝 π) := by
  have e : Tendsto (fun t : ℝ => t/2) atTop atTop := tendsto_id.atTop_div_const (by norm_num)
  have f : Tendsto (fun t : ℝ => k*exp (t/2)) atTop atTop :=
    (tendsto_exp_atTop.comp e).const_mul_atTop h
  have a : Tendsto arctan atTop (𝓝 (π/2)) := tendsto_arctan_atTop.mono_right nhdsWithin_le_nhds
  simpa only [Function.comp_def,mul_div_cancel₀ _ (two_ne_zero : (2:ℝ) ≠ 0)] using
    (a.comp f).const_mul 2

theorem closer (f : ℝ × ℝ → ℝ) (hf : ContinuousAt f (π,π)) :
    Tendsto (fun t => f ((path 1).a t,(path 2).a t)) atTop (𝓝 (f (π,π))) :=
  hf.tendsto.comp ((approaching (k := 1) one_pos).prodMk_nhds
    (approaching (k := 2) (by norm_num)))

theorem obstruction (f : ℝ × ℝ → ℝ) (hf : ContinuousAt f (π,π)) (z : f (π,π) = 0)
    (e : ∀ t : ℝ, f ((path 1).a t,(path 2).a t) = f ((path 1).a 0,(path 2).a 0)) :
    f ((path 1).a 0,(path 2).a 0) = 0 := by
  have a := closer f hf
  simp only [e,z] at a
  exact tendsto_nhds_unique tendsto_const_nhds a

def references : Standards drive where
  A := fixed 0
  B := fixed π
  C := path 1
  left := rest _ sin_zero
  right := rest _ sin_pi
  center := operates _
  ab := by
    change chord 0 π ≠ 0
    norm_num [chord,neg_div,sin_neg,sin_pi_div_two]
  ac := by
    change chord 0 ((path 1).a 0) ≠ 0
    rw [initial,arctan_one,chord,show (0-2*(π/4))/2 = -(π/4) by ring,
      sin_neg,sin_pi_div_four]
    exact neg_ne_zero.mpr (by positivity)
  bc := by
    change chord π ((path 1).a 0) ≠ 0
    rw [initial,arctan_one,chord,show (π-2*(π/4))/2 = π/4 by ring,sin_pi_div_four]
    positivity

theorem comparison (s t : ℝ) :
    0 < references.contrast (path 1) (path 2) s ∧
    references.contrast (path 1) (path 2) s =
      references.contrast (path 1) (path 2) t :=
  ⟨(references.detectable (operates 1) (operates 2) s).mpr
    (separate (by norm_num : (1:ℝ) ≠ 2)),
    references.conserved (operates 1) (operates 2) s t⟩

/-- There is no uniform small-distance response over this experiment.
Continuity for each fixed, nondegenerate frame is retained. -/
theorem instability :
    ∃ ε > 0, ∀ δ > 0, ∃ t : ℝ, |(path 1).a t - (path 2).a t| < δ ∧
      ε ≤ (references.frame t).read ((path 1).a t) ((path 2).a t) := by
  refine ⟨_,(comparison 0 0).1,?_⟩
  intro δ d
  have p := approaching (k := 1) one_pos
  have q := approaching (k := 2) (by norm_num)
  have a := (p.sub q).abs
  rw [sub_self,abs_zero] at a
  obtain ⟨t,b⟩ := (a.eventually (gt_mem_nhds d)).exists
  exact ⟨t,b,(comparison 0 t).2.le⟩

end Closing

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Closing.read
#print axioms SymmetryOrder.Controller.Calibration.Closing.speed
#print axioms SymmetryOrder.Controller.Calibration.Closing.rest
#print axioms SymmetryOrder.Controller.Calibration.Closing.flow
#print axioms SymmetryOrder.Controller.Calibration.Closing.operates
#print axioms SymmetryOrder.Controller.Calibration.Closing.initial
#print axioms SymmetryOrder.Controller.Calibration.Closing.separate
#print axioms SymmetryOrder.Controller.Calibration.Closing.approaching
#print axioms SymmetryOrder.Controller.Calibration.Closing.closer
#print axioms SymmetryOrder.Controller.Calibration.Closing.obstruction
#print axioms SymmetryOrder.Controller.Calibration.Closing.comparison
#print axioms SymmetryOrder.Controller.Calibration.Closing.instability
