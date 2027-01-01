import Unified.HamiltonMode

/-! Transport on an arbitrary regular compact time interval. The inverse
is computed by symplectic pairings with the two evolved basis vectors. -/
noncomputable section
namespace Unified.Slab
open Set

variable {a b : ℝ} {r k : ℝ → ℝ}

structure Frame (r k : ℝ → ℝ) (a b : ℝ) where
  u : ℝ → Plane
  v : ℝ → Plane
  left : Mode r k a b u
  right : Mode r k a b v
  e : u a = (1,0)
  f : v a = (0,1)

theorem build (cr : ContinuousOn r (Icc a b)) (ck : ContinuousOn k (Icc a b))
    (ab : a ≤ b) : Nonempty (Frame r k a b) := by
  obtain ⟨u,e,hu⟩ := cauchy cr ck ab (1,0)
  obtain ⟨v,f,hv⟩ := cauchy cr ck ab (0,1)
  exact ⟨u,v,hu,hv,e,f⟩

variable (F : Frame r k a b) {t : ℝ}

def push (F : Frame r k a b) (t : ℝ) : Plane →ₗ[ℝ] Plane where
  toFun x := x.1 • F.u t + x.2 • F.v t
  map_add' x y := by simp only [Prod.fst_add,Prod.snd_add,add_smul]; abel
  map_smul' a x := by simp only [Prod.smul_fst,Prod.smul_snd,smul_eq_mul,mul_smul,
    smul_add,RingHom.id_apply]

def pull (F : Frame r k a b) (t : ℝ) : Plane →ₗ[ℝ] Plane where
  toFun y := (bracket y (F.v t),bracket (F.u t) y)
  map_add' x y := by ext <;> simp [bracket] <;> ring
  map_smul' a x := by ext <;> simp [bracket] <;> ring

theorem initial (x : Plane) : push F a x = x := by
  change x.1 • F.u a + x.2 • F.v a = x
  rw [F.e,F.f]
  ext <;> simp

theorem evolved (x : Plane) : Mode r k a b (fun t => push F t x) := by
  intro t ht
  have l := (F.left t ht).const_smul x.1
  have g := (F.right t ht).const_smul x.2
  change HasDerivWithinAt (fun s => x.1 • F.u s + x.2 • F.v s)
    (field r k t (x.1 • F.u t + x.2 • F.v t)) _ _
  rw [map_add,map_smul,map_smul]
  exact l.add g

theorem area (ht : t ∈ Icc a b) : bracket (F.u t) (F.v t) = 1 := by
  rw [wronskian F.left F.right (left_mem_Icc.mpr (ht.1.trans ht.2)) ht,F.e,F.f]
  norm_num [bracket]

theorem preserves (ht : t ∈ Icc a b) (x y : Plane) :
    bracket (push F t x) (push F t y) = bracket x y := by
  have w := wronskian (evolved F x) (evolved F y) (left_mem_Icc.mpr (ht.1.trans ht.2)) ht
  simpa only [initial] using w

theorem reconstruction {z : ℝ → Plane} (hz : Mode r k a b z) (ht : t ∈ Icc a b) :
    pull F t (z t) = z a := by
  have ha := left_mem_Icc.mpr (ht.1.trans ht.2)
  change (bracket (z t) (F.v t),bracket (F.u t) (z t)) = _
  rw [wronskian hz F.right ha ht,wronskian F.left hz ha ht,F.e,F.f]
  simp [bracket]

theorem left_inverse (ht : t ∈ Icc a b) (x : Plane) : pull F t (push F t x) = x :=
  (reconstruction F (evolved F x) ht).trans (initial F x)

theorem right_inverse (ht : t ∈ Icc a b) (x : Plane) : push F t (pull F t x) = x := by
  have h := area F ht
  change bracket x (F.v t) • F.u t + bracket (F.u t) x • F.v t = x
  unfold bracket at *
  ext <;> simp only [Prod.fst_add,Prod.snd_add,Prod.smul_fst,Prod.smul_snd,smul_eq_mul]
  · linear_combination x.1 * h
  · linear_combination x.2 * h

theorem determined (z : ℝ → Plane) (hz : Mode r k a b z) (ht : t ∈ Icc a b) :
    z t = push F t (z a) := by
  rw [← reconstruction F hz ht,right_inverse F ht]

end Unified.Slab
