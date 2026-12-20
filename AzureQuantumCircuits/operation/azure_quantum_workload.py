from dataclasses import dataclass
 
 
@dataclass
class QuantumWorkload:
 
    logical_qubits: int
 
    physical_qubits_per_logical: int
 
    circuit_depth: int
 
    execution_shots: int
 
    gate_time_seconds: float
 
    classical_power_watts: float
 
 
def physical_qubit_estimate(workload):
 
    return (
        workload.logical_qubits
        * workload.physical_qubits_per_logical
    )
 
 
def execution_time_estimate(workload):
 
    return (
        workload.circuit_depth
        * workload.gate_time_seconds
        * workload.execution_shots
    )
 
 
def classical_energy_estimate(workload):
 
    runtime = execution_time_estimate(
        workload
    )
 
    return (
        runtime
        * workload.classical_power_watts
    )
 
 
def estimate_resources(workload):
 
    physical = physical_qubit_estimate(
        workload
    )
 
    runtime = execution_time_estimate(
        workload
    )
 
    energy = classical_energy_estimate(
        workload
    )
 
    return {
        "physical_qubits": physical,
        "runtime_seconds": runtime,
        "classical_energy_joules": energy
    }
 
 
def main():
 
    workload = QuantumWorkload(
        logical_qubits=10,
        physical_qubits_per_logical=100,
        circuit_depth=1000,
        execution_shots=1000,
        gate_time_seconds=1e-6,
        classical_power_watts=150
    )
 
    results = estimate_resources(
        workload
    )
 
    for key, value in results.items():
        print(key, value)
 
 
if __name__ == "__main__":
    main()
