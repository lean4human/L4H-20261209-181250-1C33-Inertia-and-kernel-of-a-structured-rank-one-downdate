-- trureturing-ref: 53189d532e68ad33a8abef2d578c4a86d452d0b6
import Target
import D5.S3.QuadraticForms.StructuredRankOneInertia

open Matrix RHLinalg
open D5.S3.QuadraticForms.StructuredRankOneInertia

private theorem roots_filter_card {k : ℕ} {A : Matrix (Fin k) (Fin k) ℝ}
    (hA : A.IsHermitian) (p : ℝ → Prop) [DecidablePred p] :
    (A.charpoly.roots.filter p).card =
      (Finset.univ.filter fun i => p (hA.eigenvalues i)).card := by
  rw [hA.roots_charpoly_eq_eigenvalues, Multiset.filter_map, Multiset.card_map]
  simp only [Function.comp_apply, RCLike.ofReal_real_eq_id, id_eq, Finset.card, Finset.filter_val]

private theorem roots_zero_count {k : ℕ} {A : Matrix (Fin k) (Fin k) ℝ}
    (hA : A.IsHermitian) : zeroIdx A = zeroIndex hA := by
  rw [zeroIdx, zeroIndex, hA.roots_charpoly_eq_eigenvalues, Multiset.count_map]
  simp only [Function.comp_apply, RCLike.ofReal_real_eq_id, id_eq, eq_comm (a := (0 : ℝ)),
    Finset.card, Finset.filter_val]

theorem wishpool_solution : wishpool_target_prop := by
  intro k H u hSymm hp
  have hH : H.IsHermitian := isHermitian_iff_isSymm.mpr hSymm
  obtain ⟨hK, hpos, hneg⟩ := inertia_downdate H hH u hp
  have hpH : posIdx H = posIndex hH := roots_filter_card hH (0 < ·)
  have hnH : negIdx H = negIndex hH := roots_filter_card hH (· < 0)
  have hpK : posIdx (downdate H u) = posIndex hK := roots_filter_card hK (0 < ·)
  have hnK : negIdx (downdate H u) = negIndex hK := roots_filter_card hK (· < 0)
  simp only [one_div]
  change (_ → posIdx (downdate H u) + 1 = posIdx H ∧
      zeroIdx (downdate H u) = zeroIdx H + 1 ∧ negIdx (downdate H u) = negIdx H) ∧
    (_ → posIdx (downdate H u) = posIdx H ∧
      zeroIdx (downdate H u) = zeroIdx H + 1 ∧ negIdx (downdate H u) + 1 = negIdx H) ∧ _
  rw [hpH, hnH, hpK, hnK, roots_zero_count hH, roots_zero_count hK]
  refine ⟨?_, ?_, ?_⟩
  · intro h
    obtain ⟨h₁, h₂, h₃⟩ := hpos h
    exact ⟨h₁.symm, h₃, h₂⟩
  · intro h
    obtain ⟨h₁, h₂, h₃⟩ := hneg h
    exact ⟨h₁, h₃, h₂.symm⟩
  · exact kernel_split H hH u hp
