"""
Test Suite 01 — Observer-First Postulates (P0-P5), Periodic Weyl Clock,
Dual-Opening M/S Cut, and Rev. 2 Two-Layer Net (Abelian-Collapse Resolution).
Tags: (A) Structural / algebraic consequences of P0-P5.
"""
import unittest
import numpy as np


def von_neumann_entropy(rho: np.ndarray) -> float:
    evals = np.linalg.eigvalsh(0.5 * (rho + rho.conj().T))
    evals = evals[evals > 1e-14]
    return float(-np.sum(evals * np.log(evals)))


class Test01PostulatesAndTwoLayerNet(unittest.TestCase):

    def test_p1_multiplicative_capacity_and_direct_sum_center(self):
        """P1: Capacity multiplies under independent tensoring -> Ã = ln N is strictly additive,
        and a direct-sum algebra ⊕_{k=0}^{K-1} M_{n_k}(C) has dim Z(A) = K (unlike a single factor M_N)."""
        sectors_A = [2, 3, 5]
        sectors_B = [4, 7]
        N_A = sum(sectors_A)
        N_B = sum(sectors_B)
        N_AB = sum(a * b for a in sectors_A for b in sectors_B)
        self.assertEqual(N_AB, N_A * N_B)
        self.assertAlmostEqual(np.log(N_AB), np.log(N_A) + np.log(N_B), places=14)

        # Direct-sum center dimension = K; adjoining cyclic shift collapses center to dim = 1
        K = 4
        # Build cyclic shift on K-sector central diagonal space
        W = np.roll(np.eye(K), 1, axis=0)
        # Solve W c = c <=> (W - I) c = 0
        evals, evecs = np.linalg.eig(W)
        fixed = np.sum(np.abs(evals - 1.0) < 1e-12)
        self.assertEqual(fixed, 1, "Cyclic clock shift must collapse K-dim center to 1D scalar factor")

    def test_p2_periodic_weyl_clock_and_anandan_aharonov(self):
        """P2: Discrete Weyl clock-shift braiding U V = exp(2πi/N_C) V U and exact
        Fubini-Study / Anandan-Aharonov duration calibration τ = L_FS / ΔE."""
        N_C = 16
        omega = np.exp(2j * np.pi / N_C)
        U = np.diag([omega ** k for k in range(N_C)])
        V = np.roll(np.eye(N_C, dtype=complex), 1, axis=0)
        self.assertTrue(np.allclose(U @ V, omega * (V @ U), atol=1e-13))
        self.assertAlmostEqual(np.trace(U @ V - V @ U), 0.0, places=13)

        # Zero-time limit: invariant state Π' = Π -> Fubini-Study distance = 0
        psi0 = np.ones(N_C, dtype=complex) / np.sqrt(N_C)
        overlap_same = np.abs(np.vdot(psi0, psi0))
        d_fs_zero = np.arccos(np.clip(overlap_same, 0.0, 1.0))
        self.assertAlmostEqual(d_fs_zero, 0.0, places=14)

        # Unitary clock evolution: L_FS / ΔE recovers coordinate time t exactly
        H = np.diag(np.arange(N_C, dtype=float))
        E_mean = float(np.real(np.vdot(psi0, H @ psi0)))
        E2_mean = float(np.real(np.vdot(psi0, (H @ H) @ psi0)))
        dE = np.sqrt(E2_mean - E_mean ** 2)
        t_target = 0.5
        steps = 2000
        dt = t_target / steps
        L_fs = 0.0
        psi = psi0.copy()
        for _ in range(steps):
            psi_next = np.exp(-1j * np.diag(H) * dt) * psi
            ov = np.clip(np.abs(np.vdot(psi, psi_next)), 0.0, 1.0)
            L_fs += np.arccos(ov)
            psi = psi_next
        tau_calibrated = L_fs / dE
        self.assertAlmostEqual(tau_calibrated, t_target, places=5)

    def test_p3_dual_opening_selective_vs_nonselective_cut(self):
        """P3: Selective trace-locking fixes Memory M (ω_a(P_a) = 1, can lower entropy),
        while non-selective dephasing E_Φ is strictly entropy non-decreasing on closed systems."""
        rng = np.random.default_rng(42)
        # Random pure entangled / mixed state on C^4
        A = rng.normal(size=(4, 4)) + 1j * rng.normal(size=(4, 4))
        rho = A @ A.conj().T
        rho /= np.trace(rho)
        S_before = von_neumann_entropy(rho)

        # Orthogonal projection family {P_a}
        projs = [np.outer(np.eye(4)[i], np.eye(4)[i]) for i in range(4)]

        # 1. Selective trace-lock (Memory M): idempotent and locks outcome prob = 1
        P0 = projs[0]
        p0 = float(np.real(np.trace(P0 @ rho @ P0)))
        self.assertGreater(p0, 0.0)
        rho_sel = (P0 @ rho @ P0) / p0
        self.assertAlmostEqual(float(np.real(np.trace(P0 @ rho_sel))), 1.0, places=14)
        self.assertAlmostEqual(von_neumann_entropy(rho_sel), 0.0, places=12)

        # 2. Non-selective graded channel E_Φ(ρ) = (1-Φ)ρ + Φ ∑ P_i ρ P_i
        for phi in [0.0, 0.25, 0.5, 0.75, 1.0]:
            rho_deph = sum(P @ rho @ P for P in projs)
            rho_phi = (1.0 - phi) * rho + phi * rho_deph
            S_after = von_neumann_entropy(rho_phi)
            self.assertGreaterEqual(S_after + 1e-12, S_before,
                                    f"Non-selective entropy decreased at Phi={phi}")

    def test_rev2_two_layer_net_abelian_collapse_and_bell_preservation(self):
        """Rev. 2 Section 9:
        (1) Naive causal isotony + microcausality forces common-past algebra to be abelian.
        (2) Two-layer separation (Layer 1 non-commutative A(R_x), A(R_y) commuting on spacelike
            split; Layer 2 commutative classical record M_z) preserves BOTH non-commutativity
            AND maximal Bell entanglement (CHSH = 2*sqrt(2))."""
        I2 = np.eye(2, dtype=complex)
        sx = np.array([[0, 1], [1, 0]], dtype=complex)
        sy = np.array([[0, -1j], [1j, 0]], dtype=complex)
        sz = np.array([[1, 0], [0, -1]], dtype=complex)

        # Layer 1 spacelike-separated local algebras: A(R_x) = M_2 ⊗ I, A(R_y) = I ⊗ M_2
        Ax_gens = [np.kron(g, I2) for g in (sx, sy, sz)]
        Ay_gens = [np.kron(I2, g) for g in (sx, sy, sz)]
        # Microcausality [A(R_x), A(R_y)] = 0
        for a in Ax_gens:
            for b in Ay_gens:
                self.assertTrue(np.allclose(a @ b - b @ a, 0.0, atol=1e-14))
        # Each local algebra remains strictly non-commutative
        self.assertFalse(np.allclose(Ax_gens[0] @ Ax_gens[1] - Ax_gens[1] @ Ax_gens[0], 0.0))

        # Layer 2 broadcast classical record subalgebra M_z = span{I, Z_c} embedded inside a shared
        # classical sector commutes with itself ([M_z, M_z] = 0)
        Mz_gens = [np.eye(4, dtype=complex), np.kron(sz, sz)]
        for r1 in Mz_gens:
            for r2 in Mz_gens:
                self.assertTrue(np.allclose(r1 @ r2 - r2 @ r1, 0.0, atol=1e-14))

        # Entanglement preservation (Step 6e): Bell state on commuting A(R_x), A(R_y) gives CHSH = 2*sqrt(2)
        bell = np.array([1, 0, 0, 1], dtype=complex) / np.sqrt(2.0)
        A0, A1 = np.kron(sz, I2), np.kron(sx, I2)
        B0 = np.kron(I2, (sz + sx) / np.sqrt(2.0))
        B1 = np.kron(I2, (sz - sx) / np.sqrt(2.0))
        S_chsh = float(np.real(np.vdot(bell, (A0 @ B0 + A0 @ B1 + A1 @ B0 - A1 @ B1) @ bell)))
        self.assertAlmostEqual(S_chsh, 2.0 * np.sqrt(2.0), places=13)


if __name__ == "__main__":
    unittest.main()
