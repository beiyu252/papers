import SymmetryOrder.Directional.MatterPath

noncomputable section

open Real Set
open scoped Interval

namespace SymmetryOrder.Directional.Berger.Matter

namespace Path

/-!
# Reduction of the physical field equations

The independently supplied dust reading L may vary with time.
There is no input equation for its derivative. Differentiability
of the measured variables excludes Lean's zero derivative convention.
-/

structure Physical (p : Path) (N Λ L s : ℝ) : Prop where
  lapse : 0 < N
  ah : 0 < p.a s
  bh : 0 < p.b s
  ha : HasDerivAt p.a (N*p.U s*p.a s) s
  hb : HasDerivAt p.b (N*p.V s*p.b s) s
  du : DifferentiableAt ℝ p.U s
  dv : DifferentiableAt ℝ p.V s
  electric : DifferentiableAt ℝ p.E s
  magnetic : DifferentiableAt ℝ p.B s
  geometry : ric (p.U s) (p.V s) (p.y s) (H p.b s) (D N p.U s) (D N p.V s)
    (D N p.y s) (D N (H p.b) s) = sourceRicci Λ L (p.E s) (p.B s)
  free : let m := d (p.U s) (p.V s) (p.y s) (H p.b s)
         m (p.E s) (p.B s) (D N p.E s) (D N p.B s) = 0 ∧
           m (p.B s) (-p.E s) (D N p.B s) (-D N p.E s) = 0

theorem proper {N s v : ℝ} (h : 0 < N) {f : ℝ → ℝ} (a : DifferentiableAt ℝ f s)
    (e : D N f s = v) : HasDerivAt f (N*v) s := by
  rw [← e,D,mul_div_cancel₀ _ h.ne']
  exact a.hasDerivAt

theorem reduce {p : Path} {N Λ L s : ℝ} :
    p.Physical N Λ L s ↔ p.On N Λ s ∧ L = p.dust Λ s := by
  constructor
  · intro h
    have rel : H p.b s * p.y s = 2*(p.x s)^2 := by
      have ha := h.ah
      have hb := h.bh
      unfold H y Y Hopf.twist x
      field_simp
    obtain ⟨c,u,v⟩ := (field_equations _ _ _ _ _ _ _ _ _ _ _ _ _ rel).mp h.geometry
    obtain ⟨e,b⟩ := (source_free _ _ _ _ _ _ _ _).mp h.free
    have he : L = p.dust Λ s := by
      unfold error at c
      unfold dust light
      linarith
    subst L
    exact ⟨⟨h.lapse,h.ah,h.bh,h.ha,h.hb,proper h.lapse h.du u,proper h.lapse h.dv v,
      proper h.lapse h.electric e,proper h.lapse h.magnetic b⟩,rfl⟩
  · rintro ⟨h,rfl⟩
    exact ⟨h.lapse,h.ah,h.bh,h.ha,h.hb,h.hu.differentiableAt,h.hv.differentiableAt,
      h.he.differentiableAt,h.hm.differentiableAt,einstein h,maxwell h⟩

end Path

end SymmetryOrder.Directional.Berger.Matter
