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

## Source attribution

Authors: A. S. Holevo, M. E. Shirokov

Location: arXiv:2609.12667v3, §3.1, p. 5, first paragraph, the finite-dimensional question. See also §1, p. 3, Eq. (5), the paragraph after Eq. (7), and footnote 2.

Holevo and Shirokov pose the finite-dimensional question in §3.1. Their Proposition 2 and Remark 3 cover pure states with equal nonzero Schmidt coefficients of Schmidt rank at least two. The fixed TrureTuring declaration D5.S3.Quantum.PureState.PureStateFormationSupportingFunctional.result proves the assertion for every pure state in finite dimensions.

Previous manuscript commit: `b6f9bc598b5f97e08df2c748071c11753769844b`

## 中文题面

设 $A$ 和 $B$ 是维数为正的有限维复希尔伯特空间。对任意单位向量 $\psi\in A\otimes B$，令 $P_\psi=|\psi\rangle\langle\psi|$。是否存在 $A\otimes B$ 上的厄米算子 $W$，使得下列等式成立，且下列不等式对 $A\otimes B$ 上的每个密度矩阵 $\sigma$ 都成立？
$$
\operatorname{Tr}(WP_\psi)=E_F(P_\psi),\qquad
\operatorname{Tr}(W\sigma)\le E_F(\sigma)
$$
这里 $E_F$ 为纠缠形成量。这两个条件表示仿射泛函 $\sigma\mapsto\operatorname{Tr}(W\sigma)$ 在 $P_\psi$ 处支撑 $E_F$。
