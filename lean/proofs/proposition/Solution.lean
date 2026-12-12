import Target

private def RunCount.dropLast {r R : ℕ} (c : Fin (r + 1) → Fin (R + 1)) :
    Fin r → Fin (R + 1) := fun i => c i.castSucc

private theorem RunCount.dropLast_snoc {r R : ℕ} (p : Fin r → Fin (R + 1))
    (x : Fin (R + 1)) :
    dropLast (Fin.snoc (α := fun _ => Fin (R + 1)) p x) = p :=
  Fin.init_snoc (α := fun _ => Fin (R + 1)) x p

private def RunCount.prefixSum {r R : ℕ} (c : Fin r → Fin (R + 1)) (k : ℕ) : ℕ :=
  ∑ i : Fin r, if i.val < k then (c i).val else 0

private def RunCount.valid {r R : ℕ} (weight : ℕ → ℕ → ℕ) (u : Fin r → ℕ)
    (c : Fin r → Fin (R + 1)) : Prop :=
  ∀ i, (0 < (c i).val ∧ (c i).val % 2 = 1) ∧
    u i ≤ weight (prefixSum c i.val) (prefixSum c (i.val + 1))

private noncomputable def RunCount.ending {r R : ℕ}
    (weight : ℕ → ℕ → ℕ) (u : Fin r → ℕ) (b : ℕ) : Finset (Fin r → Fin (R + 1)) :=
  haveI := Classical.decPred (valid (R := R) weight u)
  Finset.univ.filter (fun c => valid weight u c ∧ prefixSum c r = b)

private def RunCount.step (weight : ℕ → ℕ → ℕ) (size a b : ℕ) : Prop :=
  a < b ∧ (b - a) % 2 = 1 ∧ size ≤ weight a b

private instance RunCount.decStep (weight : ℕ → ℕ → ℕ) (size a b : ℕ) :
    Decidable (step weight size a b) :=
  inferInstanceAs (Decidable (a < b ∧ (b - a) % 2 = 1 ∧ size ≤ weight a b))

private theorem RunCount.init_prefix {r R k : ℕ} (c : Fin (r + 1) → Fin (R + 1))
    (hk : k ≤ r) : prefixSum (RunCount.dropLast c) k = prefixSum c k := by
  rw [prefixSum, prefixSum, Fin.sum_univ_castSucc]
  simp [RunCount.dropLast, Nat.not_lt_of_ge hk]

private theorem RunCount.total_prefix {r R : ℕ} (c : Fin (r + 1) → Fin (R + 1)) :
    prefixSum c (r + 1) = prefixSum (RunCount.dropLast c) r + (c (Fin.last r)).val := by
  rw [prefixSum, prefixSum, Fin.sum_univ_castSucc]
  simp [RunCount.dropLast]

private theorem RunCount.init_valid {r R : ℕ} {w : ℕ → ℕ → ℕ} {u : Fin (r + 1) → ℕ}
    {c : Fin (r + 1) → Fin (R + 1)} (hc : valid w u c) :
    valid w (fun i => u i.castSucc) (RunCount.dropLast c) := by
  intro i
  rw [init_prefix c (by omega), init_prefix c (by omega)]
  exact hc i.castSucc

private theorem RunCount.last_step {r R b : ℕ} {w : ℕ → ℕ → ℕ} {u : Fin (r + 1) → ℕ}
    {c : Fin (r + 1) → Fin (R + 1)} (hc : c ∈ ending (R := R) w u b) :
    step w (u (Fin.last r)) (prefixSum (RunCount.dropLast c) r) b := by
  have hh : valid w u c ∧ prefixSum c (r + 1) = b := by simpa [ending] using hc
  have hl := hh.1 (Fin.last r)
  simp only [Fin.val_last] at hl
  rw [← init_prefix c (Nat.le_refl _), total_prefix c] at hl
  have he := hh.2
  rw [total_prefix] at he
  dsimp [step]
  refine ⟨by omega, ?_, ?_⟩
  · rw [show b - prefixSum (RunCount.dropLast c) r = (c (Fin.last r)).val by omega]
    exact hl.1.2
  · simpa only [he] using hl.2

