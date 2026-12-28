import SymmetryOrder.Reaction.Falloff

noncomputable section

open Real Filter Topology MeasureTheory Set

namespace SymmetryOrder.Reaction.Tail.Profile

open Intrinsic Intrinsic.Spherical Intrinsic.Spherical.Dust Cloud

/-!
# Area scale versus structural decay

The test uses the base symmetry reading and the structural reference.
It is both necessary and sufficient on this solution family.
-/

variable (P : Profile) {G c t u z : ℝ} (h : 0 < time c t)
    (q : u^2+z^2 ≤ 1) (e : c = Cloud.factor z) (g : 0 < G)

def integrable (c t G : ℝ) :=
  IntegrableOn (((P.model c).slice t).cost ((P.model c).A t) G) (Ioi 0)

def measured (q : u^2+z^2 ≤ 1) (G c t x : ℝ) :=
  Rate.squared (u^2/2) (symmetry (Cloud.trial q G t) (P.assay q G c t x) 0 1 0)

theorem recover (a : u ≠ 0) (G c t x : ℝ) :
    P.measured q G c t x = P.load q G c t x := by
  have m : (Cloud.trial q G t).I = u^2/2 :=
    (sum _ (Cloud.location q G t 1) 0 1 0).symm.trans (Cloud.conserved q G t 1 0 1 0)
  have p : 0 < (Cloud.trial q G t).I := by rw [m]; positivity
  rw [measured,← m,(decode _ p _ _ _ _).2]
  rfl

include h e

include g in
theorem iff_weighted :
    P.integrable c t G ↔ ∃ K, ∀ x > 0, ((P.model c).R t x)^6 * P.load q G c t x ≤ K := by
  rw [integrable,criterion _ (P.active h).1 g]
  constructor
  · rintro ⟨L,y⟩
    refine ⟨84*G^2*L^2,?_⟩
    intro x hx
    have b := y x hx
    rw [P.enclosed h hx] at b
    have n : 0 ≤ P.mass c G x := by
      have a := P.pos x hx
      unfold mass
      positivity
    exact (P.weighted h hx q e g).2.trans
      (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ n b 2) (by positivity))
  rintro ⟨K,w⟩
  refine ⟨√(K/((72/11)*G^2)),?_⟩
  intro x hx
  rw [P.enclosed h hx]
  exact le_sqrt_of_sq_le ((le_div_iff₀' (by positivity)).2
    ((P.weighted h hx q e g).1.trans (w x hx)))

theorem fades (G : ℝ) : Tendsto (P.load q G c t) atTop (𝓝 0) := by
  let s := time c t
  have a : Tendsto (fun x : ℝ => 3*(s+x^2)) atTop atTop :=
    Tendsto.const_mul_atTop (by norm_num)
      (tendsto_atTop_add_const_left _ _ (tendsto_pow_atTop (by decide)))
  have l : Tendsto (U s) atTop (𝓝 0) := tendsto_const_nhds.div_atTop a
  have w : Tendsto (fun x => 21*((c*U s x)^2)^2) atTop (𝓝 0) := by
    simpa using (((l.const_mul c).pow 2).pow 2).const_mul (21:ℝ)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds w ?_ ?_
  · exact Eventually.of_forall (fun x => (P.assay q G c t x).price_nn _ _ _)
  filter_upwards [eventually_gt_atTop (0:ℝ)] with x hx
  exact (P.price_bounds h hx q e G).2

theorem raw (G : ℝ) :
    Tendsto (fun x => symmetry (Cloud.trial q G t) (P.assay q G c t x) 0 1 0) atTop (𝓝 (u^2/2)) ∧
    Tendsto (fun x => order (Cloud.trial q G t) (P.assay q G c t x) 0 1 0) atTop (𝓝 0) := by
  have m : (Cloud.trial q G t).I = u^2/2 :=
    (sum _ (Cloud.location q G t 1) 0 1 0).symm.trans (Cloud.conserved q G t 1 0 1 0)
  have k := P.fades h q e G
  have b := k.const_add 1
  have r := (tendsto_const_nhds (x := u^2/2)).div b (by norm_num)
  simp only [add_zero,div_one] at r
  have d (x : ℝ) := partition (Cloud.trial q G t) (P.assay q G c t x) 0 1 0
  refine ⟨r.congr' (Eventually.of_forall fun x => by dsimp only; rw [(d x).1,m]; rfl),?_⟩
  have y := (k.mul_const (u^2/2)).div b (by norm_num)
  simp only [zero_mul,zero_div] at y
  exact y.congr' (Eventually.of_forall fun x => by dsimp only; rw [(d x).2.1,m]; rfl)

end SymmetryOrder.Reaction.Tail.Profile
