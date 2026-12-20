namespace SiameseTwinAI.Majorana {
    open Microsoft.Quantum.Math;

    function OuterProduct(state : Complex[]) : Complex[][] {
        mutable rho = [];
        for a in state {
            mutable row = [];
            for b in state {
                set row += [a * Complex(Real(b), -Imag(b))];
            }
            set rho += [row];
        }
        return rho;
    }

    function Purity(rho : Complex[][]) : Double {
        mutable value = 0.0;
        for i in 0 .. Length(rho) - 1 {
            for j in 0 .. Length(rho) - 1 {
                let z = rho[i][j];
                set value += Real(z) * Real(z) + Imag(z) * Imag(z);
            }
        }
        return value;
    }

    function HilbertCorrection(rho : Complex[][], rate : Double) : Complex[][] {
        let dim = Length(rho);
        return [for i in 0 .. dim - 1 ->
            [for j in 0 .. dim - 1 ->
                (1.0 - rate) * rho[i][j] +
                (if i == j { Complex(rate / IntAsDouble(dim), 0.0) } else { Complex(0.0, 0.0) })]];
    }
}
