/-!
# Insertion sort

A sorting function is correct when its output is sorted and is a
permutation of its input.
-/

namespace VerifiedAlgorithms.InsertionSort

/-- `l` is in non-decreasing order. -/
def Sorted (l : List Nat) : Prop := l.Pairwise (· ≤ ·)

/-- Insert `x` before the first element that is `≥ x`. -/
def insert (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: insert x ys

def insertionSort : List Nat → List Nat
  | [] => []
  | x :: xs => insert x (insertionSort xs)

theorem insert_perm (x : Nat) (l : List Nat) : (insert x l).Perm (x :: l) := by
  induction l with
  | nil => simp [insert]
  | cons y ys ih =>
    unfold insert
    split
    · exact List.Perm.refl _
    · exact (ih.cons y).trans (List.Perm.swap x y ys)

theorem insertionSort_perm (l : List Nat) : (insertionSort l).Perm l := by
  induction l with
  | nil => simp [insertionSort]
  | cons x xs ih => exact (insert_perm x _).trans (ih.cons x)

theorem insert_sorted (x : Nat) {l : List Nat} (h : Sorted l) : Sorted (insert x l) := by
  induction l with
  | nil => simp [insert, Sorted]
  | cons y ys ih =>
    simp only [Sorted, List.pairwise_cons] at h ih ⊢
    obtain ⟨hy, hys⟩ := h
    unfold insert
    split
    · rename_i hxy
      simp only [List.pairwise_cons, List.mem_cons]
      refine ⟨?_, hy, hys⟩
      rintro z (rfl | hz)
      · exact hxy
      · exact Nat.le_trans hxy (hy z hz)
    · rename_i hxy
      simp only [List.pairwise_cons]
      refine ⟨?_, ih hys⟩
      intro z hz
      cases List.mem_cons.mp ((insert_perm x ys).mem_iff.mp hz) with
      | inl h => omega
      | inr h => exact hy z h

theorem insertionSort_sorted (l : List Nat) : Sorted (insertionSort l) := by
  induction l with
  | nil => simp [insertionSort, Sorted]
  | cons x xs ih => exact insert_sorted x ih

/-- **Correctness of insertion sort.** -/
theorem insertionSort_correct (l : List Nat) :
    Sorted (insertionSort l) ∧ (insertionSort l).Perm l :=
  ⟨insertionSort_sorted l, insertionSort_perm l⟩

end VerifiedAlgorithms.InsertionSort
