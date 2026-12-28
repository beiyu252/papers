import SymmetryOrder.Reaction.Infinite
import SymmetryOrder.Reaction.MassSource

noncomputable section

open Real Filter Topology Set

namespace SymmetryOrder.Reaction.Tail.Profile

open Cloud Intrinsic Intrinsic.Spherical Intrinsic.Spherical.Dust

/-!
# Positive matter without a last occupied sphere
-/

variable (P : Profile)

def source (s x : ℝ) := 3*U s x^2*P.factor s x
def mass (c G x : ℝ) := c^2*2*(P.f x)^3/(9*G)
def count (x : ℝ) := P.f x^2 * P.d x
def number (s x : ℝ) := P.count x / (4*π*P.length s x*P.radius s x^2)

variable {c t x G : ℝ} (h : 0 < time c t) (p : 0 < x)

theorem sectional (c t x : ℝ) :
    let s := time c t
    let j := (P.model c).J t x
    j.spatial = diagonal 0 0 0 ∧ j.round = (c*U s x)^2 ∧
    j.cross = c^2*(P.radial s x*U s x) ∧ j.momentum = 0 ∧ j.transport = 0 := by
  refine ⟨?_,?_,?_,?_,?_⟩
  · simp only [Jet.spatial,model,rescale,jet,neg_neg,sub_self,one_div,inv_pow]
  · simp only [Jet.round,model,rescale,jet,one_div,inv_pow]
    ring
  · simp only [Jet.cross,model,rescale,jet]
    ring
  · simp only [Jet.momentum,model,rescale,jet]
    ring
  simp only [Jet.transport,model,rescale,jet]
  ring

include h p

theorem tensor : ((P.model c).J t x).einstein =
    Jet.block (c^2 * P.source (time c t) x) 0 0 0 0 := by
  obtain ⟨_,r,d,j,l⟩ := P.sectional c t x
  rw [Jet.tensor,r,d,j,l]
  congr 1
  · rw [source,P.relative h p]
    ring
  all_goals simp [Jet.timeSphere,Jet.radial,model,rescale,jet]
  all_goals ring

theorem exists_source : 0 < P.source (time c t) x :=
  mul_pos (mul_pos (by norm_num) (sq_pos_of_pos (Dust.positive h x).2)) (P.between h p).1

theorem matter : Body.Line.admissible ((P.model c).J t x) := by
  rw [Body.Line.admissible,P.tensor h p]
  exact ⟨inv_nonneg.mpr (P.positive h p).1.le,
    mul_nonneg (sq_nonneg _) (P.exists_source h p).le,Or.inl rfl⟩

omit p in
theorem active : (P.model c).active t :=
  ⟨⟨P.origin h,fun _ k => P.spatial h k,fun _ k => P.matter h k⟩,fun _ k => P.temporal h k⟩

theorem constituents (g : 0 < G) :
    8*π*G*P.number (time c t) x*unit G = P.source (time c t) x := by
  obtain ⟨r,a⟩ := P.positive h p
  have w := (Dust.positive h x).1
  have y := P.pos _ p
  simp only [number,count,source,factor,unit,radius,U]
  rw [← cube h x]
  field_simp
  ring

theorem match_source {u z : ℝ} (l : u^2+z^2 ≤ 1) (b : c = Cloud.factor z) (g : 0 < G) :
    let n := P.number (time c t) x
    let e := n * (atom G).mean (spin G u z t)
    ((P.model c).J t x).einstein = Jet.block (8*π*G*e) 0 0 0 0 := by
  rw [P.tensor h p,← P.constituents h p g]
  dsimp only
  rw [atom,spin,spin_mean,b,(bound l).2]
  congr 1
  ring

theorem enclosed (G : ℝ) :
    ((P.model c).slice t).value G x = P.mass c G x := by
  let j := (P.model c).J t x
  let s := time c t
  have a : j.round = (c*U s x)^2 := (P.sectional c t x).2.1
  have p0 := (P.positive h p).1
  change Jet.mass G (P.radius s x) (P.radius s x*j.u) (P.radius s x*j.b) = _
  rw [j.form p0 rfl,a,radius,U,← cube h x,mass]
  have w := (Dust.positive h x).1
  by_cases n : G = 0
  · simp [n]
  field_simp
  ring

end SymmetryOrder.Reaction.Tail.Profile
