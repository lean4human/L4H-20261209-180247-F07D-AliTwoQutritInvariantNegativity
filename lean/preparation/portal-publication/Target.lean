import Mathlib

open Matrix
open scoped ComplexOrder MatrixOrder

abbrev AliTwoQutritMatrix := Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ

noncomputable def aliQutritGamma (Γ t : ℝ) : ℝ := Real.exp (-(Γ * t) / 2)

noncomputable def aliQutritOmega1 (Γ t : ℝ) : ℝ :=
  Real.sqrt (1 - aliQutritGamma Γ t ^ 2)

noncomputable def aliQutritOmega2 (Γ t : ℝ) : ℝ :=
  -aliQutritGamma Γ t ^ 2 * Real.sqrt (1 - aliQutritGamma Γ t ^ 2)

noncomputable def aliQutritOmega3 (Γ t : ℝ) : ℝ :=
  (1 - aliQutritGamma Γ t ^ 2) * Real.sqrt (1 + aliQutritGamma Γ t ^ 2)

noncomputable def aliQutritKraus1 (Γ t : ℝ) : AliTwoQutritMatrix :=
  Matrix.diagonal (fun p => if p.1 = p.2 then (aliQutritGamma Γ t : ℂ) else 1)

noncomputable def aliQutritKraus2 (Γ t : ℝ) : AliTwoQutritMatrix :=
  Matrix.diagonal (fun p => if p = (0, 0) then (aliQutritOmega1 Γ t : ℂ)
    else if p = (1, 1) ∨ p = (2, 2) then (aliQutritOmega2 Γ t : ℂ) else 0)

noncomputable def aliQutritKraus3 (Γ t : ℝ) : AliTwoQutritMatrix :=
  Matrix.diagonal (fun p => if p = (1, 1) ∨ p = (2, 2)
    then (aliQutritOmega3 Γ t : ℂ) else 0)

noncomputable def aliQutritEvolve (Γ t : ℝ) (ρ : AliTwoQutritMatrix) : AliTwoQutritMatrix :=
  (aliQutritKraus1 Γ t)ᴴ * ρ * aliQutritKraus1 Γ t +
    (aliQutritKraus2 Γ t)ᴴ * ρ * aliQutritKraus2 Γ t +
    (aliQutritKraus3 Γ t)ᴴ * ρ * aliQutritKraus3 Γ t

/-- Partial transpose in the computational basis of the second qutrit. -/
def aliQutritPartialTranspose (ρ : AliTwoQutritMatrix) : AliTwoQutritMatrix :=
  fun p q => ρ (p.1, q.2) (q.1, p.2)

noncomputable def aliQutritTraceNorm (A : AliTwoQutritMatrix) : ℝ :=
  RCLike.re (CFC.sqrt (Aᴴ * A)).trace

noncomputable def aliQutritNegativity (ρ : AliTwoQutritMatrix) : ℝ :=
  (aliQutritTraceNorm (aliQutritPartialTranspose ρ) - 1) / 2

def wishpool_target_prop : Prop :=
  ∀ (Γ : ℝ), 0 < Γ → ∀ ρ₀ : AliTwoQutritMatrix,
    ρ₀.PosSemidef → ρ₀.trace = 1 → 0 < aliQutritNegativity ρ₀ →
    (∀ t : ℝ, 0 ≤ t → aliQutritNegativity (aliQutritEvolve Γ t ρ₀) = aliQutritNegativity ρ₀) →
    ∀ t : ℝ, 0 ≤ t → aliQutritEvolve Γ t ρ₀ = ρ₀
