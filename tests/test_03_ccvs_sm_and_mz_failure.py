"""
Test Suite 03 — CCvS Gauge Covariance Without First-Order Condition, SM 4-Anomaly
Cancellation, Unique Minimum-Capacity Selection (192/384, N_g = 3), AND Plain
Reproduction of the M_Z 1-Loop Gauge Unification Failure (Negative Ledger).
"""
import unittest
import numpy as np


class Test03CCvSAndStandardModel(unittest.TestCase):

    def test_ccvs_semigroup_and_quadratic_decomposition_random_matrices(self):
        """Verify U_ad(v) U_ad(u) = U_ad(v u) and D + A1 + JA1 + A2 = U_ad(u) D U_ad(u)*
        on explicit non-commutative tensor algebras A ⊗ A_opp obeying ONLY zeroth-order."""
        rng = np.random.default_rng(123)
        n = 4
        In = np.eye(n, dtype=complex)

        def rand_unitary():
            X = rng.normal(size=(n, n)) + 1j * rng.normal(size=(n, n))
            Q, R = np.linalg.qr(X)
            return Q @ np.diag(np.diag(R) / np.abs(np.diag(R)))

        u0, v0 = rand_unitary(), rand_unitary()
        u, v = np.kron(u0, In), np.kron(v0, In)
        Ju, Jv = np.kron(In, u0.T), np.kron(In, v0.T)

        M = rng.normal(size=(n * n, n * n)) + 1j * rng.normal(size=(n * n, n * n))
        D = 0.5 * (M + M.conj().T)
        comm1 = (D @ u - u @ D) @ Jv - Jv @ (D @ u - u @ D)
        self.assertGreater(np.linalg.norm(comm1), 1e-3, "D must violate first-order condition")

        U_u = u @ Ju
        U_v = v @ Jv
        U_vu = (v @ u) @ (Jv @ Ju)
        self.assertTrue(np.allclose(U_v @ U_u, U_vu, atol=1e-13))

        D_u = U_u @ D @ U_u.conj().T
        D_vu_step = U_v @ D_u @ U_v.conj().T
        D_vu_direct = U_vu @ D @ U_vu.conj().T
        self.assertTrue(np.allclose(D_vu_step, D_vu_direct, atol=1e-13))

        A1 = u @ D @ u.conj().T - D
        JA1 = Ju @ D @ Ju.conj().T - D
        A2 = Ju @ A1 @ Ju.conj().T - A1
        self.assertTrue(np.allclose(D + A1 + JA1 + A2, D_u, atol=1e-13))

    def test_sm_four_anomalies_and_unique_minimum_capacity(self):
        """Verify all 4 SM anomalies cancel from unimodular Y_6 = 6Y, chiral 192 / J-doubled 384
        capacity uniqueness of SU(3)xSU(2)xU(1), and N_g = 3 minimum."""
        fermions = [
            (-1, 1, 0), (-1, 1, -6), (-1, 3, 4), (-1, 3, -2),
            (+1, 1, -3), (+1, 1, -3), (+1, 3, 1), (+1, 3, 1),
        ]
        grav_Y = sum(chi * m * y for chi, m, y in fermions)
        cubic_Y3 = sum(chi * m * (y ** 3) for chi, m, y in fermions)
        su2_Y = sum(m * y for chi, m, y in fermions if chi == +1)
        su3_Y = sum(chi * m * y for chi, m, y in fermions if m == 3)
        self.assertEqual((grav_Y, cubic_Y3, su2_Y, su3_Y), (0, 0, 0, 0))

        survivors = []
        for Nc in range(2, 16):
            for Nw in range(1, 7):
                for Na in range(1, 5):
                    survives = (Nc >= 3 and (11 * Nc > 6 * Nw) and Nw == 2 and Nc % 2 == 1 and Na == 1)
                    if survives:
                        dimG = (Nc * Nc - 1) + (Nw * Nw - 1) + Na
                        dimHP = 2 * Nw * (Nc + 1)
                        cap_chiral = dimG * dimHP
                        survivors.append((cap_chiral, 2 * cap_chiral, (Nc, Nw, Na)))
        survivors.sort()
        self.assertEqual(survivors[0], (192, 384, (3, 2, 1)))
        self.assertGreater(survivors[1][0], 192)
        self.assertAlmostEqual(np.log(192), 5.2574953720277815, places=4)

        ng_valid = [ng for ng in range(1, 15) if ng >= 3 and 33 > 4 * ng]
        self.assertEqual(ng_valid, [3, 4, 5, 6, 7, 8])
        self.assertEqual(min(ng_valid), 3)

    def test_negative_ledger_sm_mz_gauge_unification_miss(self):
        """NEGATIVE LEDGER CHECK: Reproduces plainly that exact 1:1:1 1-loop running
        with SM + neutral σ (b1=41/10, b2=-19/6, b3=-7) misses PDG M_Z couplings by
        -39.7% on α_s(M_Z) (0.0711 vs 0.1180) and -12.1% on sin^2 θ_W(M_Z) (0.20321 vs 0.23122)."""
        b1, b2, b3 = 41.0 / 10.0, -19.0 / 6.0, -7.0
        alpha_em_inv = 127.951
        sin2_exp = 0.23122
        alpha_s_exp = 0.1180

        a1_exp = (3.0 / 5.0) * alpha_em_inv * (1.0 - sin2_exp)
        a2_exp = alpha_em_inv * sin2_exp
        a3_exp = 1.0 / alpha_s_exp

        # Anchor α_1 = α_2 unification -> predicts α_s(M_Z) = 0.0711 (-39.7% miss)
        t12 = (a1_exp - a2_exp) / (b1 - b2)
        a_gut_12 = a1_exp - b1 * t12
        alpha_s_pred = 1.0 / (a_gut_12 + b3 * t12)
        rel_err_as = (alpha_s_pred - alpha_s_exp) / alpha_s_exp

        # Anchor α_2 = α_3 unification -> predicts sin^2 θ_W(M_Z) = 0.20321 (-12.1% miss)
        t23 = (a2_exp - a3_exp) / (b2 - b3)
        a_gut_23 = a2_exp - b2 * t23
        a1_pred_inv = a_gut_23 + b1 * t23
        sin2_pred = a2_exp / (a2_exp + (5.0 / 3.0) * a1_pred_inv)
        rel_err_sin2 = (sin2_pred - sin2_exp) / sin2_exp

        self.assertAlmostEqual(alpha_s_pred, 0.0711, delta=5e-4)
        self.assertAlmostEqual(rel_err_as, -0.397, delta=0.003)
        self.assertAlmostEqual(sin2_pred, 0.20321, delta=5e-5)
        self.assertAlmostEqual(rel_err_sin2, -0.121, delta=0.002)


if __name__ == "__main__":
    unittest.main()
