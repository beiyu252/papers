import SymmetryOrder.Intrinsic.DustSignal

noncomputable section

open Real Filter Topology

namespace SymmetryOrder.Reaction.Cloud

open Intrinsic Intrinsic.Spherical Intrinsic.Spherical.Dust
open Directional.Berger Index

/-!
# A new proper-time family of noncompact dust solutions

The scale factor c multiplies the physical expansion rates in
proper time. It changes the source at fixed initial spatial metric.
It is not a change of lapse.
-/

def time (c t : ℝ) := 1+c*t

def rescale (c : ℝ) (p : Jet) : Jet :=
  ⟨⟨0,c*p.h,c*p.u,p.b,p.c⟩,p.l,0,c^2*p.Th,c^2*p.Tu,c*p.Tb,0,c*p.Xh,c*p.Xu,p.Xb⟩

def body (c : ℝ) : Body.Model :=
  ⟨fun t => R (time c t),fun t x => rescale c (jet (time c t) x 0),
    fun t => A (time c t),fun _ _ => 1⟩

theorem timeD (c t : ℝ) : HasDerivAt (time c) c t := by
  simpa only [mul_one] using ((hasDerivAt_id' t).const_mul c).const_add 1

theorem geometry (c s x b : ℝ) :
    let j := rescale c (jet s x b)
    j.spatial = Intrinsic.diagonal 0 0 0 ∧ j.round = (c*U s x)^2 ∧
    j.cross = c^2*(H s x*U s x) ∧ j.momentum = 0 ∧ j.transport = 0 := by
  refine ⟨(Dust.flat s x b).1,?_,?_,?_,?_⟩
  · simp only [Jet.round,rescale,jet,B,one_div,inv_pow]
    ring
  · simp only [Jet.cross,rescale,jet]
    ring
  · simp only [Jet.momentum,rescale,jet]
    ring
  simp only [Jet.transport,rescale,jet]
  ring

variable {c t x : ℝ} (h : 0 < time c t) (k : 0 < x)

include h k

theorem tensor (b : ℝ) :
    (rescale c (jet (time c t) x b)).einstein =
      Jet.block (c^2 * rho (time c t) x) 0 0 0 0 := by
  obtain ⟨_,r,s,j,l⟩ := geometry c (time c t) x b
  rw [Jet.tensor,r,s,j,l,← Dust.source h k]
  congr 1 <;> (try simp only [Jet.timeSphere,Jet.radial,rescale,jet]) <;> ring

theorem good : Body.Line.admissible ((body c).J t x) := by
  have p := Dust.interior h k
  have e : 0 ≤ rho (time c t) x := by
    rw [Body.Line.admissible,matter h k] at p
    exact p.2.1
  rw [Body.Line.admissible]
  change _ ∧ 0 ≤ (rescale c (jet (time c t) x 0)).einstein T T ∧ _
  simp only [body,tensor h k,Jet.block]
  exact ⟨inv_nonneg.mpr (Dust.geometry h k).1.le,mul_nonneg (sq_nonneg _) e,Or.inl trivial⟩

theorem vacuum (p : 1 < x) : Tidal.emptyOrbit ((body c).J t x) := by
  simp only [Tidal.emptyOrbit,body,tensor h k,Dust.exterior _ p,mul_zero]
  exact ⟨rfl,rfl,rfl,rfl⟩

theorem radial : ((body c).slice t).along x (A (time c t) x) := by
  obtain ⟨p,a⟩ := Dust.geometry h k
  refine ⟨a,⟨p,rfl⟩,(position h k).2.2.1,?_,dx_B h k⟩
  change HasDerivAt (fun y => c*U (time c t) y)
    (A (time c t) x*(c*((H (time c t) x-U (time c t) x)*B (time c t) x))) x
  convert (dx_U h x).const_mul c using 1
  rw [mul_left_comm,tilt h k]

theorem clock : ((body c).track x).clock t 1 := by
  refine ⟨one_pos,⟨(Dust.geometry h k).1,rfl⟩,?_,?_,?_⟩
  · convert (dt_R h x).comp t (timeD c t) using 1
    simp only [Body.Model.track,body,rescale,jet,one_mul]
    ring
  · convert (((dt_U h x).comp t (timeD c t)).const_mul c) using 1
    simp only [Body.Model.track,body,rescale,jet,one_mul]
    ring
  convert (dt_B h k).comp t (timeD c t) using 1
  simp only [Body.Model.track,body,rescale,jet,one_mul]
  ring

theorem proper :
    HasDerivAt (fun s => (body c).A s x) (((body c).J t x).h * (body c).A t x) t ∧
    HasDerivAt (fun s => ((body c).J s x).h) ((body c).J t x).Th t ∧
    HasDerivAt (fun y => ((body c).J t y).h) ((body c).A t x*((body c).J t x).Xh) x := by
  have n := (Dust.geometry h k).2
  refine ⟨?_,?_,?_⟩
  · convert (dt_A h k).comp t (timeD c t) using 1
    simp only [body,rescale,jet]
    ring
  · convert (((dt_H h k).comp t (timeD c t)).const_mul c) using 1
    simp only [body,rescale,jet]
    ring
  convert (strain h k).hasDerivAt.const_mul c using 1
  simp only [body,rescale,jet]
  rw [mul_left_comm,mul_div_cancel₀ _ n.ne']

end SymmetryOrder.Reaction.Cloud
