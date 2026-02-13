#!/bin/bash

# Environment setup script for tinynerf with CUDA support
# This script sets the necessary environment variables for CUDA compilation

# Set CUDA_HOME to the CUDA toolkit installation directory
# Common locations: /usr/local/cuda, /usr/lib/cuda, /usr/lib/nvidia-cuda-toolkit
export CUDA_HOME=/usr/lib/nvidia-cuda-toolkit

# Set TORCH_CUDA_ARCH_LIST to specify which GPU architectures to compile for
# This is required when no GPU is detected at compile time
# Architectures: 7.0 (V100), 7.5 (T4), 8.0 (A100), 8.6 (RTX 3090), 8.9 (RTX 4090), 9.0 (H100)
export TORCH_CUDA_ARCH_LIST="7.0;7.5;8.0;8.6;8.9;9.0"

# Set CXX to g++ to ensure proper C++ linking
export CXX=g++

echo "CUDA environment variables set:"
echo "  CUDA_HOME=$CUDA_HOME"
echo "  TORCH_CUDA_ARCH_LIST=$TORCH_CUDA_ARCH_LIST"
echo "  CXX=$CXX"
echo ""
echo "You can now run train.py. Example:"
echo "  python3 train.py --data data/lego --datatype synthetic --output output --method kplanes --batch_size 1024 --n_samples 1024 --scene_type aabb"
