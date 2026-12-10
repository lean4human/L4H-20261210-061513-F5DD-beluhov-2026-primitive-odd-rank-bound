import Mathlib.Data.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-- An integer interval containing the seed indices. -/
def BeluhovOddRank.IsIndexInterval (I : Set ℤ) (n : ℕ) : Prop :=
  (∀ x y z : ℤ, x ∈ I → z ∈ I → x ≤ y → y ≤ z → y ∈ I) ∧
    ∀ i : ℤ, 0 ≤ i → i < (n : ℤ) → i ∈ I

/-- The recurrence on windows contained in the index interval. -/
def BeluhovOddRank.SatisfiesRecurrence
    (I : Set ℤ) (s : ℤ → ℂ) (n₁ n₂ n₃ : ℕ) (a₁ a₂ a₃ : ℂ) : Prop :=
  let n : ℤ := ((n₁ + n₂ + n₃ : ℕ) : ℤ)
  ∀ i : ℤ, i ∈ I → i + n ∈ I →
    s i * s (i + n) =
      a₁ * s (i + (n₁ : ℤ)) * s (i + ((n₂ + n₃ : ℕ) : ℤ)) +
      a₂ * s (i + (n₂ : ℤ)) * s (i + ((n₃ + n₁ : ℕ) : ℤ)) +
      a₃ * s (i + (n₃ : ℤ)) * s (i + ((n₁ + n₂ : ℕ) : ℤ))

/-- Vanishing of every half-diamond minor of the given size in the matrix of products. -/
def BeluhovOddRank.HalfDiamondMinorsVanish (I : Set ℤ) (s : ℤ → ℂ) (size : ℕ) : Prop :=
  ∀ d e : Fin size → ℤ,
    Function.Injective d →
    Function.Injective e →
    (∀ u v, d u % 2 = e v % 2) →
    ((∀ u v, d u % 4 = d v % 4) ∨ (∀ u v, e u % 4 = e v % 4)) →
    (∀ u v, (d u + e v) / 2 ∈ I ∧ (e v - d u) / 2 ∈ I) →
    (Matrix.of (fun u v => s ((d u + e v) / 2) * s ((e v - d u) / 2))).det = 0

/-- Beluhov's Conjecture 2 for complex Gale–Robinson sequences. -/
def wishpool_target_prop : Prop :=
  ∀ (m n₁ n₂ n₃ : ℕ) (I : Set ℤ) (s : ℤ → ℂ) (a₁ a₂ a₃ : ℂ),
    0 < n₁ → 0 < n₂ → 0 < n₃ →
    n₁ + n₂ + n₃ = 2 * m + 3 →
    Nat.gcd (Nat.gcd n₁ n₂) n₃ = 1 →
    BeluhovOddRank.IsIndexInterval I (n₁ + n₂ + n₃) →
    (∀ i ∈ I, s i ≠ 0) →
    BeluhovOddRank.SatisfiesRecurrence I s n₁ n₂ n₃ a₁ a₂ a₃ →
    BeluhovOddRank.HalfDiamondMinorsVanish I s (2 ^ m + 1)
