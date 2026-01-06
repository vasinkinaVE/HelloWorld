#!/bin/bash
set -e  # Прерывать при ошибке

echo "Updating source code..."
git pull origin main

echo "Creating build directory..."
mkdir -p build

cd build

echo "Configuring with CMake (using Unix Makefiles)..."
cmake .. -G "Unix Makefiles" -DCMAKE_BUILD_TYPE=Debug

echo "Building project..."
make -j$(nproc)

echo "Copying executable to output/"
mkdir -p ../output
cp hello ../output/hello

echo "Build complete! Run: ./output/hello"