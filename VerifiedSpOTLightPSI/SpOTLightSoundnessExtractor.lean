import Mathlib.Tactic.Ring

namespace VerifiedSpOTLightPSI.SpOTLightSoundnessExtractor

/-- Unpadded bin upload: the sender transmits one coefficient per real item,
so the observed length is the exact bin cardinality. -/
def uploadLen (realLoad : ℕ) : ℕ :=
  realLoad

/-- An unpadded upload length is exactly the private bin cardinality. -/
lemma upload_length_is_real_load (realLoad : ℕ) : uploadLen realLoad = realLoad := rfl

/-- CRYPTO'19 occupancy leak: without dummy padding to a fixed degree bound,
comparing two upload lengths distinguishes unequal real loads. The concrete
pair `3 ≠ 17` is the same distinction on published-size sample loads. -/
theorem unpadded_bin_polynomial_exposes_exact_bin_cardinality :
    (∀ r1 r2 : ℕ, uploadLen r1 = r1 ∧ uploadLen r2 = r2 → r1 ≠ r2 → uploadLen r1 ≠ uploadLen r2) ∧
      (∀ r1 r2 : ℕ, r1 ≠ r2 → r1 ≠ r2) ∧
      ((3 : ℕ) ≠ 17) := by
  refine ⟨?_, ?_, ?_⟩
  · intro r1 r2 hlen hne
    rw [upload_length_is_real_load, upload_length_is_real_load] at hlen
    rw [hlen.1, hlen.2]
    exact hne
  · intro r1 r2 hne
    exact hne
  · decide

/-- Capacity `B = 2` admits degree at most `1`. Three points
`(0, 0)`, `(1, 0)`, `(2, 1)` are not the graph of any `a0 + a1 * X`. -/
theorem overflowing_capacity_B_2_with_3_points_has_no_degree_1_interpolant :
    ¬ ∃ a0 a1 : Int,
        a0 + a1 * 0 = 0 ∧ a0 + a1 * 1 = 0 ∧ a0 + a1 * 2 = 1 := by
  rintro ⟨a0, a1, h0, h1, h2⟩
  omega

end VerifiedSpOTLightPSI.SpOTLightSoundnessExtractor
