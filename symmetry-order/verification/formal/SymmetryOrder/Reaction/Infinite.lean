import SymmetryOrder.Reaction.Profile

noncomputable section

open Real Filter Topology Set

namespace SymmetryOrder.Reaction.Tail.Profile

open Cloud Intrinsic Intrinsic.Spherical Intrinsic.Spherical.Dust

/-!
# Noncompact solutions with matter on every finite sphere
-/

variable (P : Profile)

def jet (s x : ℝ) : Jet :=
  let u := U s x
  let b := (P.radius s x)⁻¹
  let a := P.radial s x
  ⟨⟨0,a,u,b,0⟩,1/(P.radius s x)^2,0,u^2/2-a*u-a^2,-(3/2)*u^2,-u*b,
    0,deriv (P.radial s) x/P.length s x,(a-u)*b,-b^2⟩

def model (c : ℝ) : Body.Model :=
  ⟨fun t => P.radius (time c t),fun t x => rescale c (P.jet (time c t) x),
    fun t => P.length (time c t),fun _ _ => 1⟩

variable {c t x : ℝ} (h : 0 < time c t) (p : 0 < x)

include h p

theorem spatial :
    ((P.model c).slice t).along x (P.length (time c t) x) := by
  let s := time c t
  obtain ⟨r,a⟩ := P.positive h p
  refine ⟨a,⟨r,rfl⟩,?_,?_,?_⟩
  · change HasDerivAt (P.radius s) (P.length s x*(P.radius s x)⁻¹*P.radius s x) x
    rw [mul_assoc,inv_mul_cancel₀ r.ne',mul_one]
    exact P.dx_radius h p
  · change HasDerivAt (fun y => c*U s y)
      (P.length s x*(c*((P.radial s x-U s x)*(P.radius s x)⁻¹))) x
    convert (dx_U h x).const_mul c using 1
    dsimp only [s,radial]
    field_simp
    ring
  · change HasDerivAt (fun y => (P.radius s y)⁻¹)
      (P.length s x*(-((P.radius s x)⁻¹)^2)) x
    convert (P.dx_radius h p).inv r.ne' using 1
    unfold s
    field_simp

theorem temporal : ((P.model c).track x).clock t 1 := by
  have q := P.dt_radius h (x := x)
  have a := (P.positive h p).1
  refine ⟨one_pos,⟨a,rfl⟩,?_,?_,?_⟩
  · convert q.comp t (timeD c t) using 1
    simp only [Body.Model.track,model,rescale,jet,one_mul]
    ring
  · convert (((dt_U h x).comp t (timeD c t)).const_mul c) using 1
    simp only [Body.Model.track,model,rescale,jet,one_mul]
    ring
  convert (q.inv a.ne').comp t (timeD c t) using 1
  simp only [Body.Model.track,model,rescale,jet,one_mul]
  field_simp

theorem spacings :
    let M := P.model c
    HasDerivAt (fun s => M.A s x) ((M.J t x).h * M.A t x) t ∧
    HasDerivAt (fun s => (M.J s x).h) (M.J t x).Th t ∧
    HasDerivAt (fun y => (M.J t y).h) (M.A t x*(M.J t x).Xh) x := by
  have n := (P.positive h p).2
  refine ⟨?_,?_,?_⟩
  · convert (P.dt_length h p).comp t (timeD c t) using 1
    simp only [model,rescale,jet]
    ring
  · convert (((P.dt_radial h p).comp t (timeD c t)).const_mul c) using 1
    simp only [model,rescale,jet]
    ring
  convert (P.dx_radial h p).hasDerivAt.const_mul c using 1
  simp only [model,rescale,jet]
  rw [mul_left_comm,mul_div_cancel₀ _ n.ne']

omit p in
theorem origin : ((P.model c).slice t).centre := by
  let s := time c t
  have z : P.radius s 0 = 0 := by rw [radius,P.centre,zero_mul]
  have a : Tendsto (P.radius s) (𝓝[>] 0) (𝓝 0) := by
    conv_rhs => rw [← z]
    exact (((P.derivative 0 le_rfl).mul ((dx_root h 0).pow 2)).continuousAt.continuousWithinAt).tendsto
  have b := ((dx_U h 0).continuousAt.continuousWithinAt (s := Ioi 0)).tendsto
  refine ⟨z,a,?_,?_⟩
  · simpa only [zero_mul] using a.mul (b.const_mul c)
  change Tendsto (fun x => P.radius s x*(P.radius s x)⁻¹) (𝓝[>] 0) (𝓝 1)
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with y hy
  exact (mul_inv_cancel₀ (P.positive h (mem_Ioi.mp hy)).1.ne').symm

end SymmetryOrder.Reaction.Tail.Profile
