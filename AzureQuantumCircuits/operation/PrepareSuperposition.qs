namespace AzureQuantumCircuits {
 
    operation PrepareSuperposition(q : Qubit) : Unit {
        H(q);
    }
 
    operation PrepareBellPair(
        control : Qubit,
        target : Qubit
    ) : Unit {
        H(control);
        CNOT(control, target);
    }
 
    operation ApplyQuantumRotations(
        q : Qubit,
        theta : Double,
        phi : Double
    ) : Unit {
        Rx(theta, q);
        Ry(phi, q);
        Rz(theta + phi, q);
    }
 
    operation PrepareGHZ(
        q0 : Qubit,
        q1 : Qubit,
        q2 : Qubit
    ) : Unit {
        H(q0);
        CNOT(q0, q1);
        CNOT(q1, q2);
    }
 
    operation ApplyPhaseCircuit(
        q : Qubit
    ) : Unit {
        H(q);
        T(q);
        S(q);
        H(q);
    }
 
    operation MeasureAndReset(
        q : Qubit
    ) : Result {
        let result = M(q);
        Reset(q);
        return result;
    }
 
    @EntryPoint()
    operation Main() : Result[] {
 
        use register = Qubit[3];
 
        PrepareGHZ(
            register[0],
            register[1],
            register[2]
        );
 
        let r0 = M(register[0]);
        let r1 = M(register[1]);
        let r2 = M(register[2]);
 
        Reset(register[0]);
        Reset(register[1]);
        Reset(register[2]);
 
        return [r0, r1, r2];
    }
}
