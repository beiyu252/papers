import Unified.DecisionRisk

/-! Cutoff proof of the time-slice property for linear fields with a
subsidiary equation. All supports are closed supports. The analytic inputs
are stated explicitly on regular sections and on one-sided support cones. -/
noncomputable section
namespace Unified.Cauchy
open Set Filter Topology

variable {M V W : Type*} [TopologicalSpace M]

def LocalAtGerms (P : (M → V) → (M → W)) : Prop :=
  ∀ x u v, u =ᶠ[𝓝 x] v → P u x = P v x

theorem local_action {P : (M → V) → (M → W)} (loc : LocalAtGerms P)
    {x : M} {u v : M → V} (h : u =ᶠ[𝓝 x] v) : P u =ᶠ[𝓝 x] P v :=
  h.eventuallyEq_nhds.mono fun y e => loc y u v e

theorem local_support [Zero V] [Zero W] {P : (M → V) → (M → W)}
    (loc : LocalAtGerms P) (zero : P 0 = 0) (u : M → V) :
    tsupport (P u) ⊆ tsupport u := by
  intro x hx
  by_contra outside
  have e := local_action loc (notMem_tsupport_iff_eventuallyEq.mp outside)
  rw [zero] at e
  exact notMem_tsupport_iff_eventuallyEq.mpr e hx

theorem local_compact [Zero V] [Zero W] {P : (M → V) → (M → W)}
    (loc : LocalAtGerms P) (zero : P 0 = 0) {u : M → V} (h : HasCompactSupport u) :
    HasCompactSupport (P u) :=
  IsCompact.of_isClosed_subset h (isClosed_tsupport _) (local_support loc zero u)

structure Band (M : Type*) [TopologicalSpace M] where
  region : Set M
  switch : M → ℝ
  outside : ∀ x ∉ region, switch =ᶠ[𝓝 x] 0 ∨ switch =ᶠ[𝓝 x] 1

variable [AddCommGroup V] [Module ℝ V]

def splice (χ : M → ℝ) (u v : M → V) : M → V :=
  fun x => (1 - χ x) • u x + χ x • v x

omit [TopologicalSpace M] in
theorem splice_eq (χ : M → ℝ) (u v : M → V) :
    splice χ u v = (fun x => (1-χ) x • u x) + (fun x => χ x • v x) := rfl

theorem cut_compact {χ : M → ℝ} {u : M → V} {K : Set M}
    (supp : tsupport u ⊆ K) (compact : IsCompact (tsupport χ ∩ K)) :
    HasCompactSupport (fun x => χ x • u x) :=
  compact.of_isClosed_subset (isClosed_tsupport _)
    (subset_inter (tsupport_smul_subset_left χ u) ((tsupport_smul_subset_right χ u).trans supp))

theorem outside_split (b : Band M) {x : M} (out : x ∉ b.region) (u v : M → V) :
    splice b.switch u v =ᶠ[𝓝 x] u ∨ splice b.switch u v =ᶠ[𝓝 x] v := by
  rcases b.outside x out with e|e
  · left
    filter_upwards [e] with y hy
    simp [splice,hy]
  · right
    filter_upwards [e] with y hy
    simp [splice,hy]

theorem restrict_support {P : (M → V) → (M → V)} (loc : LocalAtGerms P) (b : Band M)
    {u v f : M → V} (hu : P u = f) (hv : P v = f) :
    tsupport (f - P (splice b.switch u v)) ⊆ b.region := by
  intro x hx
  by_contra out
  have e : P (splice b.switch u v) =ᶠ[𝓝 x] f := by
    rcases outside_split b out u v with h|h
    · exact (local_action loc h).trans (Filter.EventuallyEq.of_eq hu)
    · exact (local_action loc h).trans (Filter.EventuallyEq.of_eq hv)
  apply (notMem_tsupport_iff_eventuallyEq.mpr _ hx)
  filter_upwards [e] with y h
  exact sub_eq_zero.mpr h.symm

variable [AddCommGroup W]

