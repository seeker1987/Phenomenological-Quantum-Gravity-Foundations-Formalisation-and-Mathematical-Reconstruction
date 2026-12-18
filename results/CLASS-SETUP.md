# The CLASS run

Reconstructed from Section 7 of the paper, which is the only surviving record of the run in this
repository. The raw output is missing; see `README.md`.

## Code

- **CLASS v3.4.5**, built from source.
- A patch adding an input parameter `mu_mg` to the Poisson source. The patch file is missing; its
  intended behaviour is described below.
- Linear theory only.

## What the patch changes

`mu_mg` enhances the coupling of the non-relativistic (baryon plus cold dark matter) density
perturbation in the Poisson equation. The background stays `LambdaCDM`, the radiation sector is
untouched, the implementation is in the Newtonian gauge only, and the enhancement switches on inside
the horizon through the factor `x^4 / (1 + x^4)` with `x = k / (a H)`, so super-horizon modes are
unaffected.

## Cosmological parameters

| Parameter | Value |
|---|---|
| `h` | 0.6736 |
| `omega_b` | 0.02237 |
| `omega_cdm` | 0.1200 |
| `A_s` | 2.1e-9 |
| `n_s` | 0.9649 |
| `tau_reio` | 0.0544 |
| `N_ur` | 3.046 |
| neutrinos | massless |
| `mu_mg` | 1.0 (baseline) and 1.00906 |

## The two checks the paper reports on this setup

1. **Baseline.** With `mu = 1` the unmodified run reproduces an independent integration of the growth
   equation to a few parts in 10^4, and the synchronous and Newtonian gauges agree to 0.014 per cent
   in `sigma_8`. Reproduced in `growth-numbers-transcribed.md`.
2. **Modified.** With `mu = 1.00906`, the numbers in `growth-numbers-transcribed.md`.

## What a repeat run should check

- The baseline reproduces `sigma_8(0) = 0.8111` at `Omega_m = 0.315` and `f sigma_8(0.5) = 0.47462`
  before any modification. If it does not, the discrepancy is in the setup, not in the physics. An
  earlier run reported `sigma_8(0) = 0.82301` and `f sigma_8(0.5) = 0.48089` on a superseded baseline
  with `Omega_m = 0.31377`; those figures do not match the code and are not what a repeat run should
  reproduce.
- `f sigma_8` at `z = 0.5` rises by 0.40 per cent at fixed `sigma_8(0)`, not by 5.5 per cent: the
  larger figure is the fixed-`A_s` one and is dominated by the amplitude shift.
- The sign. An earlier version of this calculation had it backwards; see the erratum.
