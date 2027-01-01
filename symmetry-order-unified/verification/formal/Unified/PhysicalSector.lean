import Unified.TensorTorus
import Unified.InfiniteField
import Unified.TensorTrace
import Unified.RadiationBackground

/-! The two-polarization torus example on a radiation background
has an infinite-dimensional, regular realization. -/
noncomputable section
namespace Unified.Torus
open Set Slab Coherent Radiation

theorem two_polarizations (i : ModeIndex) :
    Module.finrank ℝ (LinearMap.ker (Polarization.constraints
      (i.1.val.1 : ℝ) (i.1.val.2.1 : ℝ) (i.1.val.2.2 : ℝ))) = 2 :=
  Polarization.two_modes (positive_freq i)

theorem regular_infinite :
    ∃ (H : Type) (_ : NormedAddCommGroup H) (_ : InnerProductSpace ℂ H) (_ : CompleteSpace H)
      (F : Modes freq) (G : Family width H), Demonstrates F G ∧
        ¬FiniteDimensional ℂ H ∧
        ∀ (t : ℝ) (x : Phase ModeIndex) (v : H), Continuous fun r : ℝ => readout F G t (r • x) v := by
  obtain ⟨H,n,h,c,F,G,D⟩ := witness
  have inj : Function.Injective ray := by
    intro i j e
    have he : (i:ℤ)+1 = (j:ℤ)+1 := congrArg (fun k : ModeIndex => k.1.val.1) e
    omega
  letI : Infinite ModeIndex := Infinite.of_injective ray inj
  refine ⟨H,n,h,c,F,G,D,unbounded_dimension G width_pos,fun t x v => ?_⟩
  simp only [readout,map_smul]
  exact strong G _ v

end Unified.Torus
