import Unified.SquareGap
import Unified.KosakiRisk

/-! Exact reparametrization of the quadratic variational formula in
Brown, Fawzi and Fawzi, Proposition 3.5. The normalization here uses
nats. No restriction to Hermitian arguments is imposed. -/
noncomputable section
namespace Unified.Cosmos
open Set MeasureTheory
open scoped ENNReal

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
  (ω η : Input A) {t : ℝ}

def variationalCost (ω η : Input A) (s : ℝ) (a : A) : ℝ :=
  (1 + ω.read (a + star a) + (1-s)*ω.read (star a * a) + s*η.read (a * star a)) / s

theorem cost_substitution (ht : t ∈ Ioo (0:ℝ) 1) (a : A) :
    variationalCost ω η (1-t) a =
      (risk (quantum ω η) t ((-t) • a) / (t*(1-t)) - 1) / t := by
  have hp := ht.1
  have hn := sub_pos.mpr ht.2
  rw [risk_expansion,variationalCost,form]
  simp only [star_smul,star_trivial,smul_mul_assoc,mul_smul_comm,map_smul,smul_eq_mul,
    map_add,ω.realStar]
  field_simp
  ring

theorem variational_glb (ht : t ∈ Ioo (0:ℝ) 1) :
    IsGLB (Set.range (variationalCost ω η (1-t)))
      (-(profile (quantum ω η) univ t / t)) := by
  have h := normalizer ht
  constructor
  · rintro _ ⟨a,rfl⟩
    rw [cost_substitution ω η ht,profile,← neg_div,neg_sub]
    exact div_le_div_of_nonneg_right (sub_le_sub_right
      (div_le_div_of_nonneg_right (bayes_le _ ht (mem_univ _)) h.le) _) ht.1.le
  · intro b hb
    rw [profile,← neg_div,neg_sub,le_div_iff₀ ht.1,le_sub_iff_add_le,le_div_iff₀ h]
    refine le_bayes (normalized ω η all_scalars) fun z _ => ?_
    have e := hb (mem_range_self ((-t)⁻¹ • z))
    rw [cost_substitution ω η ht,smul_inv_smul₀ (neg_ne_zero.mpr ht.1.ne'),
      le_div_iff₀ ht.1,le_sub_iff_add_le,le_div_iff₀ h] at e
    exact e

def entropyVariational (ω η : Input A) : ℝ≥0∞ :=
  ∫⁻ t in Ioo (0:ℝ) 1, ENNReal.ofReal (-sInf (Set.range (variationalCost ω η (1-t))))

theorem variational_identity :
    entropyVariational ω η = kosaki (quantum ω η) univ := by
  rw [kosaki_identity (normalized ω η all_scalars)]
  refine setLIntegral_congr_fun measurableSet_Ioo fun t ht => ?_
  dsimp only
  rw [(variational_glb ω η ht).csInf_eq (Set.range_nonempty _),neg_neg]

end Unified.Cosmos
