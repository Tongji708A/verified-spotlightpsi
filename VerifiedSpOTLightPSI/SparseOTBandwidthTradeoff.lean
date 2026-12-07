import Mathlib.Algebra.BigOperators.Group.Finset.Basic

namespace VerifiedSpOTLightPSI.SparseOTBandwidthTradeoff

/-- Receiver set size `n = 2 ^ 20` used by the SpOT-Low bandwidth comparison. -/
def setSize : ℕ := 2 ^ 20

/-- Cuckoo stash length `s = 64`. -/
def stashSize : ℕ := 64

/-- Extra stash comparisons from broadcasting `s * n` OPRF evaluations. -/
def cuckooStashComparisons : ℕ := stashSize * setSize

/-- SpOT-Low is stash-free, so it transmits no stash OPRF evaluations. -/
def spotLowStashEvaluations : ℕ := 0

/-- One bin-polynomial coefficient per set element under SpOT-Low. -/
def spotLowBinCoefficients : ℕ := setSize

/-- At `n = 2 ^ 20`, Cuckoo-PSI with a stash of `64` items pays
`64 * 1048576 = 67108864` stash comparisons, while stash-free SpOT-Low
transmits `0` stash evaluations and `1048576` bin-polynomial coefficients. -/
theorem spot_low_eliminates_stash_broadcast_overhead :
    setSize = 1048576 ∧
      cuckooStashComparisons = 67108864 ∧
        stashSize * 1048576 = 67108864 ∧
          spotLowStashEvaluations = 0 ∧
            spotLowBinCoefficients = 1048576 ∧
              spotLowBinCoefficients < cuckooStashComparisons := by
  decide

/-- Uploading one degree-`< B` bin polynomial per bin sends `numBins * B`
coefficients in total, which is linear in the padded set size `c * n`
whenever `numBins * B = c * n`. -/
theorem batched_bin_upload_scales_linearly_with_set_size :
    ∀ numBins B : ℕ, (Finset.sum (Finset.range numBins) (fun _ => B)) = numBins * B := by
  intro numBins B
  simp

/-- When the padded table satisfies `numBins * B = c * n`, the uploaded
coefficient count equals that padded volume. -/
lemma padded_volume_matches_uploaded_coefficients
    (numBins B c n : ℕ)
    (hVol : numBins * B = c * n) :
    (Finset.sum (Finset.range numBins) (fun _ => B)) = c * n := by
  rw [batched_bin_upload_scales_linearly_with_set_size, hVol]

end VerifiedSpOTLightPSI.SparseOTBandwidthTradeoff
