namespace SiameseTwinAI.Majorana {
    open Microsoft.Quantum.Intrinsic;
    open Microsoft.Quantum.Math;

    /// Applies U(phi)=diag(1, exp(i phi)) to one qubit.
    operation MajoranaPhaseShift(phi : Double, target : Qubit) : Unit is Adj + Ctl {
        R1(phi, target);
    }

    operation ApplyRegisterPhase(phi : Double, register : Qubit[]) : Unit is Adj + Ctl {
        for q in register { MajoranaPhaseShift(phi, q); }
    }

    function CorrectedPhase(rawPhase : Double, decoherenceRate : Double) : Double {
        return rawPhase * (1.0 - decoherenceRate);
    }
}
