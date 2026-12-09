import Mathlib

open scoped BigOperators

def QuesneKCCoefficients.System (m : ℕ) (Q κ : ℝ) (a : ℕ → ℝ) : Prop :=
  ((m : ℝ) + 1) * a 0 - a 1 = 1 ∧
  (m : ℝ) * Q * a 0 - Q * a 1 -
    (∑ k ∈ Finset.Icc 1 (m / 2), a (2 * k)) = 0 ∧
  (∀ k ∈ Finset.Icc 1 ((m - 1) / 2),
    ((m : ℝ) - 2 * (k : ℝ)) * a (2 * k) -
      Q * a (2 * k + 1) -
      (∑ l ∈ Finset.Icc (k + 1) (m / 2), a (2 * l)) = 0) ∧
  (∀ k ∈ Finset.Icc 1 (m / 2 - 1),
    κ * ((m : ℝ) + 1 - 2 * (k : ℝ)) * a (2 * k - 1) -
      Q * a (2 * k) -
      κ * ((m : ℝ) + 1 - 2 * (k : ℝ)) * a (2 * k + 1) = 0) ∧
  ((1 - (-1 : ℝ) ^ m) / 2) *
      (2 * κ * a (m - 2) - Q * a (m - 1) - 2 * κ * a m) +
    ((1 + (-1 : ℝ) ^ m) / 2) *
      (κ * a (m - 1) - Q * a m) = 0

noncomputable def QuesneKCCoefficients.series (n : ℕ) (d : ℕ → ℝ) (Q κ : ℝ) : ℝ :=
  Q ^ (2 * n) +
    ∑ j ∈ Finset.Icc 1 n,
      d j * κ ^ j * Q ^ (2 * (n - j))

noncomputable def QuesneKCCoefficients.delta (μ : ℕ) (b : ℕ → ℝ) (Q κ : ℝ) : ℝ :=
  QuesneKCCoefficients.series μ b Q κ

def QuesneKCCoefficients.OddForm (μ : ℕ) (Q κ : ℝ)
    (b : ℕ → ℝ) (c : ℕ → ℕ → ℝ) (a : ℕ → ℝ) : Prop :=
  a 0 =
    (∏ r ∈ Finset.range μ,
      (Q ^ 2 + 4 * ((r : ℝ) + 1) ^ 2 * κ)) /
      QuesneKCCoefficients.delta μ b Q κ ∧
  (∀ k, 1 ≤ k → k ≤ μ →
    a (2 * k) =
      (((2 * μ + 1).factorial : ℝ) /
        ((2 * μ - 2 * k + 1).factorial : ℝ)) *
      κ ^ k * Q *
      (∏ r ∈ Finset.range (μ - k),
        (Q ^ 2 + 4 * ((r : ℝ) + 1) ^ 2 * κ)) /
      QuesneKCCoefficients.delta μ b Q κ) ∧
  (∀ k, k ≤ μ →
    a (2 * k + 1) =
      (((2 * μ + 1).factorial : ℝ) /
        ((2 * μ - 2 * k).factorial : ℝ)) *
      κ ^ k * QuesneKCCoefficients.series (μ - k) (c k) Q κ /
      QuesneKCCoefficients.delta μ b Q κ)

def QuesneKCCoefficients.EvenForm (μ : ℕ) (Q κ : ℝ)
    (b : ℕ → ℝ) (c : ℕ → ℕ → ℝ) (a : ℕ → ℝ) : Prop :=
  a 0 =
    (∏ r ∈ Finset.range μ,
      (Q ^ 2 + (2 * (r : ℝ) + 1) ^ 2 * κ)) /
      QuesneKCCoefficients.delta μ b Q κ ∧
  (∀ k, 1 ≤ k → k ≤ μ →
    a (2 * k) =
      (((2 * μ).factorial : ℝ) /
        ((2 * μ - 2 * k).factorial : ℝ)) *
      κ ^ k * Q *
      (∏ r ∈ Finset.range (μ - k),
        (Q ^ 2 + (2 * (r : ℝ) + 1) ^ 2 * κ)) /
      QuesneKCCoefficients.delta μ b Q κ) ∧
  (∀ k, k < μ →
    a (2 * k + 1) =
      (((2 * μ).factorial : ℝ) /
        ((2 * μ - 2 * k - 1).factorial : ℝ)) *
      κ ^ k * Q ^ 2 *
      QuesneKCCoefficients.series (μ - k - 1) (c k) Q κ /
      QuesneKCCoefficients.delta μ b Q κ)

def QuesneKCCoefficients.ClosedForms (m : ℕ) (Q κ : ℝ)
    (b : ℕ → ℝ) (c : ℕ → ℕ → ℝ) (a : ℕ → ℝ) : Prop :=
  (m % 2 = 1 → QuesneKCCoefficients.OddForm (m / 2) Q κ b c a) ∧
  (m % 2 = 0 → QuesneKCCoefficients.EvenForm (m / 2) Q κ b c a)

def QuesneKCCoefficients.PositiveConstants (m : ℕ)
    (b : ℕ → ℝ) (c : ℕ → ℕ → ℝ) : Prop :=
  (∀ j ∈ Finset.Icc 1 (m / 2), 0 < b j) ∧
  (∀ k, k ≤ (m - 1) / 2 →
    ∀ j ∈ Finset.Icc 1 ((m - 1) / 2 - k), 0 < c k j)

def wishpool_target_prop : Prop :=
  ∀ m : ℕ, 2 ≤ m →
    ∃ b : ℕ → ℝ, ∃ c : ℕ → ℕ → ℝ,
      QuesneKCCoefficients.PositiveConstants m b c ∧
      ∀ Q κ : ℝ, 0 < Q → 0 < κ →
        (∃ a : ℕ → ℝ, QuesneKCCoefficients.System m Q κ a) ∧
        (∀ a : ℕ → ℝ,
          QuesneKCCoefficients.System m Q κ a → QuesneKCCoefficients.ClosedForms m Q κ b c a) ∧
        (∀ a a' : ℕ → ℝ,
          QuesneKCCoefficients.System m Q κ a →
          QuesneKCCoefficients.System m Q κ a' →
          ∀ i : ℕ, i ≤ m → a i = a' i)
