namespace SiameseTwinAI.WebGPU {
    function Workgroups() : Int[] { return [32, 64, 128, 256]; }
    function Tiles() : Int[] { return [8, 16, 32]; }
    function FusionPatterns() : String[] { return ["matmul-relu", "conv-bias-relu", "qkv-flash", "full-pipeline"]; }

    function PipelineLatency(workgroup : Int, tile : Int, fusedOps : Int, quantized : Bool) : Double {
        let compute = 1000.0 / IntAsDouble(workgroup);
        let memory = 256.0 / IntAsDouble(tile);
        let fusion = 1.0 / IntAsDouble(fusedOps);
        let quant = if quantized { 0.65 } else { 1.0 };
        return (compute + memory) * fusion * quant;
    }

    function GroverConfigOracle(index : Int, threshold : Double) : Bool {
        let wg = Workgroups()[index % 4];
        let tile = Tiles()[(index / 4) % 3];
        let fused = 1 + ((index / 12) % 4);
        return PipelineLatency(wg, tile, fused, true) <= threshold;
    }

    function TiledMatMulCost(m : Int, n : Int, k : Int, tile : Int) : Int { return (m*n*k) / tile; }
    function FlashAttentionMemory(sequence : Int, heads : Int) : Int { return sequence * heads; } // O(sequence)
    function OptimizeBf16() : (Int, Int, Double) { return (256, 32, PipelineLatency(256, 32, 4, true)); }
}
