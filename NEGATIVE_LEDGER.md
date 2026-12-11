# Negative Ledger — Plainly Reported Failures, Kills, and Open Obstructions

Honesty outranks impressiveness. Every failed check, killed variant, and unsolved obstruction of the Phenomenological Quantum Gravity (PQG) programme is recorded here explicitly alongside reproducible tests in `tests/`.

## 1. Reproducible Failures & Empirical Tensions

| Item | Result | Status / Test Reference |
| :--- | :--- | :--- |
| **SM 1-Loop $M_Z$ Gauge Unification Miss** | Exact $1:1:1$ unification with SM + neutral $\sigma$ ($b_1=41/10, b_2=-19/6, b_3=-7$) misses PDG $M_Z$ couplings by **$-39.7\%$** on $\alpha_s(M_Z)$ ($0.0711$ vs. $0.1180$) when anchoring $\alpha_1=\alpha_2$, and **$-12.1\%$** on $\sin^2\theta_W(M_Z)$ ($0.20321$ vs. $0.23122$) when anchoring $\alpha_2=\alpha_3$. | Plainly logged failure (`tests/test_03_ccvs_sm_and_mz_failure.py`) |
| **Collins–Perez–Sudarsky 1-Loop LV Naturalness** | Pure trace-expansion khronometric slice ($\alpha_K=\beta_K=0, \lambda_K=c_2$) passes GW170817, PPN, and tree-level GRB bounds, but 1-loop SM radiative protection keeping $\alpha_K, \beta_K < 10^{-15}$ and QED LV $< 10^{-20}$ is **not proved**. | Critical open obstruction |
| **Fixed-Cutoff Non-Convergence** | Evaluating $\mathcal{D}_{\mathrm{PQG}}$ at fixed $\Lambda=5.0$ while growing $K_{\max}=1\dots 5$ diverges ($c_{\mathrm{EH}}/C_{\mathrm{eff}}$ drifts $0.051 \to 0.412$); scaling $\Lambda(K)=2K_{\max}$ is required for smooth $1/K_{\max}$ convergence. | Logged scaling requirement |
| **Power-Law Lehmann Aperture Outlier** | Power-law Lehmann aperture ($I_{\mathrm{reg}}=1.50 \implies G_{\mathrm{cosmo}}/G_N = 0.98659$) sits **$2.17\sigma$** outside DESI DR2+CMB ($0.9920 \pm 0.0025$), disfavored relative to smooth exponential/Gaussian profiles. | Logged empirical tension (`tests/test_05_cosmology_khronometric_growth.py`) |
| **Over-Constrained $\mathbb{Z}_3$ Neutrino Fits** | Cutting the $\mathbb{Z}_3$ seesaw below 5 parameters fails cleanly (3-param $\chi^2/\mathrm{dof}=627.4/3$; 4-param $\chi^2/\mathrm{dof}=10.52/2$ forcing $\sin^2\theta_{23}=0.508$ vs. NuFIT 6.0 $0.572$). Removed from Paper 1. | Deferred to separate study |
| **Killed Regulators & Noise Models** | Naive Lorentzian $\exp(-\mathcal{D}^2/\Lambda^2)$ diverges on timelike modes; entire $e^{-s^2}$ blows up along the imaginary axis (Phragmén–Lindelöf); Category II-Flat geontropic noise is ruled out $55\times$ by LIGO O4; closed $q$-Virasoro spin-2 ghost (`F2-02`) and QFI critical divergence (`F4-05`) are ruled out. | Logged kills (`tests/test_06_bh_entropy_unitarity_and_negative_ledger.py`) |
| **Cosmological Tensions Requiring Full Boltzmann MCMC** | $\sum m_\nu \approx 0.066\text{--}0.091\text{ eV}$ vs. tight $\Lambda\mathrm{CDM}$ DESI DR2 bounds requires a full CLASS/CAMB MCMC run with $G_{\mathrm{cosmo}}/G_N = 0.991$; $H^2R$ inflation $n_s \approx 0.965\text{--}0.968$ (Tag B) sits $\sim 1.5\text{--}2\sigma$ below ACT DR6. | Open observational check |

## 2. Unsolved Foundational Milestones (Open Ledger)

1. **Open Premise O1:** Deriving Lorentzian causal cone structure (distinguishing spacetime) from finite-capacity disclosure order alone.
2. **Open Premise O2:** Deriving $D = 4$ spacetime dimensions (currently inherited from observation at Steps 4 & 5).
3. **Asserted Postulate P5:** Proving $1/C$ saddle-point concentration onto Lovelock/Einstein solutions from `P1`'s finite-capacity algebra rather than asserting it.
4. **Local 4D General Relativity & Black-Hole Microstates:** Completing the Jacobson + Corollary Discharge local-horizon route, deriving Stelle ghost removal and spectral positivity dynamically from $\mathcal{D}_{\mathrm{PQG}}$, and deriving $S/(A_{\mathrm{dyn}}/G_{\mathrm{dyn}})=1/4$ plus a dynamical Page curve directly from $\mathcal{D}_{\mathrm{PQG}}$.
5. **Five-Countermodel Exclusion:** Deriving complex $C^*$-structure and the Born rule from `P0`–`P5` while explicitly excluding finite classical probability, real QM, quaternionic QM, and GPTs.
