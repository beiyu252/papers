import Unified.FrameTransport

/-! Only forward preservation of the entire density body is imposed.
Its onto property, when proved, forces spectrum preservation even if the
step is not completely positive. -/
noncomputable section
namespace Unified.Prehistory
open Matrix Finset SymmetryOrderLaw
open SymmetryOrder.Kraus (Spectrum align mixed mixed_spectrum)
open scoped Matrix.Norms.Operator ComplexOrder

variable {I : Type} [Fintype I] [DecidableEq I] {F : Mat I →L[ℂ] Mat I}
  {X V W : Mat I} {p q : I → ℝ}

def Law (F : Mat I →L[ℂ] Mat I) (f : (I → ℝ) → ℝ) : Prop :=
  ∀ ⦃X : Mat I⦄ ⦃p q : I → ℝ⦄, Spectrum X p → Spectrum (F X) q → f q = f p

def Isospectral (F : Mat I →L[ℂ] Mat I) : Prop :=
  ∀ ⦃X : Mat I⦄ ⦃p q : I → ℝ⦄, Spectrum X p → Spectrum (F X) q →
    ∃ σ : Equiv.Perm I, q ∘ σ = p

theorem unital_doubly (step : Set.MapsTo F (states I) (states I))
    (unit : F 1 = 1) (hv : Vᴴ*V=1) (hw : Wᴴ*W=1) :
    transition F V W ∈ doublyStochastic ℝ I := by
  refine mem_doublyStochastic_iff_sum.mpr
    ⟨fun i j => response_nonnegative step hw i (frame_state hv j),?_,
      fun j => (entry_prob hw (step (frame_state hv j))).2⟩
  intro i
  change (∑ j, responseRow F W i (ray V j)) = 1
  rw [← map_sum,frame_sum hv]
  change (rot Wᴴ (F 1) i i).re = _
  rw [unit,rot,mul_one,conjTranspose_conjTranspose,hw,Matrix.one_apply_eq,Complex.one_re]

variable [Nonempty I] {t : ℝ}

theorem ordered_step (step : Set.MapsTo F (states I) (states I))
    (h : F 1 = 1 ∨ states I ⊆ F '' states I)
    (hp : Spectrum X p) (hq : Spectrum (F X) q) (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    (∃ σ : Equiv.Perm I, q ∘ σ = p) ∨ (gain q t < gain p t ∧ bits q < bits p) := by
  obtain ⟨σ,aligned⟩ := align p q
  obtain ⟨a,V,hv,_,x⟩ := hp
  obtain ⟨b,W,hw,_,y⟩ := hq.permute σ
  have ds := h.elim (fun u => unital_doubly step u hv hw) (fun o => frame_doubly step o hv hw)
  have rel := eigen_transport (F := F) (p := p) (q := q ∘ σ) (X := X) (V := V) hw x y
  by_cases eq : p = q ∘ σ
  · exact Or.inl ⟨σ,eq.symm⟩
  right
  rw [← perm_gain q σ,← perm_bits q σ]
  exact ⟨strict_gain a b ds rel aligned eq ht,strict_bits a b ds rel aligned eq⟩

theorem reverse_spectrum (step : Set.MapsTo F (states I) (states I))
    {C : Mat I →L[ℂ] Mat I} (ret : Set.MapsTo C (states I) (states I))
    (left : Function.LeftInverse C F) (right : Function.RightInverse C F) :
    Isospectral F := by
  have back : states I ⊆ F '' states I := fun x hx => ⟨C x,ret hx,right x⟩
  have cb : states I ⊆ C '' states I := fun x hx => ⟨F x,step hx,left x⟩
  intro X p q hp hq
  have ht : (1/2 : ℝ) ∈ Set.Ioo (0:ℝ) 1 := by constructor <;> norm_num
  rcases ordered_step step (.inr back) hp hq ht with e|e
  · exact e
  have hx : Spectrum (C (F X)) p := by rwa [left X]
  rcases ordered_step ret (.inr cb) hq hx ht with ⟨σ,hσ⟩|a
  · exact ⟨σ.symm,funext fun i => by simp [← hσ]⟩
  · exact (lt_asymm e.1 a.1).elim

theorem unital_of_uniform (h : Spectrum (F (mixed I)) (fun _ => weight I)) :
    F 1 = 1 := by
  obtain ⟨_,V,_,hw,e⟩ := h
  have eq : SymmetryOrder.Kraus.diag (fun _ : I => weight I) = mixed I := by
    ext i j
    by_cases eq : i=j <;> simp [SymmetryOrder.Kraus.diag,weight,mixed,eq]
  rw [eq,mixed,map_smul,mul_smul_comm,smul_mul_assoc,mul_one,hw] at e
  have hn : (Fintype.card I : ℂ)⁻¹ ≠ 0 := inv_ne_zero (Nat.cast_ne_zero.mpr Fintype.card_ne_zero)
  exact smul_right_injective (Mat I) hn e

theorem uniform_output (step : Set.MapsTo F (states I) (states I)) :
    ∃ q, Spectrum (F (mixed I)) q := ⟨_,spectral_witness (step (white_state I))⟩

theorem prior_spectrum (step : Set.MapsTo F (states I) (states I))
    (ht : t ∈ Set.Ioo (0:ℝ) 1) (law : Law F (fun p => gain p t)) : Isospectral F := by
  obtain ⟨q,hq⟩ := uniform_output step
  have zero : gain q t = 0 := (law mixed_spectrum hq).trans (by simp [gain,atom,weight])
  have eq : q = fun _ => weight I := by
    have m (j : I) := mix_pos (weight_pos I) (hq.1.1 j) ht
    have h := Cosmos.normalizer ht
    have nn (i : I) : 0 ≤ atom (weight I) t (q i) :=
      div_nonneg (mul_nonneg h.le (sq_nonneg _)) (m i).le
    funext i
    have x := (sum_eq_zero_iff_of_nonneg fun j _ => nn j).mp zero i (mem_univ i)
    exact sub_eq_zero.mp (sq_eq_zero_iff.mp ((mul_eq_zero.mp
      ((div_eq_zero_iff.mp x).resolve_right (m i).ne')).resolve_left h.ne'))
  have unit := unital_of_uniform (eq ▸ hq)
  intro X r s a b
  exact (ordered_step step (.inl unit) a b ht).resolve_right fun z => z.1.ne (law a b)

theorem entropy_spectrum (step : Set.MapsTo F (states I) (states I))
    (law : Law F bits) : Isospectral F := by
  obtain ⟨q,hq⟩ := uniform_output step
  have zero : bits q = 0 := (law mixed_spectrum hq).trans uniform_bits
  have unit := unital_of_uniform ((bits_zero_uniform hq.1 zero) ▸ hq)
  have ht : (1/2 : ℝ) ∈ Set.Ioo (0:ℝ) 1 := by constructor <;> norm_num
  intro X r s a b
  exact (ordered_step step (.inl unit) a b ht).resolve_right fun z => z.2.ne (law a b)

end Unified.Prehistory
