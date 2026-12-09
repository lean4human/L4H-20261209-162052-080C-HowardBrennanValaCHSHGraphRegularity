# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Howard–Brennan–Vala conjecture on regularity of the qudit Clauser–Horne–Shimony–Holt orthogonality graph

## Original statement

    For every prime local dimension $d$, prove that the orthogonality graph $\Gamma_{\mathrm{CHSH}}$ of the specified two-qudit Clauser–Horne–Shimony–Holt (CHSH) construction has $d^3$ vertices and is $(2d-1)(d-1)$-regular. Its vertices are the distinct rank-one projectors $P_{j,k,a}$ defined below. Distinct vertices $P$ and $Q$ are adjacent exactly when $PQ=0$.

## Source or original work

    Mark Howard, Eoin Brennan and Jiri Vala, Quantum Contextuality with Stabilizer States, Entropy 15(6), 2340–2362 (2013), DOI 10.3390/e15062340. Fixed text: arXiv:1501.04342v1. arXiv:1501.04342v1, §3.2, p. 17, equation (72) and the paragraph introducing it.

## Definitions and assumptions

    Let $d$ be prime. Work in the standard basis $\lvert x\rangle$ indexed by $\mathbb{Z}/d\mathbb{Z}$. Set $\omega=\exp(2\pi i/d)$ and define $X\lvert x\rangle=\lvert x+1\rangle$ and $Z\lvert x\rangle=\omega^x\lvert x\rangle$. For odd $d$, let $h=2^{-1}$ in $\mathbb{Z}/d\mathbb{Z}$ and set
    $$
     A_j=\omega^{j(j+1)}XZ^j,\qquad
     B_k=\omega^{h^2(k^2+2k)}XZ^{hk}.
    $$
    For $d=2$, use $A_0=B_0=X$ and $A_1=B_1=Y=iXZ$. For a measurement matrix $M$ and an outcome $a$, use the normalized spectral projector
    $$
     \Pi^M[a]=\frac{1}{d}\sum_{m=0}^{d-1}\omega^{-ma}M^m.
    $$
    For each $j,k,a\in\mathbb{Z}/d\mathbb{Z}$ the construction gives
    $$
     P_{j,k,a}=\Pi^{A_j}[a]\otimes\Pi^{B_k}[-jk-a].
    $$
    The outcome indices are taken modulo $d$. The condition $a+b=-jk$ selects the tensor factors in the rank-one decomposition of the CHSH Bell operator.
