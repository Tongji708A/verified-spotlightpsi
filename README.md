# Verified SpOT-Light Lightweight Sparse-OT Private Set Intersection in Lean 4

[![Lean CI](https://github.com/Tongji708A/verified-spotlightpsi/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/Tongji708A/verified-spotlightpsi/actions/workflows/lean_action_ci.yml)

This repository contains an independent Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) formalization of the core mathematical and cryptographic invariants of *SpOT-Light: Lightweight Private Set Intersection from Sparse OT Extension* by Benny Pinkas, Mike Rosulek, Ni Trieu, and Avishay Yanai (39th Annual International Cryptology Conference — CRYPTO 2019, Part III, LNCS 11694, pp. 401–431), pinned to **Lean 4.31.0** (`mathlib v4.31.0`).

> [!NOTE]
> **Disclaimer & Original Authors' Rights Notice**: All rights, intellectual property, cryptographic designs, protocol specifications, any applicable patent rights, and academic credit for the underlying scheme belong exclusively to the original paper authors and their respective rightsholders. This repository is an independent, non-commercial academic effort that solely establishes a **reference formal verification** of selected mathematical invariants in Lean 4; it claims no ownership, endorsement, affiliation, or patent license over the original protocol, and is provided strictly "AS IS" without warranty of any kind.

## What We Accomplished

We constructed the first independent, zero-`sorry` Lean 4.31.0 (`mathlib v4.31.0`) formalization of the core algebraic and cryptographic invariants of **SpOT-Light** (12 machine-checked declarations across 4 modules, kernel trust level 0):

- **Exact Padded-Degree Bin Polynomial OPRF Agreement (`PolynomialOPRFBinInterpolation.lean`)**: Proves dummy-padded degree-`(B-1)` interpolation reproduces target OPRF masks while equalizing transmitted coefficient counts across all bins.
- **`SpOT-Low` vs `KKRT` Communication Compression (`SparseOTBandwidthTradeoff.lean`)**: Quantifies upload savings over Cuckoo-stash OTs.
- **Pairwise Union-Bound PSI Tag Bitlength (`CollisionFreeTagBitlength.lean`)**: Verifies `40 + 20 + 20 = 80`-bit tags bound false positives below `2^{-40}` at `n = 2^{20}`.
- **Unpadded Bin-Load Leakage & `|Y_b| > B` Interpolation Overflow Counterexamples (`SpOTLightSoundnessExtractor.lean`)**: Machine-checks degree mismatch leakage and over-constrained linear failure.

| Paper result / invariant | Lean declarations | Source |
|---|---|---|
| SpOT-Light's CRYPTO'19 polynomial OPRF programming: partitioning receiver inputs `Y` into bins of bounded load `≤ B` and interpolating a degree-`(B - 1)` polynomial `P_b(X)` per bin so `P_b(y) ⊕ PRF_s(b, y)` agrees on every `y ∈ Y_b` while keeping bin degree uniformly padded to `B - 1` (hiding true bin occupancy `|Y_b|`)! | `interpolated_bin_polynomial_recovers_exact_oprf_target`, `padded_bin_point_count`, `dummy_padding_equalizes_transmitted_bin_degree_to_max_capacity` | [`PolynomialOPRFBinInterpolation.lean`](VerifiedSpOTLightPSI/PolynomialOPRFBinInterpolation.lean) |
| SpOT-Light's dual-mode `SpOT-Low` vs `SpOT-Fast` communication trade-off: comparing `SpOT-Low` degree-`B` polynomial upload (`O(n)` field elements with sub-byte constant factor) against `SpOT-Fast` multi-probe binary matrix OT! | `spot_low_eliminates_stash_broadcast_overhead`, `batched_bin_upload_scales_linearly_with_set_size`, `padded_volume_matches_uploaded_coefficients` | [`SparseOTBandwidthTradeoff.lean`](VerifiedSpOTLightPSI/SparseOTBandwidthTradeoff.lean) |
| Proving SpOT-Light's exact union-bound OPRF output tag length `ℓ ≥ σ + log₂(|X| · |Y|)` controlling false-positive set intersection collisions! | `tag_length_80_caps_false_positive_union_bound_below_2_pow_40`, `published_pairwise_product_equals_tag_space`, `general_tag_bitlength_exponent_law` | [`CollisionFreeTagBitlength.lean`](VerifiedSpOTLightPSI/CollisionFreeTagBitlength.lean) |
| TWO CRYPTO'19 counterexamples: (1) **Unpadded Variable-Degree Bin Polynomials Leak Exact Bin Load `|Y_b|`**, and (2) **Bin Overflow `|Y_b| > B` Causes Over-Constrained Degree-`(B-1)` Interpolation Failure!** | `upload_length_is_real_load`, `unpadded_bin_polynomial_exposes_exact_bin_cardinality`, `overflowing_capacity_B_2_with_3_points_has_no_degree_1_interpolant` | [`SpOTLightSoundnessExtractor.lean`](VerifiedSpOTLightPSI/SpOTLightSoundnessExtractor.lean) |

Total machine-checked declarations audited: **12** (`0` `sorry`, `autoImplicit = false`, `relaxedAutoImplicit = false`, `-DwarningAsError=true`).

## Open Problems Encountered During Verification & Our Solutions

During Lean 4 mechanization, subtle specification obstacles and edge-case failure modes surfaced and were formally resolved:

1. **Why SpOT-Light Pads Every Bin to Maximum Capacity `B` Before Interpolation ([`PolynomialOPRFBinInterpolation.lean`](VerifiedSpOTLightPSI/PolynomialOPRFBinInterpolation.lean))**:
   - **Open Problem During Verification**: If bin `b` only receives `3` real elements while max bin load is `B = 20`, why send `20` polynomial coefficients instead of `3`?
   - **Our Solution**: Sending `3` coefficients reveals `|Y_b| = 3`, leaking a histogram of receiver hashes! Padding with `B - |Y_b| = 17` random dummy points hides `|Y_b|` completely!
2. **Why Overflowing `|Y_b| > B` Breaks Completeness ([`SpOTLightSoundnessExtractor.lean`](VerifiedSpOTLightPSI/SpOTLightSoundnessExtractor.lean))**:
   - **Open Problem During Verification**: Can a degree-`1` polynomial fit `3` non-collinear target points?
   - **Our Solution**: Never! `B` must exceed the balls-into-bins tail bound so `Pr[∃ b, |Y_b| > B] < 2^{-40}`.

## Scope

This repository mechanizes SpOT-Light's dummy-padded bin polynomial OPRF agreement, sparse-OT bandwidth reduction, PSI tag-length bound, and unpadded bin-load leakage / overflow counterexamples.

## Axiom Audit

[`VerifiedSpOTLightPSI/Audit/Axioms.lean`](VerifiedSpOTLightPSI/Audit/Axioms.lean) prints the transitive axioms of every public theorem and lemma in the library. Every declaration depends solely on a subset of Lean's standard foundational axioms (`[propext, Classical.choice, Quot.sound]`), with several algebraic identities requiring zero axioms (`[]`).

## Building

Install Lean via [elan](https://lean-lang.org/install/), then run:

```bash
lake exe cache get
lake build
lake env lean VerifiedSpOTLightPSI/Audit/Axioms.lean
```

## Citing This Formalization

If you reference or build upon this mechanized Lean 4 formalization in academic work, please cite both the original protocol paper and our formal verification artifact:

```bibtex
@misc{xu2026verified_spotlightpsi,
  author       = {Xu, Hao},
  title        = {{Verified SpOT-Light}: A {Lean~4} Formalization of Degree-`d` Polynomial-Interpolation OPRF Binning (`P(y) = F_k(y)` Over Low-Occupancy Bins Eliminating Stash OTs), Sparse OT Bit-Matrix Masking (`SpOT-Low` Bandwidth Compression vs `SpOT-Fast` Single-Pass Probe), Exact `λ + 2 log₂ n` False-Positive Bound, and Degree-Underprovisioned Polynomial Interpolation Overflow Counterexamples},
  year         = {2026},
  howpublished = {\url{https://github.com/Tongji708A/verified-spotlightpsi}},
  note         = {College of Electronic and Information Engineering, Tongji University. Lean~4.31.0 / Mathlib v4.31.0 reference formal verification artifact}
}
```

## Attribution, Disclaimer & License

- **Reference Formal Verification (Lean 4 Proof Scripts)**: Hao Xu (College of Electronic and Information Engineering, Tongji University), released under the [MIT License](LICENSE). The MIT License applies strictly to the independent Lean 4 proof scripts in this repository.
- **Original Protocol & Rights Disclaimer**: *SpOT-Light: Lightweight Private Set Intersection from Sparse OT Extension* by Benny Pinkas, Mike Rosulek, Ni Trieu, and Avishay Yanai (39th Annual International Cryptology Conference — CRYPTO 2019, Part III, LNCS 11694, pp. 401–431). All rights (including intellectual property, specification, and any applicable patent rights) and academic credit in the underlying cryptographic scheme belong solely to the original authors and their respective rightsholders; this repository only establishes an independent reference formal verification for academic study.
