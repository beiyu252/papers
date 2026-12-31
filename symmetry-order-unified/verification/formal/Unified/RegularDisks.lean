import Unified.ContinuationChain

/-!
Ordinary base discs on which every logarithmic root tuple can be
continued from any point. This uniformity also supplies backwards
continuation for a tuple selected at the far endpoint.
-/
noncomputable section
namespace Unified.Monodromy

open Filter Topology Metric Set BranchModel

variable {I : Type}

def Good (P : I → Curve) : Prop := ∀ᶠ z in cofinite, Reg P z

structure Disk (P : I → Curve) (U : Set ℂ) : Prop where
  op : IsOpen U
  conn : IsPreconnected U
  reg : ∀ z ∈ U, Reg P z
  ext : ∀ i, Extends (P i) U

variable {P : I → Curve} {U : Set ℂ} {z : ℂ} {l : I → ℂ}

theorem Good.of_certificates [Fintype I] (h : ∀ i, ClearBranches.Certificate (P i)) :
    Good P :=
  eventually_all.mpr (fun i => regular_cofinite (h i))

theorem Good.open_reg (good : Good P) : IsOpen {z | Reg P z} :=
  isClosed_compl_iff.mp (eventually_cofinite.mp good).isClosed

theorem Good.disk [Fintype I] (good : Good P) (hz : Reg P z) :
    ∃ U, z ∈ U ∧ Disk P U := by
  choose W mem ext using fun i => neighborhood (hz i)
  have all : ∀ᶠ u in 𝓝 z, ∀ i, u ∈ W i := eventually_all.mpr mem
  obtain ⟨r,hr,sub⟩ := Metric.mem_nhds_iff.mp (inter_mem (good.open_reg.mem_nhds hz) all)
  exact ⟨_,mem_ball_self hr,isOpen_ball,(convex_ball z r).isPreconnected,
    fun _ h => (sub h).1,fun i => BranchModel.restrict (ext i) fun _ h => (sub h).2 i⟩

theorem Disk.element (d : Disk P U) (hz : z ∈ U) (hl : Root P z l) :
    ∃ L : I → ℂ → ℂ, logs L z = l ∧ ∀ i, LogSection (P i) id U (L i) := by
  choose L hol eq rt using fun i => d.ext i _ hz (d.reg _ hz i) (l i) (hl i)
  exact ⟨L,funext eq,fun i => ⟨hol i,rt i⟩⟩

theorem Disk.step (d : Disk P U) (hz : z ∈ U) (hl : Root P z l) :
    ∃ L : I → ℂ → ℂ, logs L z = l ∧ (∀ i, LogSection (P i) id U (L i)) ∧
      ∀ w ∈ U, Chain P z l w (logs L w) := by
  obtain ⟨L,e,h⟩ := d.element hz hl
  exact ⟨L,e,h,fun w hw => e ▸ Chain.chart d.op d.conn hz hw d.reg L h⟩

end Unified.Monodromy
