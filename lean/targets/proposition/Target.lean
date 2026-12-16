import Mathlib

open Filter Asymptotics
open scoped ArithmeticFunction.sigma

def wishpool_target_prop : Prop :=
  let count : ℝ → ℝ := fun x =>
    ((Finset.Icc 1 ⌊x⌋₊ ×ˢ Finset.Icc 1 ⌊x⌋₊).filter fun (a, b) =>
      (↑(a + b) : ℝ) ≤ x ∧ σ 1 a + σ 1 b = σ 1 (a + b)).card
  ∃ c : ℝ, 0 < c ∧ count ~[atTop] (fun x : ℝ => c * x)
