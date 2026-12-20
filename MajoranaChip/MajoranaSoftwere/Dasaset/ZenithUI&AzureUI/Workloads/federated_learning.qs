namespace SiameseTwinAI.Federated {
    function FedAvg(clientWeights : Double[][]) : Double[] {
        let clients = Length(clientWeights);
        return [for j in 0 .. Length(clientWeights[0])-1 -> Fold(PlusD, 0.0, [for c in 0 .. clients-1 -> clientWeights[c][j]]) / IntAsDouble(clients)];
    }

    function FedProx(local : Double[], global : Double[], mu : Double) : Double[] {
        return [for i in 0 .. Length(local)-1 -> local[i] - mu * (local[i] - global[i])];
    }

    function Scaffold(local : Double[], localControl : Double[], globalControl : Double[]) : Double[] {
        return [for i in 0 .. Length(local)-1 -> local[i] - localControl[i] + globalControl[i]];
    }

    function GaussianDpScale(sensitivity : Double, epsilon : Double, delta : Double) : Double {
        return sensitivity * Sqrt(2.0 * Log(1.25 / delta)) / epsilon;
    }

    function RenyiDpAccount(rounds : Int, epsilon : Double) : Double { return Sqrt(IntAsDouble(rounds)) * epsilon; }
    function SecretShare(value : Double, share : Double) : Double[] { return [share, value-share]; }
    function RoundHash(round : Int, weights : Double[]) : Int { return Fold(XorI, round, [for w in weights -> DoubleAsInt(AbsD(w)*1000000.0)]); }

    function FederatedRound(clientWeights : Double[][]) : (Double[], Double, Int) {
        let epsilon = 1.0;
        let aggregate = FedAvg(clientWeights); // four WebTransport clients supplied by global entry point
        return (aggregate, RenyiDpAccount(1, epsilon), RoundHash(1, aggregate));
    }
}
