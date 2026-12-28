import SymmetryOrder.Reaction.Mixture
import SymmetryOrder.Reaction.Power

noncomputable section

open Real Set Topology Filter

namespace SymmetryOrder.Reaction.Cell.Ensemble

/-!
# The ambiguity affects the calibrated energy distribution itself

Use 8πG = 1 and zero shift. The first derivative of the ensemble
mean agrees. The second moment of the slopes need not agree.
-/

def G := 1/(8*π)
def cost (x : Phase) := energy G 0 x.1 x.2.1
def speed (d : ℝ) := -(4+d)*√5

theorem constants : 8*π*G = 1 ∧ √((0+3)^2+36/5) = 9/√5 := by
  have h : (0+3:ℝ)^2+36/5 = 9^2/5 := by norm_num
  rw [h,sqrt_div (sq_nonneg _),sqrt_sq (by norm_num)]
  exact ⟨by unfold G; field_simp,rfl⟩

theorem compatible (d z : ℝ) :
    cost (init d z) = 9/√5 ∧
    rate G 0 (init d z).1 (init d z).2.1 (field Twin.D (init d z)).2.1
      (pressure Twin.D (init d z).1 (init d z).2.2) = speed d := by
  have i : pair (init d z).2.1 = 3 := by norm_num [init,pair]
  have j : excess (init d z).2.1 = 36/5 := (Twin.coincidence true).2.2.2.1
  have v : volume (init d z).1 = 1 := by norm_num [volume,init,invVol]
  have r : cost (init d z) = 9/√5 := by
    rw [cost,directional,Intrinsic.charge,Intrinsic.response,i,j,abs_of_pos (by norm_num),
      constants.2,constants.1,v,sub_zero,div_one,one_mul]
  refine ⟨r,?_⟩
  have a := initial d z
  rw [rate,show energy G 0 (init d z).1 (init d z).2.1 = _ from r,forceRate,
    a.2.1,a.2.2.1,i,j,constants.1,constants.2,v]
  simp only [init,power,theta,pair,change,products,drift,inner3,speed]
  have q : 0 < √5 := by positivity
  field_simp
  ring_nf
  rw [sq_sqrt (by norm_num : (0:ℝ) ≤ 5)]
  ring

theorem progression {J : Set ℝ} (F : Family Twin.D J Bool) (h : (0:ℝ) ∈ J)
    {d z : ℝ} {i : Bool} (e : F.path i 0 = init d z) :
    cost (F.path i 0) = 9/√5 ∧ HasDerivAt (fun s => cost (F.path i s)) (speed d) 0 := by
  have x := F.derivative i h
  have p : 0 < pair (F.path i 0).2.1 := by rw [e]; norm_num [pair,init]
  have t := energyD x (F.admissible i _ h) p (le_refl 0) G
  rw [e,(compatible d z).2] at t
  exact ⟨e.symm ▸ (compatible d z).1,t⟩

def statistic (f : ℝ → Phase) (t : ℝ) :=
  (t⁻¹ * (cost (f t) - 9/√5) + 4*√5)^2

theorem approach {J : Set ℝ} (F : Family Twin.D J Bool) (h : (0:ℝ) ∈ J)
    {d z : ℝ} {i : Bool} (e : F.path i 0 = init d z) :
    Tendsto (statistic (F.path i)) (𝓝[≠] (0:ℝ)) (𝓝 (5*d^2)) := by
  obtain ⟨c,v⟩ := progression F h e
  have w := ((v.tendsto_slope_zero).add_const (4*√5)).pow 2
  have b : (speed d + 4*√5)^2 = 5*d^2 := by
    rw [show speed d+4*√5 = -√5*d by unfold speed; ring,mul_pow,neg_sq,
      sq_sqrt (by norm_num : (0:ℝ) ≤ 5)]
  simpa only [statistic,c,smul_eq_mul,zero_add,b] using w

end SymmetryOrder.Reaction.Cell.Ensemble
