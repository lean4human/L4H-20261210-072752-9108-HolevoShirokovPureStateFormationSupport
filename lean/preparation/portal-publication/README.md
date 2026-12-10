# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Supporting affine functionals for entanglement of formation at finite-dimensional pure states

## Original statement

    Let $A$ and $B$ be finite-dimensional complex Hilbert spaces of positive dimension. For every unit vector $\psi\in A\otimes B$, put $P_\psi=|\psi\rangle\langle\psi|$. Does there exist a Hermitian operator $W$ on $A\otimes B$ such that
    $$
    \operatorname{Tr}(WP_\psi)=E_F(P_\psi),\qquad
    \operatorname{Tr}(W\sigma)\le E_F(\sigma)
    $$
    for every density matrix $\sigma$ on $A\otimes B$? Here $E_F$ is the entanglement of formation. The two conditions say that the affine functional $\sigma\mapsto\operatorname{Tr}(W\sigma)$ supports $E_F$ at $P_\psi$.

## Source or original work

    A. S. Holevo and M. E. Shirokov, Log-Sobolev inequality, von Neumann entropy and Entanglement of Formation, arXiv:2609.12667v3 (15 September 2026). §3.1, p. 5, first paragraph, the finite-dimensional question. See also §1, p. 3, Eq. (5), the paragraph after Eq. (7), and footnote 2.

## Definitions and assumptions

    A density matrix is positive semidefinite with trace one. For a density matrix $\sigma$ on $A\otimes B$, define
    $$
    E_F(\sigma)=\inf\left\{\sum_i p_i S(\operatorname{Tr}_B P_{\phi_i}) :
    p_i\ge 0,\ \sum_i p_i=1,\ \sum_i p_iP_{\phi_i}=\sigma\right\},
    $$
    where the infimum ranges over finite ensembles of unit vectors $\phi_i\in A\otimes B$ and $P_{\phi_i}=|\phi_i\rangle\langle\phi_i|$. Here $S(R)=-\sum_j\lambda_j\ln\lambda_j$ is the von Neumann entropy, with eigenvalues $\lambda_j$ of $R$ counted with multiplicity and $0\ln 0=0$.
