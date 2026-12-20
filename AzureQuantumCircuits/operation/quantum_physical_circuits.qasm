OPENQASM 3.0;
 
include "stdgates.inc";
 
qubit[5] q;
bit[5] results;
 
reset q;
 
h q[0];
 
cx q[0], q[1];
 
cx q[1], q[2];
 
rz(pi/4) q[0];
 
rx(pi/2) q[1];
 
ry(pi/3) q[2];
 
h q[3];
 
cx q[3], q[4];
 
z q[4];
 
s q[3];
 
t q[4];
 
barrier q;
 
results[0] = measure q[0];
 
results[1] = measure q[1];
 
results[2] = measure q[2];
 
results[3] = measure q[3];
 
results[4] = measure q[4];
Importante: OpenQASM descreve operações de circuitos. A correspondência com pulsos, portas nativas e qubits físicos depende do backend.
O Microsoft Quantum Development Kit oferece integração com OpenQASM e ferramentas de simulação e desenvolvimento. 4
3. photonic_quantum_simulator.py
Language: Python 3 / NumPy
Este código representa um interferômetro fotônico ideal de dois modos, com um único fóton.
O modelo utiliza amplitudes complexas e matrizes unitárias. Não representa um controlador físico de hardware fotônico da Microsoft.
import numpy as np
 
 
class PhotonicQuantumCircuit:
 
    def __init__(self):
 
        self.state = np.array(
            [1 + 0j, 0 + 0j],
            dtype=complex
        )
 
    def beam_splitter(self):
 
        matrix = (
            1 / np.sqrt(2)
        ) * np.array([
            [1, 1],
            [1, -1]
        ])
 
        self.state = matrix @ self.state
 
    def phase_shifter(self, phase):
 
        matrix = np.array([
            [1, 0],
            [0, np.exp(1j * phase)]
        ])
 
        self.state = matrix @ self.state
 
    def probabilities(self):
 
        return np.abs(self.state) ** 2
 
    def normalize(self):
 
        norm = np.linalg.norm(self.state)
 
        if norm == 0:
            raise ValueError("Invalid quantum state")
 
        self.state /= norm
 
    def simulate(self, phase):
 
        self.beam_splitter()
 
        self.phase_shifter(phase)
 
        self.beam_splitter()
 
        self.normalize()
 
        return self.probabilities()
 
 
def photon_energy(wavelength_nm):
 
    planck = 6.62607015e-34
 
    light_speed = 299792458
 
    wavelength_m = wavelength_nm * 1e-9
 
    return (
        planck * light_speed / wavelength_m
    )
 
 
def main():
 
    circuit = PhotonicQuantumCircuit()
 
    probabilities = circuit.simulate(
        np.pi / 2
    )
 
    print("Mode probabilities:", probabilities)
 
    energy = photon_energy(1550)
 
    print("Photon energy (J):", energy)
 
 
if __name__ == "__main__":
    main()
Física fotônica
A energia de um fóton é:
[ E=\frac{hc}{\lambda} ]
Para um comprimento de onda de 1550 nm:
[ E\approx1,28\times10^{-19}\ J ]
Esse valor representa a energia de um fóton, não a energia necessária para operar um processador fotônico completo.
4. azure_quantum_workload.py
Language: Python 3
Agora conectamos conceitualmente a carga computacional clássica ao orçamento de execução de circuitos quânticos.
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
