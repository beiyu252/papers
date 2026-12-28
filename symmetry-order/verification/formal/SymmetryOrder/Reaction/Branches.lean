import SymmetryOrder.Reaction.Hidden
import SymmetryOrder.Reaction.Family

noncomputable section

open Real Set

namespace SymmetryOrder.Reaction.Cell

/-!
# Realizing an invisible pair by two local solutions
-/

def stamp (D : Coupling) (x : Phase) : Image :=
  (x.1,x.2.1,(field D x).2.1,slopes D (field D x).2.2)

theorem Family.recorded {D : Coupling} {J : Set ℝ} {Ω : Type*} [MeasurableSpace Ω]
    (F : Family D J Ω) (a : Ω) {t : ℝ} (ht : t ∈ J) :
    record (metric (F.path a)) t = stamp D (F.path a t) := by
  have d := fun u hu => F.derivative a (t := u) hu
  rw [record_eq F.region d (F.admissible a) ht,image,slope_read F.region d (F.admissible a) ht,
    bending,(fstD (sndD (d t ht))).deriv]
  rfl

theorem realize {D : Coupling} (seed : Bool → Phase)
    (good : ∀ i, valid D (seed i)) (g : Function.Injective seed) :
    ∃ J : Set ℝ, ∃ F : Family D J Bool, 0 ∈ J ∧ ∀ a, F.path a 0 = seed a := by
  obtain ⟨x,ex,U,o,j,h,p,v⟩ := local_solution D (good true) 0
  obtain ⟨y,ey,W,m,l,k,q,w⟩ := local_solution D (good false) 0
  let z : Bool → ℝ → Phase := fun i => if i then x else y
  have e (i : Bool) : z i 0 = seed i := by cases i; exact ey; exact ex
  have a (i : Bool) (t : ℝ) (ht : t ∈ U ∩ W) : valid D (z i t) := by
    cases i
    · exact w _ ht.2
    · exact v _ ht.1
  have b (i : Bool) (t : ℝ) (ht : t ∈ U ∩ W) :
      HasDerivAt (z i) (field D (z i t)) t := by
    cases i
    · exact q _ ht.2
    · exact p _ ht.1
  have hk : (0:ℝ) ∈ U ∩ W := ⟨h,k⟩
  let F : Family D (U ∩ W) Bool :=
    { path := z
      port := fun _ => 0
      region := o.inter m
      interval := (j.ordConnected.inter l.ordConnected).isPreconnected
      evolves := fun i t ht => by simpa only [Pi.zero_apply,add_zero] using b i t ht
      isolated := fun _ _ _ => rfl
      periods := fun i t ht => (a i t ht).1
      initial := fun i => ⟨0,hk,a i _ hk⟩
      observable := fun _ _ => measurable_of_countable _
      extensional := fun i j he => g ((e i).symm.trans ((he hk).trans (e j))) }
  exact ⟨_,F,hk,e⟩

def start (D : Coupling) (y r : Tri) : Phase :=
  (y,(1,invVol y*(K D y).a,0),r)

theorem blind_start {D : Coupling} {y r : Tri} (q : positive y) (h : blind D y r)
    (p : norm2 r = 1) :
    valid D (start D y r) ∧ stamp D (start D y r) = stamp D (start D y 0) := by
  have e : density D y r = invVol y*(K D y).a := by
    rw [density,cell,Meter.mean,h.1,add_zero]
  have u : density D y 0 = density D y r := by
    rw [e]
    simp [density,cell,Meter.mean,inner3]
  have z : pressure D y 0 = pressure D y r := by
    have m := h.2.1
    simp only [slopes,Prod.mk_eq_zero] at m
    simp only [pressure,Meter.mean,m.1,m.2.1,m.2.2]
    simp [inner3]
  refine ⟨⟨q,p.le,?_⟩,?_⟩
  · simp [start,pair,e]
  · simp only [stamp,field,start,z,u,h.2.2]
    simp [turn,wedge,slopes,inner3]
    rfl

theorem realize_blind {D : Coupling} {y : Tri} (q : positive y) (h : ¬ rankTest D y) :
    ∃ J : Set ℝ, ∃ F : Family D J Bool, 0 ∈ J ∧
      (F.path true 0).1 = y ∧ (F.path true 0).2.2 = -(F.path false 0).2.2 ∧
      norm2 (F.path true 0).2.2 = 1 ∧
      record (metric (F.path true)) 0 = record (metric (F.path false)) 0 := by
  obtain ⟨r,p,b,c,n⟩ := antipodes h
  have w : norm2 (-r) = 1 := by simpa [sq_components] using p
  have a := blind_start q b p
  have d := blind_start q c w
  let seed : Bool → Phase := fun i => if i then start D y r else start D y (-r)
  have g : Function.Injective seed := by
    intro i j e
    have m := congrArg (fun x : Phase => x.2.2) e
    cases i <;> cases j <;> first | rfl | exact False.elim (n m) | exact False.elim (n m.symm)
  obtain ⟨J,F,v,t⟩ := realize (D := D) seed (by intro i; cases i; exact d.1; exact a.1) g
  refine ⟨J,F,v,?_⟩
  rw [F.recorded true v,F.recorded false v,t,t]
  exact ⟨rfl,neg_neg r |>.symm,p,a.2.trans d.2.symm⟩

end SymmetryOrder.Reaction.Cell
