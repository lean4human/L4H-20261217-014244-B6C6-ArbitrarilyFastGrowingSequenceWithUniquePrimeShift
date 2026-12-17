import Mathlib

def wishpool_target_prop : Prop :=
  ∀ g : ℕ → ℕ, ∃ a : ℕ → ℤ,
    StrictMono a ∧ (∀ k : ℕ, (g k : ℤ) < a k) ∧
      (∀ n : ℤ, (∀ k : ℕ, Nat.Prime ((n + a k).toNat)) ↔ n = 0)
