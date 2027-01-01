import Unified.CoherencePlane

/-!
A regular radius and an ellipse with three equal readings. The scale can be chosen without differentiating ordered eigenvalues.
-/
noncomputable section
namespace Unified.SharpSamples

open Set Filter Topology Matrix SymmetryOrderLaw Contact Module Incidence
open SymmetryOrder.Kraus (mixed)
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]

section
variable {H : Outputs I → ℝ} {P : Outputs I}
def Valid (H : Outputs I → ℝ) (x : Outputs I) := ∀ᶠ u in 𝓝 x, Fits H u

theorem at_zero (v : Fits H 0) : H 0 = 0 := by
  have r := v.2
  have f : point (0 : Outputs I) = mixed I := by simp [point]
  have m : entropyRead _ (white_state I) = 0 := by
    rw [entropyRead,spectrum_deficit (white_state I) SymmetryOrder.Kraus.mixed_spectrum,
      ← bits_deficit]
    exact uniform_bits
  rw [f] at r
  exact r.choose_spec.symm.trans m

theorem away (h : Valid H 0) (p : P ≠ 0) {t : ℝ} (u : t ≠ 0)
    (v : Fits H (t • P)) : H (t • P) ≠ H 0 := by
  intro e
  obtain ⟨w,f⟩ := v.2
  have m := white_entropy w ((f.trans e).trans (at_zero h.self_of_nhds))
  apply smul_ne_zero u p
  apply output_inj
  rw [map_zero]
  exact add_eq_left.mp (show mixed I + outputMap I (t • P) = mixed I from m)

