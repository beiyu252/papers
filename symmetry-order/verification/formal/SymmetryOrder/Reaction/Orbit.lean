import SymmetryOrder.Reaction.Latitude

noncomputable section

open Set Real

namespace SymmetryOrder.Reaction.Closed

/-!
# A round history with no trajectory prescribed

Only the normal Einstein constraint is imposed on geometry. There
is no pressure equation, coasting ansatz or energy law in these data.
-/

structure Orbit (J : Set ℝ) where
  scale : ℝ → ℝ
  speed : ℝ → ℝ
  spin : ℝ → Tri
  port : ℝ → Tri
  region : IsOpen J
  interval : IsPreconnected J
  positive : ∀ t ∈ J, 0 < scale t
  kinematics : ∀ t ∈ J, HasDerivAt scale (speed t) t
  dynamics : ∀ t ∈ J, HasDerivAt spin (turn (K (scale t)).v (spin t) + port t) t
  isolated : Flow.closed J port
  prepared : ∃ s ∈ J, ball (spin s)
  normal : ∀ t ∈ J, 3*(1+(speed t)^2)/(scale t)^2 = (rho (scale t)).mean (spin t)

namespace Orbit

variable {J : Set ℝ} (F : Orbit J) {s t : ℝ}

theorem driven (ht : t ∈ J) :
    HasDerivAt F.spin (turn (0,0,V*F.scale t) (F.spin t)) t := by
  simpa only [F.isolated t ht,add_zero] using F.dynamics t ht

theorem size (hs : s ∈ J) (ht : t ∈ J) : norm2 (F.spin s) = norm2 (F.spin t) :=
  Flow.steady F.region F.interval (fun _ h => isometric (F.driven h)) hs ht

theorem legal (ht : t ∈ J) : ball (F.spin t) := by
  obtain ⟨u,hu,p⟩ := F.prepared
  rw [ball,← F.size hu ht]
  exact p

def assay (t : ℝ) (ht : t ∈ J) : Sample :=
  let a := F.scale t
  let h := F.speed t/a
  ⟨Intrinsic.diagonal (1/a^2) (1/a^2) (1/a^2),Intrinsic.diagonal h h h,
    rho a,F.spin t,F.legal ht⟩

def index (t : ℝ) (ht : t ∈ J) (a l b : ℝ) :=
  total (contrast (F.spin t) (F.legal ht)) (F.assay t ht) a l b

theorem so (hs : s ∈ J) (ht : t ∈ J) (a l b d m w : ℝ) :
    F.index s hs a l b = F.index t ht d m w := by
  rw [index,index,sum,sum]
  exact Pauli.common (k := fun x => (0,0,V*F.scale x))
    (r := F.spin) (s := fun x => mirror (F.spin x)) F.region F.interval hs ht
    (fun _ h => F.driven h) (fun _ h => second_solution (F.driven h)) _ _ _ _

theorem sign (ht : t ∈ J) : (F.spin t).2.2 = 3*(F.speed t)^2 :=
  (required (F.positive t ht) (F.spin t) (v := F.speed t)).mp
    (by rw [contraction]; exact F.normal t ht)

theorem source_test (ht : t ∈ J) (a l b : ℝ) :
    norm2 (F.spin t) - 2*F.index t ht a l b = (3*(F.speed t)^2)^2 := by
  rw [index,sum,mixed,sq_components,← F.sign ht]
  ring

theorem longitudinal (hs : s ∈ J) (ht : t ∈ J) (a l b : ℝ) :
    √(norm2 (F.spin s)-2*F.index s hs a l b) = 3*(F.speed t)^2 := by
  rw [F.size hs ht,F.so hs ht a l b 0 1 0,F.source_test ht,Real.sqrt_sq (by positivity)]

theorem noise (hs : s ∈ J) (ht : t ∈ J) (a l b : ℝ) :
    (F.scale t)^4 * (F.assay t ht).arm.dispersion (F.spin t) =
      1-norm2 (F.spin s)+2*F.index s hs a l b := by
  have p := F.positive _ ht
  rw [F.size hs ht,F.so hs ht a l b 0 1 0,
    show 1-norm2 (F.spin t)+2*F.index t ht 0 1 0 =
      1-(norm2 (F.spin t)-2*F.index t ht 0 1 0) by ring,F.source_test ht,← F.sign ht]
  simp [assay,rho,axis,Meter.dispersion,inner3,norm2]
  field_simp

end Orbit
end SymmetryOrder.Reaction.Closed
