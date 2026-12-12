import Mathlib

open scoped Classical

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 < n →
    let vertices := (Finset.univ : Finset (Fin n)).filter fun a =>
      1 < Nat.gcd a.val n ∧ ∃ p : ℕ, Nat.Prime p ∧ p ∣ n ∧ ¬ p ∣ a.val
    let dominatingSets := vertices.powerset.filter fun s =>
      ∀ a ∈ vertices, a ∈ s ∨
        ∃ b ∈ s, a ≠ b ∧ Nat.gcd (Nat.gcd a.val b.val) n = 1
    let coeff := fun j : ℕ => (dominatingSets.filter fun s => s.card = j).card
    ∃ m : ℕ, m ≤ vertices.card ∧
      (∀ j : ℕ, j < m → coeff j ≤ coeff (j + 1)) ∧
      (∀ j : ℕ, m ≤ j → j < vertices.card → coeff (j + 1) ≤ coeff j)
