import Mathlib

open Matrix
open scoped BigOperators ENNReal NNReal Matrix.Norms.Operator

/-- Spectral radius after extending the matrix entries to the complex numbers. -/
noncomputable def BanerjeeChaudhury2025.rho {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : ℝ :=
  (spectralRadius ℂ (A.map (algebraMap ℝ ℂ))).toReal

noncomputable def BanerjeeChaudhury2025.P {n : ℕ}
    (W B : Matrix (Fin n) (Fin n) ℝ) (t : ℝ) :=
  W * (1 - t • B)

noncomputable def BanerjeeChaudhury2025.R {n : ℕ}
    (W B : Matrix (Fin n) (Fin n) ℝ) (t : ℝ) :=
  1 - W + (1 + t • B)⁻¹ * (2 • W - 1)

def BanerjeeChaudhury2025.Admissible {n : ℕ}
    (W B : Matrix (Fin n) (Fin n) ℝ) (pi : Fin n → ℝ) : Prop :=
  ¬ W.IsSymm ∧ W ∈ rowStochastic ℝ (Fin n) ∧ W.IsPrimitive ∧
  B ≠ 0 ∧ B.IsSymm ∧ B.PosSemidef ∧
  (∀ i, 0 < pi i) ∧ (∑ i, pi i) = 1 ∧ pi ᵥ* W = pi ∧
  (∀ i, (B *ᵥ 1) i ≤ BanerjeeChaudhury2025.rho B) ∧ 0 < dotProduct pi (B *ᵥ 1)

/-- Conjecture 1.1 with invertibility stated explicitly for the second operator. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 0 < n → ∀ (W B : Matrix (Fin n) (Fin n) ℝ) (pi : Fin n → ℝ),
    BanerjeeChaudhury2025.Admissible W B pi →
      ∀ t : ℝ, 0 < t → t < 2 / BanerjeeChaudhury2025.rho B →
        IsUnit (1 + t • B) ∧ BanerjeeChaudhury2025.rho (BanerjeeChaudhury2025.P W B t) < 1 ∧
          BanerjeeChaudhury2025.rho (BanerjeeChaudhury2025.R W B t) < 1
