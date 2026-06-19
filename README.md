# Process-to-Property Bridge for WAAM

A small computational project exploring the connection between WAAM process parameters and material properties.

---

## What This Project Does

**1. MATLAB: Process → Cooling Rate**
- Predicts cooling rate from wire feed and torch speed
- Uses regression equations (R² = 0.95 for height, 0.96 for width)

**2. Python: Cooling Rate → Hardness**
- Maps cooling rate to hardness via Hall-Petch relationship
- Higher cooling rate → smaller grains → higher hardness

**3. Python: Small PINN**
- Solves 1D steady-state heat conduction: `d²T/dx² = 0`
- Boundaries: `T(0)=100°C`, `T(1)=20°C`
- Matches analytical solution
<img width="1407" height="1094" alt="thermal_history_analysis" src="https://github.com/user-attachments/assets/b4c01c1c-993b-4b88-ab71-3e56f5bdc709" />
<img width="1800" height="600" alt="pinn_heat_1d" src="https://github.com/user-attachments/assets/79552eb3-08cc-4f5d-ac27-caa45193a77f" />
<img width="1800" height="750" alt="hardness_prediction" src="https://github.com/user-attachments/assets/242572a9-acd0-45e4-bdf9-e51437fb6bce" />


## Results

### MATLAB - Cooling Rate from Deposition Parameters
### Python - Hardness from Cooling Rate
### PINN - 1D Heat Conduction
