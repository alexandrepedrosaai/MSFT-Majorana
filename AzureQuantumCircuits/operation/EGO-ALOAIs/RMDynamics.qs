    // ============================================================
    // 10. Relativistic Majorana Dynamics (Extended)
    // ============================================================

    // Line 201: Relativistic gamma factor
    operation GammaFactor(v : Double, c : Double) : Double {
        return 1.0 / Sqrt(1.0 - (v * v) / (c * c));
    }

    // Line 202: Majorana relativistic boost
    operation MajoranaBoost(m : MajoranaMode, v : Double, c : Double) : MajoranaMode {
        let gamma = GammaFactor(v, c);
        let (a, b) = m;
        return MajoranaMode(a * gamma, b * gamma);
    }

    // Line 203: Tensor‑weighted relativistic boost
    operation TensorBoost(m : MajoranaMode, v : Double, c : Double, sc : SuperconductingTensor)
        : MajoranaMode {
        let boosted = MajoranaBoost(m, v, c);
        let (a, b) = boosted;
        let (op, ph, curv) = sc;
        let w = op * Cos(ph) + curv * Sin(ph);
        return MajoranaMode(a * w, b * w);
    }

    // Line 204: Relativistic dispersion relation
    operation DispersionRelation(p : Double, m : Double, c : Double) : Double {
        return Sqrt(p * p * c * c + m * m * c * c * c * c);
    }

    // Line 205: Majorana dispersion update
    operation UpdateDispersion(m : MajoranaMode, p : Double, mass : Double, c : Double)
        : MajoranaMode {
        let energy = DispersionRelation(p, mass, c);
        let (a, b) = m;
        return MajoranaMode(a * energy, b * energy);
    }

    // Line 206: Tensor‑enhanced dispersion
    operation TensorDispersion(m : MajoranaMode, p : Double, mass : Double, c : Double,
                               sc : SuperconductingTensor)
        : MajoranaMode {
        let disp = UpdateDispersion(m, p, mass, c);
        let (a, b) = disp;
        let (op, ph, curv) = sc;
        let w = op * Cos(ph) + curv * Sin(ph);
        return MajoranaMode(a * w, b * w);
    }

    // ============================================================
    // 11. Extended Tensor Algebra for Relativistic Systems
    // ============================================================

    // Line 207: 4‑tensor addition
    operation AddTensor(A : Double[][], B : Double[][]) : Double[][] {
        mutable R = A;
        for i in 0..3 {
            for j in 0..3 {
                set R w/= i <- SetItem(R[i], j, A[i][j] + B[i][j]);
            }
        }
        return R;
    }

    // Line 208: 4‑tensor subtraction
    operation SubTensor(A : Double[][], B : Double[][]) : Double[][] {
        mutable R = A;
        for i in 0..3 {
            for j in 0..3 {
                set R w/= i <- SetItem(R[i], j, A[i][j] - B[i][j]);
            }
        }
        return R;
    }

    // Line 209: Tensor scalar multiplication
    operation ScaleTensor4(A : Double[][], s : Double) : Double[][] {
        mutable R = A;
        for i in 0..3 {
            for j in 0..3 {
                set R w/= i <- SetItem(R[i], j, A[i][j] * s);
            }
        }
        return R;
    }

    // Line 210: Tensor Frobenius norm
    operation TensorNorm(A : Double[][]) : Double {
        mutable sum = 0.0;
        for i in 0..3 {
            for j in 0..3 {
                set sum += A[i][j] * A[i][j];
            }
        }
        return Sqrt(sum);
    }

    // Line 211: Tensor symmetrization
    operation SymmetrizeTensor(A : Double[][]) : Double[][] {
        mutable R = A;
        for i in 0..3 {
            for j in 0..3 {
                let avg = 0.5 * (A[i][j] + A[j][i]);
                set R w/= i <- SetItem(R[i], j, avg);
            }
        }
        return R;
    }

    // Line 212: Tensor antisymmetrization
    operation AntiSymmetrizeTensor(A : Double[][]) : Double[][] {
        mutable R = A;
        for i in 0..3 {
            for j in 0..3 {
                let val = 0.5 * (A[i][j] - A[j][i]);
                set R w/= i <- SetItem(R[i], j, val);
            }
        }
        return R;
    }

    // ============================================================
    // 12. Topological Superconductivity — Advanced Models
    // ============================================================

    // Line 213: Bogoliubov–de Gennes Hamiltonian (conceptual)
    operation BdGHamiltonian(mu : Double, delta : Double, k : Double) : Double {
        return Sqrt((k * k - mu) * (k * k - mu) + delta * delta);
    }

    // Line 214: BdG quasiparticle energy
    operation BdGEnergy(mu : Double, delta : Double, k : Double) : Double {
        return BdGHamiltonian(mu, delta, k);
    }

    // Line 215: Topological index from BdG
    operation BdGIndex(mu : Double, delta : Double) : Double {
        return delta / (Abs(mu) + 1e-9);
    }

    // Line 216: Relativistic BdG correction
    operation RelativisticBdG(mu : Double, delta : Double, p : Double, c : Double) : Double {
        let base = BdGIndex(mu, delta);
        let correction = p * p / (c * c);
        return base + correction;
    }

    // Line 217: Tensor‑enhanced BdG index
    operation TensorBdG(mu : Double, delta : Double, sc : SuperconductingTensor) : Double {
        let base = BdGIndex(mu, delta);
        let (op, ph, curv) = sc;
        return base + op * Cos(ph) + curv * Sin(ph);
    }

    // Line 218: Majorana zero mode probability
    operation ZeroModeProbability(delta : Double, mu : Double, t : Double) : Double {
        if (IsMajoranaZeroMode(mu, t, delta)) {
            return 1.0 / (Abs(mu) + 1e-9);
        }
        return 0.0;
    }

    // Line 219: Tensor‑weighted zero mode probability
    operation TensorZeroMode(delta : Double, mu : Double, t : Double, sc : SuperconductingTensor)
        : Double {
        let base = ZeroModeProbability(delta, mu, t);
        let (op, ph, curv) = sc;
        return base * (op + Cos(ph) + curv);
    }

    // ============================================================
    // 13. Majorana Field Operators (Conceptual)
    // ============================================================

    // Line 220: Majorana field amplitude
    operation MajoranaField(m : MajoranaMode, x : Double) : Double {
        let (a, b) = m;
        return a * Cos(x) + b * Sin(x);
    }

    // Line 221: Relativistic field propagation
    operation RelativisticField(m : MajoranaMode, x : Double, t : Double, c : Double)
        : Double {
        let (a, b) = m;
        return a * Cos(x - c * t) + b * Sin(x - c * t);
    }

    // Line 222: Tensor‑weighted field propagation
    operation TensorField(m : MajoranaMode, x : Double, t : Double, c : Double,
                          sc : SuperconductingTensor)
        : Double {
        let base = RelativisticField(m, x, t, c);
        let (op, ph, curv) = sc;
        return base * (op * Cos(ph) + curv * Sin(ph));
    }

    // Line 223: Majorana field interference
    operation FieldInterference(m1 : MajoranaMode, m2 : MajoranaMode, x : Double) : Double {
        return MajoranaField(m1, x) + MajoranaField(m2, x);
    }

    // Line 224: Tensor‑weighted interference
    operation TensorInterference(m1 : MajoranaMode, m2 : MajoranaMode, x : Double,
                                 sc : SuperconductingTensor)
        : Double {
        let base = FieldInterference(m1, m2, x);
        let (op, ph, curv) = sc;
        return base * (op + Cos(ph) + curv);
    }

    // Lines 225–280 reserved for continuation…
}





