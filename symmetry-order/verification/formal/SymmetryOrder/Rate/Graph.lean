import SymmetryOrder.Rate.Slice
import SymmetryOrder.Prediction.Projection

noncomputable section

open Set
open scoped RealInnerProductSpace

namespace SymmetryOrder.Rate

/-!
# A rate that acts on scores

The fixed scores are the graph of an arbitrary real linear map,
possibly noncommuting with other detectors. No simultaneous diagonal
basis is required. In a Hilbert representation the closed graph is
the fixed space of orthogonal reflection in that subspace.
-/

variable {A B C : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup C]
    [Module ℝ A] [Module ℝ B] [Module ℝ C]

def graph (X : A →ₗ[ℝ] A) (l : ℝ) : AddSubgroup (A × A) where
  carrier := {p | p.2 = l • X p.1}
  zero_mem' := by simp
  add_mem' := by
    rintro ⟨a,b⟩ ⟨c,d⟩ (h : b = _) (k : d = _)
    change b+d = l • X (a+c)
    rw [h,k,map_add,smul_add]
  neg_mem' := by
    rintro ⟨a,b⟩ (h : b = _)
    change -b = l • X (-a)
    rw [h,map_neg,smul_neg]

def coherent (P : Experiment A) (X : A →ₗ[ℝ] A) (l : ℝ) := P.pair.sym (graph X l)
def remainder (P : Experiment A) (X : A →ₗ[ℝ] A) (l : ℝ) := P.pair.ord (graph X l)

theorem partition (P : Experiment A) (X : A →ₗ[ℝ] A) (l : ℝ) :
    coherent P X l + remainder P X l = P.I :=
  (P.pair.decompose _).trans P.all_scores

theorem transported {P : Experiment A} {Q : Experiment B} {U : Experiment C}
    (s : Slice P Q) (r : Slice P U) (p : Quadratic P) (hs : s.dense) (hr : r.dense)
    (X : B →ₗ[ℝ] B) (Y : C →ₗ[ℝ] C) (l k : ℝ) :
    coherent Q X l + remainder Q X l = coherent U Y k + remainder U Y k := by
  rw [partition,partition,Experiment.I,Experiment.I,s.full p hs,r.full p hr]

theorem scalar_graph (x l : ℝ) :
    graph (x • (LinearMap.id : A →ₗ[ℝ] A)) l = Experiment.line A 1 (l*x) := by
  ext ⟨a,b⟩
  change b = l • (x • a) ↔ ∃ c, (a,b) = ((1:ℝ) • c,(l*x) • c)
  simp [smul_smul]

structure Representation {A : Type*} [AddCommGroup A] [Module ℝ A] (P : Experiment A) (E : Type*) [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] where
  j : A →ₗ[ℝ] E
  d : E
  dense : DenseRange j
  signal : ∀ a : A, P.trial.signal a = inner ℝ d (j a)
  noise : ∀ a : A, P.trial.cost a = (norm (j a)) ^ (2 : ℕ)

namespace Representation

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

variable {P : Experiment A} (R : Representation P E) (X : A →ₗ[ℝ] A)

def loss (l : ℝ) (a : A) := (‖R.d-R.j a‖^2+l^2*‖R.j (X a)‖^2)/2

theorem size : P.I = ‖R.d‖^2/2 :=
  congrArg (· / 2) (P.trial.dense_total R.j R.d R.signal R.noise R.dense)

theorem loss_eq (l : ℝ) (a : A) :
    P.pair.gain (a,l • X a) = P.I-R.loss X l a := by
  rw [P.pooled,P.trial.distance R.j R.d R.signal R.noise,P.quadratic,R.noise,R.size,loss]
  ring

theorem upper (l : ℝ) (a : A) : remainder P X l ≤ R.loss X l a := by
  have h := P.pair.test (graph X l) (show (a,l • X a) ∈ graph X l from rfl)
  change P.pair.gain _ ≤ coherent P X l at h
  rw [R.loss_eq] at h
  linarith [partition P X l]

theorem lower (l b : ℝ) (h : ∀ a, b ≤ R.loss X l a) : b ≤ remainder P X l := by
  have he : coherent P X l ≤ P.I-b := by
    apply Prediction.Trial.sym_le
    rintro ⟨a,c⟩ (e : c = l • X a)
    rw [e,R.loss_eq]
    linarith [h a]
  linarith [partition P X l]

theorem infimum (l : ℝ) : IsGLB (range (R.loss X l)) (remainder P X l) := by
  constructor
  · rintro _ ⟨a,rfl⟩
    exact R.upper X l a
  · intro b h
    exact R.lower X l b (fun a => h (mem_range_self a))

end Representation

end SymmetryOrder.Rate
