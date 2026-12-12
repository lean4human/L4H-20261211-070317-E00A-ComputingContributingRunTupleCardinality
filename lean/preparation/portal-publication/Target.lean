import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact ∀ (r R : ℕ) (u : Fin r → ℕ) (v : Fin R → ℕ),
    0 < r →
    (∀ i, 0 < u i) →
    (∀ j, 0 < v j) →
    (R = 0 ∨ R % 2 = r % 2) →
    let weight : ℕ → ℕ → ℕ := fun a b =>
      Finset.sum (Finset.univ : Finset (Fin R)) (fun j =>
        if a ≤ j.val ∧ j.val < b ∧ j.val % 2 = a % 2 then v j else 0)
    let prefixSum : (Fin r → Fin (R + 1)) → ℕ → ℕ := fun c k =>
      Finset.sum (Finset.univ : Finset (Fin r)) (fun i =>
        if i.val < k then (c i).val else 0)
    let contributing : Finset (Fin r → Fin (R + 1)) :=
      (Finset.univ : Finset (Fin r → Fin (R + 1))).filter (fun c =>
        (∀ i, 0 < (c i).val ∧ (c i).val % 2 = 1) ∧
        prefixSum c r ≤ R ∧
        (∀ i, u i ≤ weight (prefixSum c i.val) (prefixSum c (i.val + 1))))
    let counts : Fin (R + 1) → ℕ :=
      (List.ofFn u).foldl
        (fun (prev : Fin (R + 1) → ℕ) size =>
          fun b =>
            Finset.sum (Finset.univ : Finset (Fin (R + 1))) (fun a =>
              if a.val < b.val ∧ (b.val - a.val) % 2 = 1 ∧
                size ≤ weight a.val b.val then prev a else 0))
        (fun b => if b.val = 0 then 1 else 0)
    contributing.card = Finset.sum (Finset.univ : Finset (Fin (R + 1))) counts
