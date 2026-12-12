-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Quantum.PureState.PureStateFormationSupportingFunctional

open D5.S3.Quantum.Foundation.FiniteStateChannel (DensityState)
open D5.S3.Quantum.Dynamics.EnergyEigenstateStationarity (pureDensityState)
open D5.S3.Quantum.Entanglement.MoreauYosidaFormationSelectiveLoccRefutation (E_F)
open HolevoShirokovFormation (formation projector)

private theorem formation_eq {a b : ℕ} (ρ : DensityState (Fin a × Fin b)) :
    formation (CStarMatrix.ofMatrix.symm ρ.val) = E_F ρ := by
  unfold formation E_F
  apply le_antisymm
  · apply le_iInf
    intro N
    apply le_iInf
    intro e
    let localEnsemble : HolevoShirokovFormation.Ensemble N (CStarMatrix.ofMatrix.symm ρ.val) :=
      ⟨e.p, e.p_nonneg, e.p_sum, e.ψ, e.average⟩
    have sameCost :
        HolevoShirokovFormation.cost localEnsemble =
          D5.S3.Quantum.Entanglement.MoreauYosidaFormationSelectiveLoccRefutation.cost e := rfl
    rw [← sameCost]
    exact iInf_le_of_le N (iInf_le _ localEnsemble)
  · apply le_iInf
    intro N
    apply le_iInf
    intro e
    let upstreamEnsemble :
        D5.S3.Quantum.Entanglement.MoreauYosidaFormationSelectiveLoccRefutation.Ensemble N ρ :=
      ⟨e.p, e.p_nonneg, e.p_sum, e.ψ, e.average⟩
    have sameCost :
        D5.S3.Quantum.Entanglement.MoreauYosidaFormationSelectiveLoccRefutation.cost upstreamEnsemble =
          HolevoShirokovFormation.cost e := rfl
    rw [← sameCost]
    exact iInf_le_of_le N (iInf_le _ upstreamEnsemble)

theorem wishpool_solution : wishpool_target_prop := by
  intro a b ha hb ψ hψ
  obtain ⟨W, hW, hEntropy, hValue, hLower⟩ :=
    D5.S3.Quantum.PureState.PureStateFormationSupportingFunctional.result a b ha hb ψ hψ
  refine ⟨W, hW, hEntropy, ?_, ?_⟩
  · calc
      formation (projector ψ) = E_F (pureDensityState ψ hψ) :=
        formation_eq (pureDensityState ψ hψ)
      _ = _ := hValue
  · intro σ
    exact (hLower σ).trans_eq (formation_eq σ).symm
