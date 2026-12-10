import Mathlib

open Matrix
open scoped BigOperators CStarAlgebra ComplexOrder MatrixOrder

/-- A density matrix is positive semidefinite and has trace one. -/
abbrev HolevoShirokovFormation.DensityState (n : Type) [Fintype n] [DecidableEq n] :=
  {ρ : CStarMatrix n n ℂ // 0 ≤ ρ ∧ Matrix.trace ρ = 1}

noncomputable def HolevoShirokovFormation.projector {n : Type} [Fintype n]
    (ψ : n → ℂ) : Matrix n n ℂ :=
  vecMulVec ψ (star ψ)

noncomputable def HolevoShirokovFormation.mass {a b : ℕ}
    (M : Matrix (Fin a) (Fin b) ℂ) : ℝ :=
  ∑ i, ∑ j, Complex.normSq (M i j)

/-- Entropy of the marginal obtained by tracing out the second subsystem. -/
noncomputable def HolevoShirokovFormation.pureEntropy {a b : ℕ}
    (ψ : Fin a × Fin b → ℂ) : ℝ :=
  let P := HolevoShirokovFormation.projector ψ
  let ρ : CStarMatrix (Fin a) (Fin a) ℂ :=
    CStarMatrix.ofMatrix (fun i j => ∑ k : Fin b, P (i, k) (j, k))
  Neg.neg (Matrix.trace (ρ * CFC.log ρ)).re

/-- A finite pure ensemble with average density matrix R. -/
structure HolevoShirokovFormation.Ensemble {a b : ℕ} (N : ℕ)
    (R : Matrix (Fin a × Fin b) (Fin a × Fin b) ℂ) where
  p : Fin N → ℝ
  p_nonneg : ∀ i, 0 ≤ p i
  p_sum : ∑ i, p i = 1
  ψ : Fin N → {M : Matrix (Fin a) (Fin b) ℂ // HolevoShirokovFormation.mass M = 1}
  average :
    ∑ i, (p i : ℂ) • HolevoShirokovFormation.projector (fun x => (ψ i).val x.1 x.2) = R

noncomputable def HolevoShirokovFormation.cost {a b N : ℕ}
    {R : Matrix (Fin a × Fin b) (Fin a × Fin b) ℂ}
    (e : HolevoShirokovFormation.Ensemble N R) : ℝ :=
  ∑ i, e.p i * HolevoShirokovFormation.pureEntropy (fun x => (e.ψ i).val x.1 x.2)

/-- Entanglement of formation is the infimum of the average marginal entropy. -/
noncomputable def HolevoShirokovFormation.formation {a b : ℕ}
    (R : Matrix (Fin a × Fin b) (Fin a × Fin b) ℂ) : ENNReal :=
  ⨅ N, ⨅ e : HolevoShirokovFormation.Ensemble N R, ENNReal.ofReal (HolevoShirokovFormation.cost e)

open HolevoShirokovFormation (projector pureEntropy formation)

def wishpool_target_prop : Prop :=
  ∀ (a b : ℕ), 1 ≤ a → 1 ≤ b →
    ∀ (ψ : Fin a × Fin b → ℂ), star ψ ⬝ᵥ ψ = 1 →
      ∃ W : Matrix (Fin a × Fin b) (Fin a × Fin b) ℂ,
        W.IsHermitian ∧
        (W * projector ψ).trace.re = pureEntropy ψ ∧
        formation (projector ψ) = ENNReal.ofReal (W * projector ψ).trace.re ∧
        ∀ σ : HolevoShirokovFormation.DensityState (Fin a × Fin b),
          ENNReal.ofReal (W * CStarMatrix.ofMatrix.symm σ.val).trace.re ≤
            formation (CStarMatrix.ofMatrix.symm σ.val)