/-- Regularity may encode a bundle as well as differentiability. No
differentiation of arbitrary discontinuous sections is required. -/
structure System (M V W : Type*) [TopologicalSpace M] [AddCommGroup V] [AddCommGroup W] where
  reg : AddSubgroup (M → V)
  aux : Set (M → W)
  P : (M → V) → (M → V)
  D : (M → V) → (M → W)
  T : (M → W) → (M → V)
  preg : ∀ f ∈ reg, P f ∈ reg
  dreg : ∀ f ∈ reg, D f ∈ aux
  treg : ∀ w ∈ aux, T w ∈ reg
  plocal : LocalAtGerms P
  dlocal : LocalAtGerms D
  pzero : P 0 = 0
  tzero : T 0 = 0
  dadd : ∀ f ∈ reg, ∀ g ∈ reg, D (f+g) = D f + D g
  bianchi : ∀ f ∈ reg, D (P f) = 0

variable (L : System M V W)

def test (L : System M V W) : Set (M → V) :=
  {f | f ∈ L.reg ∧ HasCompactSupport f ∧ L.D f = 0}

def wave (L : System M V W) (u : M → V) := L.P u + L.T (L.D u)

def OneSide (L : System M V W) (a : M → ℝ) (f : M → V) : Prop :=
  ∃ u ∈ L.reg, ∃ K : Set M, wave L u = f ∧ tsupport u ⊆ K ∧
    IsCompact (tsupport a ∩ K) ∧
    ∀ w ∈ L.aux, tsupport w ⊆ K → L.D (L.T w) = 0 → w = 0

def GreenBand (L : System M V W) (b : Band M) : Prop :=
  (∀ u ∈ L.reg, ∀ v ∈ L.reg, splice b.switch u v ∈ L.reg) ∧
  ∀ f ∈ test L, OneSide L (1-b.switch) f ∧ OneSide L b.switch f

omit [Module ℝ V] in
theorem constraint_zero : L.D 0 = 0 := by
  simpa only [L.pzero] using L.bianchi 0 L.reg.zero_mem

theorem subsidiary {a : M → ℝ} {f : M → V} (hf : f ∈ test L)
    (green : OneSide L a f) :
    ∃ u ∈ L.reg, L.D u = 0 ∧ L.P u = f ∧ HasCompactSupport (fun x => a x • u x) := by
  obtain ⟨u,hu,K,eu,su,cu,unique⟩ := green
  have hD : L.D u = 0 := by
    apply unique _ (L.dreg _ hu) ((local_support L.dlocal (constraint_zero L) u).trans su)
    have q := congrArg L.D eu
    rw [wave,L.dadd _ (L.preg _ hu) _ (L.treg _ (L.dreg _ hu)),L.bianchi _ hu,
      zero_add,hf.2.2] at q
    exact q
  rw [wave,hD,L.tzero,add_zero] at eu
  exact ⟨u,hu,hD,eu,cut_compact su cu⟩

omit [Module ℝ V] in
theorem stays_physical {f g : M → V} (hf : f ∈ test L) (hg : g ∈ L.reg)
    (cg : HasCompactSupport g) : f - L.P g ∈ test L := by
  have localP := local_compact L.plocal L.pzero cg
  have reg := L.reg.sub_mem hf.1 (L.preg g hg)
  refine ⟨reg,hf.2.1.sub localP,?_⟩
  have e := L.dadd _ reg _ (L.preg _ hg)
  rw [sub_add_cancel,L.bianchi _ hg,add_zero,hf.2.2] at e
  exact e.symm

theorem green_representative {b : Band M} (data : GreenBand L b) {f : M → V}
    (hf : f ∈ test L) :
    ∃ g ∈ L.reg, HasCompactSupport g ∧ f - L.P g ∈ test L ∧
      tsupport (f - L.P g) ⊆ b.region := by
  obtain ⟨u,hu,_,pu,cu⟩ := subsidiary L hf (data.2 f hf).1
  obtain ⟨v,hv,_,pv,cv⟩ := subsidiary L hf (data.2 f hf).2
  have reg := data.1 u hu v hv
  have compact : HasCompactSupport (splice b.switch u v) := by
    rw [splice_eq]
    exact cu.add cv
  exact ⟨_,reg,compact,stays_physical L hf reg compact,restrict_support L.plocal b pu pv⟩

end Unified.Cauchy
