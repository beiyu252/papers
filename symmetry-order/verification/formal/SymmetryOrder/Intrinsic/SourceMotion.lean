import SymmetryOrder.Intrinsic.ScanMass

noncomputable section

open Set Real Filter Topology MeasureTheory

namespace SymmetryOrder.Intrinsic.Spherical.Body

/-!
# Time-dependent compact sources with no outer boundary

Only a local-in-time common bound on the material labels is needed.
Pressure, geometry, material radius and lapse may change. The change
of the integral follows by a comparison on a neighbouring vacuum
worldline, without interchanging a derivative and an improper integral.
-/

structure Model where
  R : ℝ → ℝ → ℝ
  J : ℝ → ℝ → Jet
  A : ℝ → ℝ → ℝ
  N : ℝ → ℝ → ℝ

namespace Model

variable (M : Model)

def slice (t : ℝ) : Line := ⟨M.R t,M.J t⟩
def track (r : ℝ) : Line := ⟨fun t => M.R t r,fun t => M.J t r⟩

def active (t : ℝ) :=
  (M.slice t).interior (M.A t) ∧ ∀ r > 0, (M.track r).clock t (M.N t r)

def isolated (t : ℝ) :=
  ∃ L, ∀ᶠ s in 𝓝 t, (M.slice s).surrounding L

def energy (G t : ℝ) := (M.slice t).entire (M.A t) G

variable {G t : ℝ} (g : 0 < G)

theorem cut {r L : ℝ} (h : M.active t) (v : (M.slice t).surrounding L)
    (x : L < r) (g : 0 < G) :
    M.energy G t = (M.track r).value G t :=
  (M.slice t).total h.1 v g x

theorem witness (h : M.active t) (v : M.isolated t) (g : 0 < G) :
    ∃ L, ∀ r > L, 0 < r ∧ M.energy G t = (M.track r).value G t ∧
      HasDerivAt ((M.track r).value G) 0 t := by
  obtain ⟨L,z⟩ := v
  have b := z.self_of_nhds
  refine ⟨L, fun r x => ⟨b.1.trans x,M.cut h b x g,?_⟩⟩
  exact (M.track r).exterior (h.2 r (b.1.trans x)) (b.2 r x) G

include g

theorem stationary (h : ∀ᶠ s in 𝓝 t, M.active s) (v : M.isolated t) :
    HasDerivAt (M.energy G) 0 t := by
  obtain ⟨L,b⟩ := v
  have a : L < L+1 := by linarith
  have z := b.self_of_nhds
  have e := (M.track (L+1)).exterior (h.self_of_nhds.2 _ (z.1.trans a)) (z.2 _ a) G
  apply e.congr_of_eventuallyEq
  filter_upwards [h,b] with s hs bs
  exact M.cut hs bs a g

theorem conserved {J : Set ℝ} (o : IsOpen J) (c : IsPreconnected J)
    (h : ∀ t ∈ J, M.active t) (v : ∀ t ∈ J, M.isolated t)
    {s t : ℝ} (hs : s ∈ J) (ht : t ∈ J) : M.energy G s = M.energy G t := by
  have p (x : ℝ) (hx : x ∈ J) :=
    M.stationary g (Filter.eventually_of_mem (o.mem_nhds hx) h) (v x hx)
  exact o.is_const_of_deriv_eq_zero c
    (fun x hx => (p x hx).differentiableAt.differentiableWithinAt)
    (fun x hx => (p x hx).deriv) hs ht

end Model
end SymmetryOrder.Intrinsic.Spherical.Body
