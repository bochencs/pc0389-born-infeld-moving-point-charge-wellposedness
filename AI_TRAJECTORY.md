# AI Trajectory Summary — PC-389

- **Problem:** PC-389 (*Well-posed radiation reaction for a point charge in Born–Infeld electrodynamics*)
- **Models used:** GPT-6 series (xhigh)
- **Redacted chronological trace:** `trace/session_trace.jsonl` (211 UTC events, `2026-12-18T06:34:06.110Z` to `2026-12-18T06:57:17.614Z`)

## Workflow Summary

1. **Derivation (`PROOF.md`):** Formulated the exact separated-radiation initial-data class, established the boosted Born–Infeld calibration inequality, proved moving-pole Ampère cancellation and energy balance directly from spatial momentum balance (for both $m_b > 0$ and $m_b < 0$), proved finite-speed cone comparison via a positive modified Hessian, closed single-charge rigidity for both mass signs via ball-splitting absorption and Grönwall, and glued the exterior nonlinear evolution to prove local existence, uniqueness against arbitrary time-dependent $C^2$ competitors, and continuous dependence.
2. **Formal & Exact Symbolic Companion Checks (`PC0389.lean`, `verify_pc0389.py`):** Formalized `BornInfeld.calibration`, `BornInfeld.flux`, `BornInfeld.particle_gap`, and `BornInfeld.negative_mass_rigidity` in Lean 4.35.0 (`-DwarningAsError=true`) and verified 16 exact integer polynomial identities offline.
3. **Independent Verification & Audit:** An independent clean-context review audited every PDE, distributional, singular-trace, cone-comparison, and negative-mass rigidity estimate, explicitly evaluated the separated-radiation scope against the exact posted statement of `PC-389`, ran independent verification tests including 13 negative controls, re-compiled `PC0389.lean`, and verified zero fatal or substantive gaps.

## Verification Scope Disclosure

`PC0389.lean` mechanizes the four core algebraic, calibration, flux, and negative-mass Grönwall lemmas; `verify_pc0389.py` verifies 16 exact algebraic identities. The singular-limit, distributional PDE, exterior evolution, and continuous-dependence proofs reside in `PROOF.md`.
