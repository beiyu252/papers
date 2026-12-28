import SymmetryOrder.Intrinsic.Rays

noncomputable section

open scoped InnerProductSpace

namespace SymmetryOrder.Intrinsic.Exchange

/-!
# Environmental tomography by outgoing intensities

For two distinct ports the interference outputs are divided by
two in intensity. Only one port, or two coherent ports, are used.
-/

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]

def both (x y : E) := ‖x+y‖^2/2
def shift (x y : E) := ‖x+Complex.I • y‖^2/2

theorem real_port (x y : E) : both x y = (‖x‖^2+‖y‖^2)/2+(⟪x,y⟫_ℂ).re := by
  rw [both,norm_add_sq (𝕜 := ℂ)]
  change (‖x‖^2+2*(⟪x,y⟫_ℂ).re+‖y‖^2)/2 = _
  ring

theorem imag_port (x y : E) : shift x y = (‖x‖^2+‖y‖^2)/2-(⟪x,y⟫_ℂ).im := by
  change both x (Complex.I • y) = _
  rw [real_port,inner_smul_right,norm_smul,Complex.norm_I,one_mul,Complex.mul_re,
    Complex.I_re,Complex.I_im,zero_mul,one_mul,zero_sub,sub_eq_add_neg]

variable {I : Type*} (K : I → Op E)

def Tests : Prop :=
  (∀ u v : Ray E, ∀ i, ‖K i u‖^2 = ‖K i v‖^2) ∧
  (∀ u v : Ray E, ∀ i j, i ≠ j →
    both (K i u) (K j u) = both (K i v) (K j v) ∧
    shift (K i u) (K j u) = shift (K i v) (K j v))

theorem tests_iff : Tests K ↔ (∀ i j, ∃ c : ℂ, ∀ u : Ray E, ⟪K i u,K j u⟫_ℂ = c) := by
  constructor
  · rintro ⟨a,b⟩ i j
    by_cases e : Nonempty (Ray E)
    · obtain ⟨v⟩ := e
      refine ⟨⟪K i v,K j v⟫_ℂ,fun u => ?_⟩
      by_cases d : i = j
      · subst j
        rw [inner_self_eq_norm_sq_to_K,inner_self_eq_norm_sq_to_K,
          show ‖K i u‖ = ‖K i v‖ from
            (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp (a u v i)]
      obtain ⟨r,g⟩ := b u v i j d
      rw [real_port,real_port,a u v i,a u v j] at r
      rw [imag_port,imag_port,a u v i,a u v j] at g
      exact Complex.ext (add_left_cancel r) (sub_right_inj.mp g)
    exact ⟨0,fun u => (e ⟨u⟩).elim⟩
  intro h
  have a (u v : Ray E) (i : I) : ‖K i u‖^2 = ‖K i v‖^2 := by
    obtain ⟨_,e⟩ := h i i
    rw [← square,← square,e u,e v]
  refine ⟨a,?_⟩
  intro u v i j _
  obtain ⟨_,e⟩ := h i j
  rw [real_port,real_port,imag_port,imag_port,e u,e v,a u v i,a u v j]
  exact ⟨rfl,rfl⟩

namespace Packet

variable [CompleteSpace E] [Fintype I] (P : Packet I (Op E))

def Tested := Tests P.K

theorem intensities : P.Tested ↔ P.Silent := tests_iff P.K

end Packet
end SymmetryOrder.Intrinsic.Exchange
