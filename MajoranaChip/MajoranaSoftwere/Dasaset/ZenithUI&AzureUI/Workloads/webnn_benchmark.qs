namespace SiameseTwinAI.Benchmark {
    function Backends() : String[] { return ["WebNN-DirectML", "WebNN-CoreML", "WebNN-XNNPACK", "ONNX-WebGPU", "ONNX-WASM", "ONNX-WebGL"]; }
    function GpuProfiles() : String[] { return ["RTX4090", "RTX4080", "RX7900XTX", "ArcA770", "M3Max", "Adreno740", "MaliG715"]; }

    function RooflineLatency(flops : Double, bytes : Double, peakFlops : Double, bandwidth : Double) : Double {
        return MaxD(flops / peakFlops, bytes / bandwidth);
    }

    function HolevoCapacity(probabilities : Double[]) : Double {
        mutable entropy = 0.0;
        for p in probabilities { if p > 0.0 { set entropy -= p * Log(p) / Log(2.0); } }
        return entropy;
    }

    function BenchmarkBf16(flops : Double, bytes : Double) : Double[][] {
        return [for backend in 0 .. 5 -> [for gpu in 0 .. 6 -> RooflineLatency(flops, bytes, 1.0e12*(1.0+IntAsDouble(gpu)), 1.0e11*(1.0+IntAsDouble(backend)))]];
    }
}
