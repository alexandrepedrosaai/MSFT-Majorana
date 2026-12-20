namespace SiameseTwinAI.SafaSensors {
    open Microsoft.Quantum.Intrinsic;
    open Microsoft.Quantum.Measurement;

    function SensorNames() : String[] {
        return ["latency", "bandwidth", "loss", "coherence", "gradient", "activation", "attention", "memory"];
    }

    operation SampleSafaArray(nQubits : Int, decoherenceRate : Double) : Double[][] {
        mutable tensor = [];
        for sensor in 0 .. 7 {
            use qs = Qubit[nQubits];
            for q in qs { H(q); Rz((1.0 - decoherenceRate) * IntAsDouble(sensor + 1) / 8.0, q); }
            let row = [for q in qs -> if MResetZ(q) == One { 1.0 } else { 0.0 }];
            set tensor += [row];
        }
        return tensor;
    }
}
