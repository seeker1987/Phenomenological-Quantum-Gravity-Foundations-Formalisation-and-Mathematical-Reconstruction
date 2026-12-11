# results/

The numbers in Section 6 of the paper, and where each of them comes from.

The growth calculation is in `../tests/test_05_cosmology_khronometric_growth.py`. It integrates
`delta'' + (2 + d ln H / d ln a) delta' - (3/2) Omega_m(a) mu delta = 0` from recombination at
`z = 1000`, with `Omega_m = 0.315`, `mu = 1 + (3/2) c_2 = 1.00906`, and a present-day amplitude of
`sigma_8(0) = 0.8111`. Running the suite reproduces the shifts quoted in the paper.

`growth-numbers-transcribed.md` carries the tables as printed, with the baseline stated, so they can
be read without the LaTeX.

`CLASS-SETUP.md` records the CLASS configuration an earlier draft reported. No CLASS output is in
this repository: the growth equation is integrated directly instead, and the paper says so.
