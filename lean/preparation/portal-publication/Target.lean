import Mathlib

-- Inertia (positive, zero, negative), counted with algebraic multiplicity
-- as roots of the characteristic polynomial.
noncomputable def posIdx {ι : Type} [Fintype ι] [DecidableEq ι] (M : Matrix ι ι ℝ) : ℕ :=
  (M.charpoly.roots.filter (fun x => 0 < x)).card

noncomputable def zeroIdx {ι : Type} [Fintype ι] [DecidableEq ι] (M : Matrix ι ι ℝ) : ℕ :=
  M.charpoly.roots.count 0

noncomputable def negIdx {ι : Type} [Fintype ι] [DecidableEq ι] (M : Matrix ι ι ℝ) : ℕ :=
  (M.charpoly.roots.filter (fun x => x < 0)).card

-- Corollary 11 (structured downdate K = H - (Hu)(Hu)ᵀ / p, p = uᵀ H u ≠ 0).
def wishpool_target_prop : Prop :=
  ∀ (k : ℕ) (H : Matrix (Fin k) (Fin k) ℝ) (u : Fin k → ℝ),
    H.IsSymm →
    dotProduct u (H.mulVec u) ≠ 0 →
    (0 < dotProduct u (H.mulVec u) →
      posIdx (H - (1 / dotProduct u (H.mulVec u)) •
          Matrix.vecMulVec (H.mulVec u) (H.mulVec u)) + 1 = posIdx H ∧
      zeroIdx (H - (1 / dotProduct u (H.mulVec u)) •
          Matrix.vecMulVec (H.mulVec u) (H.mulVec u)) = zeroIdx H + 1 ∧
      negIdx (H - (1 / dotProduct u (H.mulVec u)) •
          Matrix.vecMulVec (H.mulVec u) (H.mulVec u)) = negIdx H) ∧
    (dotProduct u (H.mulVec u) < 0 →
      posIdx (H - (1 / dotProduct u (H.mulVec u)) •
          Matrix.vecMulVec (H.mulVec u) (H.mulVec u)) = posIdx H ∧
      zeroIdx (H - (1 / dotProduct u (H.mulVec u)) •
          Matrix.vecMulVec (H.mulVec u) (H.mulVec u)) = zeroIdx H + 1 ∧
      negIdx (H - (1 / dotProduct u (H.mulVec u)) •
          Matrix.vecMulVec (H.mulVec u) (H.mulVec u)) + 1 = negIdx H) ∧
    -- ker K = ker H ⊕ ℝ u (internal direct sum)
    LinearMap.ker (Matrix.mulVecLin (H - (1 / dotProduct u (H.mulVec u)) •
          Matrix.vecMulVec (H.mulVec u) (H.mulVec u)))
      = LinearMap.ker (Matrix.mulVecLin H) ⊔ Submodule.span ℝ {u} ∧
    Disjoint (LinearMap.ker (Matrix.mulVecLin H)) (Submodule.span ℝ {u})
