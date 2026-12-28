import SymmetryOrder.Reaction.Axial

noncomputable section

open Real

namespace SymmetryOrder.Reaction.Material

/-!
# Incompressible spin-bearing material

The pressure is the reaction multiplier for fixed proper volume
per constituent. The multiplier gives no energy at the constraint.
The model imposes neither stationarity nor a total energy law.
-/

structure Medium where
  n : ℝ
  μ : ℝ
  u : ℝ
  z : ℝ
  number : 0 < n
  scale : 0 < μ
  legal : u^2 + z^2 ≤ 1

namespace Medium

variable (D : Medium)

def atom := axis (2*D.μ) D.μ
def live (τ : ℝ) := circle D.u D.z (2*D.μ*τ)
def device := axis (2*D.n*D.μ) (D.n*D.μ)
def density := D.n*D.μ*(2+D.z)

theorem positive : 0 < D.density := by
  have h : 0 < 2+D.z := by nlinarith [D.legal,sq_nonneg D.u]
  exact mul_pos (mul_pos D.number D.scale) h

theorem allowed (τ : ℝ) : ball (D.live τ) := by
  rw [ball,live,spin_size]
  exact D.legal

theorem evolution {T : ℝ → ℝ} {t N : ℝ} (h : HasDerivAt T N t) :
    HasDerivAt (fun s => D.live (T s))
      (turn (0,0,D.μ*N) (D.live (T t))) t := by
  refine precess _ _ ?_
  rw [← mul_assoc]
  exact h.const_mul (2*D.μ)

theorem active {T : ℝ → ℝ} {t N : ℝ} (h : HasDerivAt T N t)
    (p : 0 < N) (a : D.u ≠ 0) :
    deriv (fun s => D.live (T s)) t ≠ 0 ∧
    0 < D.device.dispersion (D.live (T t)) := by
  rw [(D.evolution h).deriv,device,live,spin_noise]
  have q : 0 < 1-D.z^2 := by nlinarith [D.legal,sq_pos_of_ne_zero a]
  exact ⟨spin_changes a (mul_pos D.scale p).ne' _ _,
    mul_pos (sq_pos_of_pos (mul_pos D.number D.scale)) q⟩

def virtual (τ p v : ℝ) := D.atom.mean (D.live τ) - p*(v-1/D.n)

theorem work (τ p : ℝ) :
    D.n*D.virtual τ p (1/D.n) = D.device.mean (D.live τ) ∧
    D.device.mean (D.live τ) = D.density ∧
    HasDerivAt (D.virtual τ p) (-p) (1/D.n) := by
  refine ⟨?_,?_,?_⟩
  · rw [virtual,atom,live,device,spin_mean,spin_mean]
    ring
  · rw [device,live,spin_mean,density]
    ring
  simpa only [mul_one] using
    ((((hasDerivAt_id' (1/D.n)).sub_const (1/D.n)).const_mul p).const_sub
      (D.atom.mean (D.live τ)))

def test (τ : ℝ) := contrast (D.live τ) (D.allowed τ)
def info (τ : ℝ) (S : Sample) (a l b : ℝ) := total (D.test τ) S a l b

theorem index (τ : ℝ) : (D.test τ).I = D.u^2/2 := by
  rw [test,mixed,live,circle]
  dsimp
  linear_combination D.u^2/2 * sin_sq_add_cos_sq (2*D.μ*τ)

theorem kept (τ σ : ℝ) (S T : Sample) (a l b d w v : ℝ) :
    D.info τ S a l b = D.info σ T d w v := by
  rw [info,info,sum,sum,index,index]

def predict (n μ z η i : ℝ) := n*μ*(2+Cell.signBit z*√(η-2*i))

theorem recovered (τ σ : ℝ) (S : Sample) (a l b : ℝ) :
    predict D.n D.μ D.z (norm2 (D.live σ)) (D.info τ S a l b) = D.density := by
  let T := S
  rw [D.kept τ σ S T a l b 0 1 0]
  have y := Cell.signed (r := D.live σ) (p := D.allowed _)
    (show D.info σ T 0 1 0 = (contrast _ (D.allowed σ)).I from sum _ _ _ _ _)
  change Cell.signBit D.z * √(norm2 (D.live σ)-2*D.info σ T 0 1 0) = D.z at y
  rw [predict,y,density]

end Medium
end SymmetryOrder.Reaction.Material
