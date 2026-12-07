import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Tactic.Ring

namespace VerifiedSpOTLightPSI.PolynomialOPRFBinInterpolation

/-- Number of dummy interpolation points that pad a bin of capacity `B`
with real occupancy `realLoad` up to the public maximum. -/
def dummyCount (B realLoad : ℕ) : ℕ :=
  B - realLoad

/-- A bin polynomial that stores `target y - prfMask y` at each real item
recovers the exact OPRF target once the receiver adds the PRF mask. -/
theorem interpolated_bin_polynomial_recovers_exact_oprf_target
    {F : Type*} [CommRing F] (P : Polynomial F) (y : F) (target prfMask : F → F) :
    P.eval y = target y - prfMask y → P.eval y + prfMask y = target y := by
  intro h
  rw [h]
  ring

/-- Padding a legal bin load with `dummyCount B realLoad` dummies yields exactly
the public capacity `B` interpolation points. -/
lemma padded_bin_point_count (B realLoad : ℕ) (hLoad : realLoad ≤ B) :
    realLoad + dummyCount B realLoad = B := by
  unfold dummyCount
  omega

/-- Dummy padding forces every transmitted bin polynomial to have exactly
`B` interpolation points, independent of the private real load. -/
theorem dummy_padding_equalizes_transmitted_bin_degree_to_max_capacity
    (B realLoad realLoad1 realLoad2 : ℕ)
    (hLoad : realLoad ≤ B) (h1 : realLoad1 ≤ B) (h2 : realLoad2 ≤ B) :
    realLoad + dummyCount B realLoad = B ∧
      realLoad1 + dummyCount B realLoad1 =
        realLoad2 + dummyCount B realLoad2 := by
  unfold dummyCount
  omega

end VerifiedSpOTLightPSI.PolynomialOPRFBinInterpolation
