import SymmetryOrder.Reaction.Universe

noncomputable section

open Real

namespace SymmetryOrder.Reaction.Closed

/-!
# A local qubit total that changes under gravitational feedback

The two states solve the same constitutive equations. The geometries
can be distinguished already at time zero by their expansion speeds.
-/

def reach := √(2*π/V)
def q := √7/4

theorem qpos : 0 < q := by unfold q; positivity

theorem ends : 0 < reach ∧ V*(reach^2/2) = π := by
  have n := vol
  have g : 0 < 2*π/V := by positivity
  rw [reach,sq_sqrt g.le]
  exact ⟨by positivity,by field_simp⟩

theorem still : onShell 1 0 := by norm_num [onShell]

theorem moving : onShell q (1/2) := by
  norm_num [onShell,q,div_pow,Real.sq_sqrt]

def localTrial (A t : ℝ) :=
  Rate.observe (Pauli.prepare _ (amplitude A 0 1 t still).le)
    (Pauli.prepare _ (amplitude A (1/2) q t moving).le)

theorem localValue (A t : ℝ) :
    (localTrial A t).I = (1-q*cos (V*(t^2/2)))/4 := by
  have e : inner3 (state A 0 1 t) (state A (1/2) q t) = q*cos (V*(t^2/2)) := by
    rw [show V*(t^2/2) = phase A (1/2) t-phase A 0 t by unfold phase; ring,cos_sub]
    unfold inner3 state circle
    dsimp
    ring
  exact (Pauli.pure (amplitude _ _ _ _ still) (amplitude _ _ _ _ moving)).trans
    (by rw [e])

theorem feedback (A : ℝ) :
    (localTrial A 0).I = (1-q)/4 ∧
    (localTrial A reach).I = (1+q)/4 ∧ (localTrial A 0).I < (localTrial A reach).I := by
  rw [localValue,localValue,ends.2]
  simp
  linarith [qpos]

theorem nonconservation (A : ℝ) (S T : Sample) (a b c d u w : ℝ) :
    total (localTrial A 0) S a b c < total (localTrial A reach) T d u w := by
  rw [sum,sum]
  exact (feedback A).2.2

theorem in_domain {A t : ℝ} (p : 0 < A) (ht : 0 ≤ t) :
    0 < length A 0 t ∧ 0 < length A (1/2) t := by
  unfold length
  constructor <;> linarith

theorem coexist {A G k : ℝ} (p : 0 < A) (g : 8*π*G = 1) (hk : 0 ≤ k)
    (t : ℝ) (ht : 0 ≤ t) (s b : ℝ) :
    read A still G k s t b = 3*V*A ∧
    read A moving G k s t b = (15/4)*V*(A+t/2) ∧
    deriv (state A 0 1) t ≠ 0 ∧ deriv (state A (1/2) q) t ≠ 0 ∧
    (trial A still t).I = 1/2 ∧ (trial A moving t).I = 7/32 := by
  obtain ⟨h,l⟩ := in_domain p ht
  rw [(energy still one_ne_zero h hk g _ _).2.1,(energy moving qpos.ne' l hk g _ _).2.1,
    info,info]
  refine ⟨?_,?_,(active h still one_ne_zero).1,(active l moving qpos.ne').1,?_,?_⟩
  · simp [length]
  · unfold length
    ring
  · norm_num
  · norm_num [q,div_pow,Real.sq_sqrt]

end SymmetryOrder.Reaction.Closed
