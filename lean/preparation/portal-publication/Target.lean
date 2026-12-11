import Mathlib

def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 0 < d →
    let isPositive : Matrix (Fin d) (Fin d) ℂ → Prop := fun operator =>
      operator.IsHermitian ∧
        ∀ vector : Fin d → ℂ,
          0 ≤ (Finset.sum Finset.univ (fun row : Fin d =>
            star (vector row) * Finset.sum Finset.univ (fun column : Fin d =>
              operator row column * vector column))).re
    let feasible : ℕ → Prop := fun n =>
      0 < n ∧
        ∃ states : Fin n → Matrix (Fin d) (Fin d) ℂ,
          Function.Injective states ∧
          (∀ label, isPositive (states label) ∧ Matrix.trace (states label) = 1) ∧
          ∃ (m : ℕ) (effects : Fin m → Matrix (Fin d) (Fin d) ℂ)
            (candidates : Fin m → Finset (Fin n)),
            0 < m ∧
            (∀ outcome, isPositive (effects outcome)) ∧
            Finset.sum Finset.univ effects = 1 ∧
            ∀ outcome, (candidates outcome).card ≤ 2 ∧
              ∀ label, label ∉ candidates outcome →
                (Matrix.trace (states label * effects outcome)).re = 0
    feasible (3 * d / 2) ∧
      ∀ n : ℕ, feasible n → n ≤ 3 * d / 2
