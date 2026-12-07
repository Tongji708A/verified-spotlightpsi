import Mathlib.Algebra.Group.Basic

namespace VerifiedSpOTLightPSI.CollisionFreeTagBitlength

/-- SpOT-Light pairwise union bound at the published parameters
`nX = 2 ^ 20`, `nY = 2 ^ 20`, security parameter `σ = 40`, and tag length
`ℓ = 80`: the false-positive budget `nX * nY * 2 ^ σ` is at most `2 ^ ℓ`. -/
theorem tag_length_80_caps_false_positive_union_bound_below_2_pow_40 :
    (2 ^ 20) * (2 ^ 20) * (2 ^ 40) ≤ 2 ^ 80 := by
  decide

/-- At the published exponents the pairwise product meets the tag space
with equality, so the union-bound inequality is tight. -/
lemma published_pairwise_product_equals_tag_space :
    (2 ^ 20) * (2 ^ 20) * (2 ^ 40) = 2 ^ 80 := by
  decide

/-- For any sender-set, receiver-set, and security exponents, the pairwise
union bound collapses by adding exponents:
`2 ^ logX * 2 ^ logY * 2 ^ sigma = 2 ^ (logX + logY + sigma)`. -/
theorem general_tag_bitlength_exponent_law (logX logY sigma : ℕ) :
    2 ^ logX * 2 ^ logY * 2 ^ sigma = 2 ^ (logX + logY + sigma) := by
  simp [← Nat.pow_add, Nat.add_assoc]

end VerifiedSpOTLightPSI.CollisionFreeTagBitlength