private theorem RunCount.fiber_card {r R : ℕ} (w : ℕ → ℕ → ℕ) (u : Fin (r + 1) → ℕ)
    (a b : Fin (R + 1)) :
    ((ending (R := R) w u b.val).filter
      (fun c => prefixSum (RunCount.dropLast c) r = a.val)).card =
      if step w (u (Fin.last r)) a.val b.val then
        (ending (R := R) w (fun i => u i.castSucc) a.val).card else 0 := by
  classical
  by_cases hs : step w (u (Fin.last r)) a.val b.val
  · rw [ite_eq_left hs]
    let x : Fin (R + 1) := ⟨b.val - a.val, lt_of_le_of_lt (Nat.sub_le ..) b.isLt⟩
    refine Finset.card_bij' (fun c _ => RunCount.dropLast c) (fun c _ => Fin.snoc (α := fun _ => Fin (R + 1)) c x) ?_ ?_ ?_ ?_
    · intro c hc
      obtain ⟨hc, ha⟩ := Finset.mem_filter.mp hc
      have hh : valid w u c ∧ prefixSum c (r + 1) = b.val := by simpa [ending] using hc
      simpa [ending] using And.intro (init_valid hh.1) ha
    · intro c hc
      have hh : valid w (fun i => u i.castSucc) c ∧ prefixSum c r = a.val := by
        simpa [ending] using hc
      have hbefore : prefixSum (RunCount.dropLast (Fin.snoc (α := fun _ => Fin (R + 1)) c x)) r = a.val := by
        simpa only [dropLast_snoc] using hh.2
      have htotal : prefixSum (Fin.snoc (α := fun _ => Fin (R + 1)) c x) (r + 1) = b.val := by
        rw [total_prefix, hbefore, Fin.snoc_last]
        dsimp [x]
        exact Nat.add_sub_of_le hs.1.le
      have hvalid : valid w u (Fin.snoc (α := fun _ => Fin (R + 1)) c x) := by
        intro i
        refine Fin.lastCases ?_ (fun j => ?_) i
        · simp only [Fin.snoc_last, Fin.val_last, ← init_prefix _ (Nat.le_refl _),
            hbefore, htotal]
          exact ⟨⟨Nat.sub_pos_of_lt hs.1, hs.2.1⟩, hs.2.2⟩
        · have hj : j.val < r := j.isLt
          have h₁ : j.castSucc.val ≤ r := Nat.le_of_lt hj
          have h₂ : j.castSucc.val + 1 ≤ r := hj
          rw [← init_prefix _ h₁, ← init_prefix _ h₂]
          simpa only [Fin.snoc_castSucc, Fin.val_castSucc, dropLast_snoc] using hh.1 j
      exact Finset.mem_filter.mpr ⟨by simpa [ending] using And.intro hvalid htotal, hbefore⟩
    · intro c hc
      obtain ⟨hc, ha⟩ := Finset.mem_filter.mp hc
      have he : prefixSum c (r + 1) = b.val := by
        exact ((Finset.mem_filter.mp hc).2).2
      rw [total_prefix, ha] at he
      have hx : x = c (Fin.last r) := by
        apply Fin.ext
        dsimp [x]
        omega
      rw [hx]
      exact Fin.snoc_init_self c
    · intro c _
      exact dropLast_snoc c x
  · rw [ite_eq_right hs]
    apply Finset.card_eq_zero.mpr
    apply Finset.eq_empty_iff_forall_notMem.mpr
    intro c hc
    obtain ⟨hc, ha⟩ := Finset.mem_filter.mp hc
    exact hs (ha ▸ last_step hc)

private theorem RunCount.ending_succ {r R : ℕ} (w : ℕ → ℕ → ℕ) (u : Fin (r + 1) → ℕ)
    (b : Fin (R + 1)) :
    (ending (R := R) w u b.val).card =
      ∑ a : Fin (R + 1), if step w (u (Fin.last r)) a.val b.val then
        (ending (R := R) w (fun i => u i.castSucc) a.val).card else 0 := by
  classical
  rw [Fin.sum_univ_eq_sum_range
    (f := fun a => if step w (u (Fin.last r)) a b.val then
        (ending (R := R) w (fun i => u i.castSucc) a).card else 0)]
  rw [Finset.card_eq_sum_card_fiberwise (f := fun c : Fin (r + 1) → Fin (R + 1) =>
    prefixSum (RunCount.dropLast c) r) (t := Finset.range (R + 1))]
  · apply Finset.sum_congr rfl
    intro a ha
    exact fiber_card w u ⟨a, Finset.mem_range.mp ha⟩ b
  · intro c hc
    have hs := last_step (show c ∈ ending (R := R) w u b.val from hc)
    exact Finset.mem_range.mpr (hs.1.trans b.isLt)