theorem radius (h : Valid H 0) (p : P ≠ 0) {q : ℝ → Prop} (u : ∀ᶠ t in 𝓝 0, q t) :
    ∃ r : ℝ, 0 < r ∧ q r ∧ Valid H (r • P) ∧ fderiv ℝ H (r • P) P ≠ 0 := by
  have c : Tendsto (fun t : ℝ => t • P) (𝓝 0) (𝓝 0) := by
    simpa using (continuous_id.smul (continuous_const (y := P))).tendsto (0:ℝ)
  have h0 : ∀ᶠ t : ℝ in 𝓝 0, q t ∧ Valid H (t • P) :=
    u.and (c.eventually (Filter.Eventually.eventually_nhds h))
  obtain ⟨b,bp,hb⟩ := Metric.mem_nhds_iff.mp h0
  let a := b/2
  have ap : 0 < a := half_pos bp
  have good (t) (ht : t ∈ Icc 0 a) : q t ∧ Valid H (t • P) := by
    apply hb
    rw [Metric.mem_ball,Real.dist_eq,sub_zero,abs_of_nonneg ht.1]
    exact ht.2.trans_lt (half_lt_self bp)
  let f := fun t : ℝ => H (t • P)
  let g := fun t : ℝ => fderiv ℝ H (t • P) P
  have d (t) (ht : t ∈ Icc 0 a) : HasDerivAt f (g t) t := by
    have dt : HasDerivAt (fun s : ℝ => s • P) P t := by
      simpa using (hasDerivAt_id' t).smul_const P
    exact (good _ ht).2.self_of_nhds.1.differentiableAt.hasFDerivAt.comp_hasDerivAt _ dt
  obtain ⟨r,i,e⟩ := exists_hasDerivAt_eq_slope f g ap
    (fun t ht => (d t ht).continuousAt.continuousWithinAt)
    (fun t ht => d t (Ioo_subset_Icc_self ht))
  have z := good r (Ioo_subset_Icc_self i)
  refine ⟨r,i.1,z.1,z.2,?_⟩
  have ne := away h p ap.ne' (good a (right_mem_Icc.mpr ap.le)).2.self_of_nhds
  change g r ≠ 0
  rw [e]
  exact div_ne_zero (sub_ne_zero.mpr (by simpa [f] using ne)) (sub_ne_zero.mpr ap.ne')

end

section
variable {a b : I} {H : Outputs I → ℝ} {x y r : ℝ}

theorem radial (ne : a ≠ b) (hr : 0 < r) (sq : x^2+y^2=r^2)
    (h : Fits H (x • loc a b 1 + y • loc a b Complex.I)) (w : Fits H (r • loc a b 1)) :
    H (x • loc a b 1 + y • loc a b Complex.I) = H (r • loc a b 1) := by
  obtain ⟨u,e⟩ := phase ne hr.ne' sq
  exact (equal_readings w.2 h.2 e).symm

theorem polar (ne : a ≠ b) (hr : 0 < r) (sq : x^2+y^2=r^2)
    (h : Valid H (x • loc a b 1 + y • loc a b Complex.I))
    (w : Valid H (r • loc a b 1)) (u v : ℝ) :
    fderiv ℝ H (x • loc a b 1 + y • loc a b Complex.I)
      (u • loc a b 1 + v • loc a b Complex.I) =
      (x*u+y*v)/r * fderiv ℝ H (r • loc a b 1) (loc a b 1) := by
  let P := loc a b 1
  let Q := loc a b Complex.I
  let X (t : ℝ) := x+t*u
  let Y (t : ℝ) := y+t*v
  let R (t : ℝ) := Real.sqrt (X t ^ 2 + Y t ^ 2)
  let A (t : ℝ) := X t • P + Y t • Q
  let B (t : ℝ) := R t • P
  have dx : HasDerivAt X u 0 := by simpa [X] using
    (((hasDerivAt_id' (0:ℝ)).mul_const u).const_add x)
  have dy : HasDerivAt Y v 0 := by simpa [Y] using
    (((hasDerivAt_id' (0:ℝ)).mul_const v).const_add y)
  have e : R 0 = r := by simp [R,X,Y,sq,Real.sqrt_sq hr.le]
  have dz : HasDerivAt R ((x*u+y*v)/r) 0 := by
    have t := ((dx.pow 2).add (dy.pow 2)).sqrt (by simp [X,Y,sq,hr.ne'])
    change HasDerivAt R (_ / (2 * R 0)) 0 at t
    rw [e] at t
    convert t using 1
    simp only [X,Y,zero_mul,add_zero]
    ring
  have da : HasDerivAt A (u • P + v • Q) 0 := (dx.smul_const P).add (dy.smul_const Q)
  have db : HasDerivAt B (((x*u+y*v)/r) • P) 0 := dz.smul_const P
  have ca : Valid H (A 0) := by simpa [A,X,Y,P,Q] using h
  have cb : Valid H (B 0) := by simpa [B,e,P] using w
  have eq : H ∘ B =ᶠ[𝓝 0] H ∘ A := by
    filter_upwards [da.continuousAt.eventually ca, db.continuousAt.eventually cb,
      dz.continuousAt.eventually (lt_mem_nhds (show 0 < R 0 by rwa [e]))] with t ha hb pos
    exact (radial ne pos (Real.sq_sqrt (by positivity : 0 ≤ X t ^ 2 + Y t ^ 2)).symm ha hb).symm
  have a1 := ca.self_of_nhds.1.differentiableAt.hasFDerivAt.comp_hasDerivAt _ da
  have a2 := cb.self_of_nhds.1.differentiableAt.hasFDerivAt.comp_hasDerivAt _ db
  have ans := (a1.congr_of_eventuallyEq eq).unique a2
  simpa [A,B,X,Y,e,P,Q] using ans

end

section
variable {a b : I} {H : Outputs I → ℝ} {x y r : ℝ}

def Hit (H : Outputs I → ℝ) (P Q : Outputs I) (c k : ℝ)
    (X : Outputs I) (m n : ℝ) : Prop :=
  Valid H X ∧ H X = c ∧
  ∀ u v : ℝ, fderiv ℝ H X (u • P + v • Q) = k * (m*u+n*v)

structure Frame (H : Outputs I → ℝ) (C P Q : Outputs I) (c k : ℝ) : Prop where
  free : ∀ u v : ℝ, u • P + v • Q = 0 → u = 0 ∧ v = 0
  nz : k ≠ 0
  start : Hit H P Q c k (C+P) 16 6
  peak : Hit H P Q c k (C+Q) 0 10
  back : Hit H P Q c k (C-P) (-16) 6

theorem scaled_hit (ne : a ≠ b) (hr : 0 < r)
    (w : Valid H (r • loc a b 1)) (sq : x^2+y^2=25)
    {X : Outputs I} (h : Valid H X)
    (e : X = (x*r/5) • loc a b 1 + (y*r/5) • loc a b Complex.I) :
    Hit H ((4*r/5) • loc a b 1) ((2*r/5) • loc a b Complex.I)
      (H (r • loc a b 1)) (r/25 * fderiv ℝ H (r • loc a b 1) (loc a b 1))
      X (4*x) (2*y) := by
  subst X
  have s : (x*r/5)^2+(y*r/5)^2=r^2 := by linear_combination r^2/25 * sq
  refine ⟨h,radial ne hr s h.self_of_nhds w.self_of_nhds,?_⟩
  intro u v
  rw [smul_smul,smul_smul,polar ne hr s h w]
  field_simp
  ring

omit [Nonempty I] in
theorem around (h : Valid H 0) (A : ℝ → Outputs I)
    (c : Continuous A) (z : A 0 = 0) : ∀ᶠ t in 𝓝 (0:ℝ), Valid H (A t) :=
  (c.tendsto' _ _ z).eventually (Filter.Eventually.eventually_nhds h)

end

end Unified.SharpSamples
