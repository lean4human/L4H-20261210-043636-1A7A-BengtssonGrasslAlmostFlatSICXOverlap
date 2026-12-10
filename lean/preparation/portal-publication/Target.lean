import Mathlib

open Matrix
open scoped BigOperators ComplexConjugate

/-- The rescaling in Eqs. (4) and (5). -/
noncomputable def almostFlatSICNormalize (d : ℕ) (v : ZMod d → ℂ) : ZMod d → ℂ :=
  (((Real.sqrt ((d : ℝ) + 1 + Real.sqrt ((d : ℝ) + 1)) : ℝ) : ℂ)⁻¹) • v

/-- The almost flat ansatz, with the positive imaginary square root at index zero. -/
def almostFlatSICAnsatz (d : ℕ) [NeZero d] (v : ZMod d → ℂ) : Prop :=
  v 0 = Complex.I * (Real.sqrt (Real.sqrt ((d : ℝ) + 1) + 2) : ℂ) ∧
    ∀ j : ZMod d, j ≠ 0 → ‖v j‖ = 1 ∧ v (-j) = -conj (v j)

/-- Unit normalization and the Weyl overlap moduli of Eq. (3). -/
def almostFlatSICFiducial (d : ℕ) [NeZero d] (ψ : ZMod d → ℂ) : Prop :=
  star ψ ⬝ᵥ ψ = 1 ∧
    ∀ a b : ZMod d, (a, b) ≠ (0, 0) →
      ‖∑ r : ZMod d, conj (ψ (r + a)) * ψ r * ZMod.stdAddChar (b * r)‖ =
        1 / Real.sqrt ((d : ℝ) + 1)

/-- Eq. (8) with the shift from Eq. (1) written as a periodic autocorrelation. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) [NeZero d], Odd d → ∀ v : ZMod d → ℂ, almostFlatSICAnsatz d v →
    almostFlatSICFiducial d (almostFlatSICNormalize d v) →
    ∀ j : ZMod d, j ≠ 0 →
      (∑ r : ZMod d, conj (v r) * v (r + 2 * j)) =
        ((Real.sqrt ((d : ℝ) + 1) + 1 : ℝ) : ℂ) * v j ^ 2
