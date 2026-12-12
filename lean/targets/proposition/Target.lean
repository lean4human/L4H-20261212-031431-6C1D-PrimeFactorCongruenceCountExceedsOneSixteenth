import Mathlib

def wishpool_target_prop : Prop :=
  ∀ x : ℝ, (99 : ℝ) ≤ x →
    x / 16 <
      (((Finset.Icc (1 : ℕ) ⌊x⌋₊).filter
        (fun (k : ℕ) => (16 : ℤ) ∣ ((k : ℤ) - ((Nat.primeFactorsList k).length : ℤ)))).card : ℝ)
