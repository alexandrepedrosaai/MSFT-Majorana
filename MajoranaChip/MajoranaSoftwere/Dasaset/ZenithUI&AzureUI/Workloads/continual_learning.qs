namespace SiameseTwinAI.WebTransport {
    function EwcPenalty(weights : Double[], anchor : Double[], fisher : Double[]) : Double {
        return 400.0 * Fold(PlusD, 0.0, [for i in 0 .. Length(weights)-1 -> fisher[i] * (weights[i]-anchor[i])^2.0]);
    }

    function ReplayUpdate(weights : Double[], replay : Double[][], learningRate : Double) : Double[] {
        mutable updated = weights;
        for sample in replay {
            set updated = [for i in 0 .. Length(updated)-1 -> updated[i] - learningRate * sample[i % Length(sample)]];
        }
        return updated;
    }

    function MajoranaAnchorUpdate(anchor : Double[], weights : Double[], decoherenceRate : Double) : Double[] {
        return [for i in 0 .. Length(anchor)-1 -> (1.0-decoherenceRate)*weights[i] + decoherenceRate*anchor[i]];
    }

    function OnlineLearningCycle(weights : Double[], replay : Double[][], decoherenceRate : Double) : (Double[], Double[]) {
        let streams = 8; // independent WebTransport QUIC streams
        let trained = ReplayUpdate(weights, replay, 0.001 / IntAsDouble(streams));
        let anchor = MajoranaAnchorUpdate(weights, trained, decoherenceRate);
        return (trained, anchor);
    }
}
