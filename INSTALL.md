# Installation Guide

This guide explains how to set up the environment to run tinynerf with CUDA support.

## Prerequisites

- Ubuntu/Debian-based Linux system
- Python 3.8 or higher
- NVIDIA GPU (recommended for training, but code can be compiled without one)

## System Dependencies

Install the required system packages:

```bash
# Update package lists
sudo apt update

# Install CUDA toolkit
sudo apt install -y nvidia-cuda-toolkit

# Install build tools
sudo apt install -y build-essential ninja-build

# Install Python development headers
sudo apt install -y python3-dev
```

## Python Dependencies

Install Python packages using pip:

```bash
# For CUDA 12.1 (recommended)
pip3 install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu121

# Install other dependencies
pip3 install -r requirements.txt
```

Alternatively, for different CUDA versions, visit: https://pytorch.org/get-started/locally/

## Environment Variables

The CUDA compilation requires specific environment variables to be set. You have two options:

### Option 1: Use the setup script (Recommended)

Source the setup script before running train.py:

```bash
source setup_env.sh
python3 train.py --help
```

### Option 2: Set variables manually

Set the environment variables in your shell:

```bash
export CUDA_HOME=/usr/lib/nvidia-cuda-toolkit
export TORCH_CUDA_ARCH_LIST="7.0;7.5;8.0;8.6;8.9;9.0"
export CXX=g++
```

To make these permanent, add them to your `~/.bashrc` or `~/.profile`:

```bash
echo 'export CUDA_HOME=/usr/lib/nvidia-cuda-toolkit' >> ~/.bashrc
echo 'export TORCH_CUDA_ARCH_LIST="7.0;7.5;8.0;8.6;8.9;9.0"' >> ~/.bashrc
echo 'export CXX=g++' >> ~/.bashrc
source ~/.bashrc
```

## Troubleshooting

### CUDA_HOME not set error

**Error:** `RuntimeError: CUDA_HOME environment variable is not set`

**Solution:** Ensure CUDA_HOME points to your CUDA installation directory. Find your CUDA installation:

```bash
which nvcc
# If it returns /usr/bin/nvcc, then:
export CUDA_HOME=/usr/lib/nvidia-cuda-toolkit
```

### Architecture list error

**Error:** `IndexError: list index out of range` during CUDA compilation

**Solution:** Set TORCH_CUDA_ARCH_LIST to specify GPU architectures:

```bash
export TORCH_CUDA_ARCH_LIST="7.0;7.5;8.0;8.6;8.9;9.0"
```

### Ninja not found error

**Error:** `RuntimeError: Ninja is required to load C++ extensions`

**Solution:** Install ninja build system:

```bash
sudo apt install -y ninja-build
pip3 install ninja
```

### Python.h not found error

**Error:** `fatal error: Python.h: No such file or directory`

**Solution:** Install Python development headers:

```bash
sudo apt install -y python3-dev
```

### Cannot find -lstdc++ error

**Error:** `/usr/bin/ld: cannot find -lstdc++`

**Solution:** Install build-essential and set CXX:

```bash
sudo apt install -y build-essential
export CXX=g++
```

## Verification

To verify your installation is working:

```bash
source setup_env.sh
python3 -c "from src.core import _cuda; print('CUDA module compiled successfully!')"
python3 train.py --help
```

If both commands execute without errors, your installation is complete!

## Running Training

Example command to train a model (requires dataset):

```bash
source setup_env.sh
python3 train.py --data data/lego --datatype synthetic --output data/output --method kplanes --batch_size 1024 --n_samples 1024 --scene_type aabb
```

## Notes

- The first time you run the code, PyTorch will compile the CUDA kernels. This may take a few minutes.
- Compiled kernels are cached in `~/.cache/torch_extensions/`, so subsequent runs will be faster.
- If you modify the CUDA code, delete the cache directory to force recompilation.
