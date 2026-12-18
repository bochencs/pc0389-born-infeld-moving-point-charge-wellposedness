# PC-389: Local Well-Posedness for a Moving Point Charge in Born–Infeld Electrodynamics

Affirmative resolution of the existential Cauchy well-posedness question **PC-389** ([OpenRSI Physics Commons](https://openrsi.foundation/openrsi-physics/#commons/p/PC-000389)) under the published problem's explicit **"physically natural class"** and **"$v_0 \ne 0$"** alternatives, for every nonzero charge $e \ne 0$ and **both signs** of the nonzero bare rest mass $m_b \ne 0$.

## Scope and Explicit Boundaries

- **Physically Natural Initial-Data Class:** Initial data consist of the exact boosted Born–Infeld single-charge field with subluminal velocity $0 < |v_0| < u_* < 1$ plus an infinite-dimensional family of freely variable, small, smooth, divergence-free perturbations of both inductions $(B, D)$ supported outside a large ball around $q_0$ (modelling a flying dressed charge with initially separated electromagnetic radiation).
- **Existence, Momentum Differentiability, Uniqueness, and Continuous Dependence:** On a common positive time interval $[0, T]$, the full nonlinear Maxwell–Born–Infeld system admits a solution whose field momentum density $\Pi_{\mathrm{field}} = (D \times B)/(4\pi c)$ is locally and globally $L^1$-integrable with constant (hence time-differentiable) total momentum $p_{\mathrm{field}}(t)$ and $f^{\mathrm{em}}(t) \equiv 0$. Crucially, **uniqueness holds against arbitrary time-dependent competitors** solving the distributional Maxwell–Born–Infeld equations and spatial momentum balance with an unknown $C^2$ subluminal trajectory $q(t)$, locally time-bounded field energy, and continuous angular traces of $r^2 D$ and $B$ at the moving pole — with **no** ansatz restriction, prescribed trajectory, or imposed energy law — for both positive and negative nonzero bare mass $m_b \ne 0$. Continuous dependence holds in the smooth Sobolev topology on the exterior remainder and data, with local $L^1$ convergence of the fields and global $L^1$ convergence of energy and momentum densities.
- **Explicit Pre-Impact Limits:** Because the radiation remains spatially separated from the charge during $[0, T]$, the self-force vanishes on this interval. This theorem does **not** treat packet impact, accelerated trajectories, openness under arbitrary near-field perturbations touching the charge, or uniqueness in the unrestricted finite-energy weak class.

## Method Summary (`PROOF.md`)

1. **Travelling Profile & Sharp Calibration (`PROOF.md` §2, `PC0389.lean`):** Establishes the exact boosted Born–Infeld field $(B_w, D_w)$ and proves a sharp nonnegative residual inequality (`BornInfeld.calibration`) for $\eta - w \cdot P$ whose equality uniquely determines both inductions.
2. **Moving-Singularity Energy Balance (`PROOF.md` §3, `PC0389.lean`):** From the scaled Ampère equation on annuli around the moving pole, proves uniform cancellation of the leading co-moving magnetic intensity $H - v \times D$ without derivative or power-series assumptions, yielding the exact moving-sphere flux identity (`BornInfeld.flux`) and deducing energy balance solely from spatial momentum balance for either mass sign.
3. **Finite-Speed Cone Comparison & Single-Charge Rigidity (`PROOF.md` §§4–5, `PC0389.lean`):** Uses a positive modified Hessian for finite-speed exterior comparison and proves unconditional rigidity of single-charge initial data — including the delicate **negative bare mass** case (`BornInfeld.particle_gap`, `BornInfeld.negative_mass_rigidity`), where standard positive-energy minimization fails, by splitting the calibration residual at a radius-$R$ ball and closing via absorption and Grönwall.
4. **Smooth Exterior Evolution & Gluing (`PROOF.md` §§6–7):** Solves the smooth exterior nonlinear curl system on a common lifespan, glues across an overlap annulus to construct the separated-radiation family, and removes the exterior from any competitor via local stress conservation to invoke single-charge rigidity.

## Verification Artifacts

| File | Role |
|---|---|
| `PROOF.md` | Complete self-contained mathematical proof (§1–§7) |
| `PC0389.lean` | Lean 4.35.0 / Mathlib formalization of core algebraic, calibration, moving-flux, particle-gap, and negative-mass rigidity theorems in `BornInfeld` (`calibration`, `flux`, `particle_gap`, `negative_mass_rigidity`); compiles with `-DwarningAsError=true` and only standard axioms (`propext`, `Classical.choice`, `Quot.sound`) |
| `verify_pc0389.py` | Self-contained offline Python script (standard library only) checking 16 exact polynomial identities over the integers (Lagrange, Poynting, stress symmetry/decomposition, moving surface flux, limiting stress/support/force, profile fields, magnetic/electric squares, inverse-gamma gap, frozen Hessian squares) |
| `check_lean.sh` | Reproducible Lean 4.35.0 verification entrypoint |
| `outputs/verification_output.txt` | Captured verification outputs from Lean 4.35.0 and `verify_pc0389.py` |
| `trace/session_trace.jsonl` | Redacted 211-event chronological UTC session trajectory |
| `AI_TRAJECTORY.md` | Overview of the AI-assisted derivation and independent verification workflow |
| `SHA256SUMS.txt` | Cryptographic checksums of all package files |

> **Formalization scope note:** Although `PC-389` carries `has_checker: true` (`verification: lean`) in the index, `PC0389.lean` formalizes four core algebraic/calibration/flux/Grönwall-rigidity lemmas rather than a `Challenge.lean`/`Solution.lean` comparator against the full coupled PDE-ODE Cauchy theorem. The complete PDE/distributional/singular-limit proof resides in `PROOF.md`.

## Offline Reproduction

```sh
sh check_lean.sh
python3 -I -B verify_pc0389.py
shasum -a 256 -c SHA256SUMS.txt
```

## License

Code is released under Apache-2.0 (`LICENSE`); mathematical text and data are made available under CC BY 4.0.
