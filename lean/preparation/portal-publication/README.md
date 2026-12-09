# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Inertia and kernel of a structured rank-one downdate

## Original statement

    Let $H$ be a real symmetric $k\times k$ matrix (possibly singular) with $\operatorname{In}(H)=(b_+,b_0,b_-)$ (numbers of positive, zero, negative eigenvalues with multiplicity), $u\in\mathbb R^k$ with $p=u^THu\ne0$, and $K=H-(Hu)(Hu)^T/p$. If $p>0$ then $\operatorname{In}(K)=(b_+-1,b_0+1,b_-)$; if $p<0$ then $\operatorname{In}(K)=(b_+,b_0+1,b_--1)$. In both cases $\ker K=\ker H\oplus\mathbb Ru$ (internal direct sum).

## Source or original work

    Mathesis: das-mohanty-singular-squared-distance-laplacian, version 2.
    Original manuscript: https://github.com/mathesis-papers/10.5281-zenodo.23965055-resolving-das-mohanty-s-concluding-conjecture-ela-40-2024-p-488-on-the/blob/d267057fb9d2a10ee4ff62ce7d31dc8a1fdc84e8/versions/v2/manuscript/note.tex
    Statement location: quote_1: bytes 18467..18719 sha256 a7a0c66be679923ec6f345a660e0f8ec44ae720d4e347f9a2a32d74e8c7bd4fc
    Mathesis target: mathesis-papers/10.5281-zenodo.23965055-resolving-das-mohanty-s-concluding-conjecture-ela-40-2024-p-488-on-the/direct-14ab61b98fa212b8ff1e8fa5
    Source SHA-256: 9d30b7c57471f07fabfa375b66da7d27b784219f28957718ffbfdf72636ee2f3
    Target SHA-256: b8cd2422ea0ed04d6b9f8ac75328ec39cefadf1b778626da6a74845eba346c5c
    Public package SHA-256: 068c3c43118775d958643ee95c9a6ec7a586a5d23ea005d86de649f400d04145

## Definitions and assumptions

    definitions: Inertia $\In=$ (positive, zero, negative eigenvalue counts with multiplicity). $\oplus$: internal direct sum of subspaces.
    
    domains: $k\in\mathbb N$, $H\in\mathbb R^{k\times k}$, $u\in\mathbb R^k$.
    
    quantifiers: For all $k$, all real symmetric $H$, all $u$ with $p=u^THu\ne0$.
    
    assumptions: $H$ real symmetric (possibly singular), $p\ne0$.
    
    boundaries: Singular $H$ allowed; $p=0$ excluded.
    
    nonvacuity: $H=\operatorname{diag}(1,0)$, $u=(1,0)$: $p=1$. The paper's finite check covers diagonal $H$ in dimension 1–3.
    
    prerequisites: Bordered-matrix congruence and Sylvester's law of inertia.