private theorem RunCount.ending_zero {R : ℕ} (w : ℕ → ℕ → ℕ)
    (u : Fin 0 → ℕ) (b : Fin (R + 1)) :
    (ending (R := R) w u b.val).card = if b.val = 0 then 1 else 0 := by
  classical
  by_cases hb : b.val = 0 <;> simp [ending, valid, prefixSum, hb, eq_comm]

private theorem RunCount.fold_eq {r R : ℕ} (w : ℕ → ℕ → ℕ) (u : Fin r → ℕ)
    (b : Fin (R + 1)) :
    (List.ofFn u).foldl (fun prev size b =>
      ∑ a : Fin (R + 1), if step w size a.val b.val then prev a else 0)
      (fun b => if b.val = 0 then 1 else 0) b = (ending (R := R) w u b.val).card := by
  induction r generalizing b with
  | zero => simpa using (ending_zero w u b).symm
  | succ r ih =>
    rw [List.ofFn_succ', List.concat_eq_append, List.foldl_append]
    simp only [List.foldl_cons, List.foldl_nil]
    rw [ending_succ w u]
    apply Finset.sum_congr rfl
    intro a _
    rw [ih]

private theorem RunCount.sum_endings {r R : ℕ} (w : ℕ → ℕ → ℕ) (u : Fin r → ℕ) :
    haveI := Classical.decPred (valid (R := R) w u)
    (Finset.univ.filter (fun c : Fin r → Fin (R + 1) =>
      valid w u c ∧ prefixSum c r ≤ R)).card =
        ∑ b : Fin (R + 1), (ending (R := R) w u b.val).card := by
  classical
  rw [Fin.sum_univ_eq_sum_range (f := fun b => (ending (R := R) w u b).card)]
  rw [Finset.card_eq_sum_card_fiberwise (f := fun c : Fin r → Fin (R + 1) =>
    prefixSum c r) (t := Finset.range (R + 1))]
  · apply Finset.sum_congr rfl
    intro b hb
    congr 1
    ext c
    have hle : b ≤ R := Nat.lt_succ_iff.mp (Finset.mem_range.mp hb)
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, ending]
    constructor
    · rintro ⟨⟨h, _⟩, he⟩
      exact ⟨h, he⟩
    · rintro ⟨h, he⟩
      exact ⟨⟨h, he ▸ hle⟩, he⟩
  · intro c hc
    exact Finset.mem_range.mpr (Nat.lt_succ_of_le (Finset.mem_filter.mp hc).2.2)

theorem wishpool_solution : wishpool_target_prop := by
  classical
  intro r R u v _ _ _ _
  dsimp only
  let weight : ℕ → ℕ → ℕ := fun a b =>
    ∑ j : Fin R, if a ≤ j.val ∧ j.val < b ∧ j.val % 2 = a % 2 then v j else 0
  have h := RunCount.sum_endings (R := R) weight u
  simp_rw [← RunCount.fold_eq] at h
  convert h using 1
  · apply congrArg Finset.card
    apply Finset.ext
    intro c
    change c ∈ Finset.univ.filter (fun c : Fin r → Fin (R + 1) =>
        (∀ i, 0 < (c i).val ∧ (c i).val % 2 = 1) ∧ RunCount.prefixSum c r ≤ R ∧
          (∀ i, u i ≤ weight (RunCount.prefixSum c i.val)
            (RunCount.prefixSum c (i.val + 1)))) ↔
      c ∈ Finset.univ.filter (fun c => RunCount.valid weight u c ∧ RunCount.prefixSum c r ≤ R)
    rw [Finset.mem_filter, Finset.mem_filter]
    simp only [Finset.mem_univ, true_and, RunCount.valid, RunCount.prefixSum]
    exact ⟨fun ⟨hc, ht, hw⟩ => ⟨fun i => ⟨hc i, hw i⟩, ht⟩,
      fun ⟨hc, ht⟩ => ⟨fun i => (hc i).1, ht, fun i => (hc i).2⟩⟩
  · rfl
