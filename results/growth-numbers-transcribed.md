# The growth numbers

Quoted from `../paper/physics-from-within.pdf`, Section 6.2 and the two errata. Reproduced by
`../tests/test_05_cosmology_khronometric_growth.py`, which integrates the growth equation directly
with `Omega_m = 0.315`, `sigma_8(0) = 0.8111` and `mu` applied from recombination.

## The quantity

The one-loop stiffness of the preferred foliation gives

    G_cosmo / G_N = 1 / (1 + (3/2) c_2) in [0.9866, 0.9943]     (0.99102 for the KMS aperture, c_2 = 0.00604)

Structure growth responds to the coupling in the Poisson equation, which is the reciprocal:

    mu = G_N / G_cosmo = 1 + (3/2) c_2 = 1.00906

## Table 3. The result

`f sigma_8` at `mu = 1` and `mu = 1.00906`, with the fractional change at fixed `A_s` and at fixed
`sigma_8(0)`. The fixed-`sigma_8` column isolates the growth history from the amplitude.

| z | mu = 1 | mu = 1.00906 | change (fixed `A_s`) | change (fixed `sigma_8(0)`) |
|---|---|---|---|---|
| 0.0 | 0.42753 | 0.44576 | +4.26% | +0.55% |
| 0.5 | 0.47462 | 0.49410 | +4.10% | +0.40% |
| 1.0 | 0.43146 | 0.44858 | +3.97% | +0.27% |
| 1.5 | 0.37440 | 0.38883 | +3.85% | +0.16% |

At fixed `A_s`, `sigma_8(0)` moves from 0.8111 to 0.8410, an increase of 3.69 per cent. The linear
power spectrum scales with the square of the growth factor, so `P_mu/P_LCDM = 1.075` across the
linear range.

The number to quote is the 0.40 per cent enhancement at `z = 0.5` at fixed `sigma_8`, 0.403 per cent
to three digits. The fixed-`A_s` figure of 4.1 per cent is not an independent prediction of the same
weight: it is dominated by the 3.7 per cent shift in `sigma_8(0)`, which a fit to the cosmic
microwave background absorbs by adjusting `A_s`.

The growth rate alone shifts by +0.554 per cent at `z = 0`, +0.548 at `z = 0.5`, +0.546 at `z = 1.0`
and +0.545 at `z = 1.5`. The matter-era analytic check gives `p = 1.005425` and `delta f / f =
+0.5425` per cent.

## The observational yardstick

BOSS DR12 gives `f sigma_8(0.51) = 0.458 +- 0.035 (stat) +- 0.015 (syst)`, a six per cent test;
eBOSS LRG gives `f sigma_8(0.698) = 0.473 +- 0.044`, a 9.4 per cent measurement; DESI 2024 full-shape
gives `sigma_8 = 0.841 +- 0.034`, four per cent. A 4.1 per cent shift is about two thirds of the BOSS
error in a single bin, and a 0.4 per cent shift is far below the noise. The growth signature is not
detectable with current or near-term redshift-space data.

## The errata

The first: earlier drafts reported a suppression of 3.9 to 4.2 per cent, or a +4.31 per cent excess,
because the script used the reciprocal of the correct growth factor, taking `G_eff/G = 0.9910` where
the growth equation takes `G_N/G_cosmo = 1.00906`. The corrected result is an enhancement.

The second: the fixed-amplitude figures were computed on a baseline that did not match the
verification code, `sigma_8(0) = 0.82301` with `Omega_m = 0.31377` against the code's 0.8111 and
0.315. Rebuilt on the code's baseline, the fixed-`A_s` change at `z = 0.5` is +4.10 per cent rather
than +5.47, and the `sigma_8(0)` shift is 3.69 per cent rather than 5.05. The fixed-`sigma_8` column
is unaffected.
