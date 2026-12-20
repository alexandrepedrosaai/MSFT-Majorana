namespace SiameseTwinAI.SafaSensors {
    function Relu(x : Double) : Double { return MaxD(0.0, x); }

    function Conv1D(input : Double[], kernel : Double[]) : Double[] {
        let width = Length(input) - Length(kernel) + 1;
        return [for i in 0 .. width - 1 ->
            Relu(Fold(PlusD, 0.0, [for k in 0 .. Length(kernel) - 1 -> input[i + k] * kernel[k]]))];
    }

    function GlobalAveragePool(features : Double[]) : Double {
        return Fold(PlusD, 0.0, features) / IntAsDouble(Length(features));
    }

    function SafaCnnBf16(sensorTensor : Double[][]) : Double[] {
        let kernels = [[0.25, 0.5], [0.5, -0.25], [0.75, 0.125], [1.0, -0.5]];
        mutable projected = [];
        for row in sensorTensor {
            mutable layer = row;
            for kernel in kernels {
                if Length(layer) >= Length(kernel) { set layer = Conv1D(layer, kernel); }
            }
            set projected += [GlobalAveragePool(layer)];
        }
        return projected; // WebGPU host binds BF16 storage and fused ReLU kernels.
    }
}
