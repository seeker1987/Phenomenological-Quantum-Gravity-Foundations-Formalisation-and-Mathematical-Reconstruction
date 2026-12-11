"""
Test Suite 02 — 4D Lorentzian Clifford Algebra, Krein Fundamental Symmetry β = i γ^0,
Exact Krein Self-Adjointness, and Timelike Cross-Term Selection in D_PQG† D_PQG.
Tags: (A)/(C) Core algebraic mechanism isolating T_0 ⊗ D_F.
"""
import unittest
import numpy as np


def build_lorentzian_gammas():
    g0 = np.diag([-1j, -1j, 1j, 1j])
    s1 = np.array([[0, 1], [1, 0]], dtype=complex)
    s2 = np.array([[0, -1j], [1j, 0]], dtype=complex)
    s3 = np.array([[1, 0], [0, -1]], dtype=complex)
    z2 = np.zeros((2, 2), dtype=complex)
    g1 = np.block([[z2, s1], [s1, z2]])
    g2 = np.block([[z2, s2], [s2, z2]])
    g3 = np.block([[z2, s3], [s3, z2]])
    g5 = 1j * g0 @ g1 @ g2 @ g3
    beta = 1j * g0
    return [g0, g1, g2, g3], g5, beta


class Test02KreinCliffordAndDirac(unittest.TestCase):

    def test_lorentzian_clifford_signature_minus_plus_plus_plus(self):
        gammas, g5, beta = build_lorentzian_gammas()
        eta = [-1.0, 1.0, 1.0, 1.0]
        I4 = np.eye(4, dtype=complex)
        for mu in range(4):
            for nu in range(4):
                ac = gammas[mu] @ gammas[nu] + gammas[nu] @ gammas[mu]
                target = (2.0 * eta[mu] * I4) if mu == nu else np.zeros((4, 4))
                self.assertTrue(np.allclose(ac, target, atol=1e-14))
        self.assertTrue(np.allclose(beta.conj().T, beta, atol=1e-14))
        self.assertTrue(np.allclose(beta @ beta, I4, atol=1e-14))
        self.assertTrue(np.allclose(g5.conj().T, g5, atol=1e-14))
        self.assertTrue(np.allclose(g5 @ g5, I4, atol=1e-14))
        for mu in range(4):
            self.assertTrue(np.allclose(g5 @ gammas[mu] + gammas[mu] @ g5, 0.0, atol=1e-14))

    def test_exact_krein_self_adjointness_full_operator(self):
        """Construct an explicit finite-dimensional unified operator D_PQG = (∑ i γ^μ ⊗ T_μ) ⊗ I_F
        + (i γ_5 ⊗ I_M) ⊗ D_F with Hermitian T_μ and Hermitian D_F; verify β D_PQG† β = D_PQG
        to machine precision (0.00 error)."""
        gammas, g5, beta = build_lorentzian_gammas()
        rng = np.random.default_rng(7)
        NM, NF = 6, 4

        def rand_herm(n):
            M = rng.normal(size=(n, n)) + 1j * rng.normal(size=(n, n))
            return 0.5 * (M + M.conj().T)

        T = [rand_herm(NM) for _ in range(4)]
        DF = rand_herm(NF)
        IM = np.eye(NM, dtype=complex)
        IF = np.eye(NF, dtype=complex)

        D_M = sum(np.kron(1j * gammas[mu], T[mu]) for mu in range(4))
        D_PQG = np.kron(D_M, IF) + np.kron(np.kron(1j * g5, IM), DF)
        Beta_tot = np.kron(np.kron(beta, IM), IF)

        err = np.linalg.norm(Beta_tot @ D_PQG.conj().T @ Beta_tot - D_PQG)
        self.assertLess(err, 1e-13, f"Krein self-adjointness failed: err={err}")

        # Verify positive semi-definiteness of Krein-positive regulator D_PQG† D_PQG
        evals = np.linalg.eigvalsh(D_PQG.conj().T @ D_PQG)
        self.assertGreaterEqual(np.min(evals), -1e-12)

    def test_krein_cross_term_selects_purely_timelike_direction(self):
        """In D_PQG† D_PQG, the cross-term coefficient (i γ^μ)† (i γ_5) + (i γ_5)† (i γ^μ)
        vanishes IDENTICALLY for spatial μ = 1, 2, 3 and equals -2 γ^0 γ_5 for μ = 0."""
        gammas, g5, _ = build_lorentzian_gammas()
        ig5 = 1j * g5
        for mu in range(4):
            igm = 1j * gammas[mu]
            cross = igm.conj().T @ ig5 + ig5.conj().T @ igm
            if mu == 0:
                expected = -2.0 * (gammas[0] @ g5)
                self.assertTrue(np.allclose(cross, expected, atol=1e-14))
                self.assertGreater(np.linalg.norm(cross), 1.0)
            else:
                self.assertTrue(np.allclose(cross, 0.0, atol=1e-14),
                                f"Spatial cross-term mu={mu} did not vanish!")


if __name__ == "__main__":
    unittest.main()
