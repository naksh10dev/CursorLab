# 🖱️ CursorLab: Behavioral Mouse Tracking Pipeline

**CursorLab** is a containerized data acquisition framework designed to capture, log, and analyze high-frequency cursor movement data for behavioral research. Built on **PsiTurk** and **Singularity**, it provides a reproducible environment for deploying cognitive tasks and collecting sub-millisecond motor control metrics.

---

## 🚀 Key Capabilities

- **Containerized Deployment:** Uses **Singularity** (`.sif`) to ensure identical runtime environments across local machines and HPC clusters.
- **High-Frequency Logging:** Captures cursor x/y coordinates and timestamps at native browser refresh rates (approx. 60Hz).
- **Automated Pipeline:** Includes shell scripts for one-touch environment setup, server initialization, and data cleanup.

---

## 📂 Repository Structure

```text
├── analysis/          # Python scripts for trajectory analysis & visualization
├── psiturk/           # Core experiment code (custom templates & routes)
├── Singularity        # Definition file for building the container
├── setup.sh           # Script to install dependencies and build container
├── start_local.sh     # Launches the experiment server locally
└── clear_psiturk.sh   # Utility to reset the database and clear cache