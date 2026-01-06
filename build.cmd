@echo off
echo Updating source code...
git pull origin main

echo Creating build directory...
if not exist build mkdir build

cd build

echo Configuring with CMake (using Ninja)...
cmake .. -G "Ninja" -DCMAKE_BUILD_TYPE=Debug

if %errorlevel% neq 0 (
    echo CMake configuration failed.
    pause
    exit /b 1
)

echo Building project...
ninja

if %errorlevel% neq 0 (
    echo Build failed.
    pause
    exit /b 1
)

echo Copying executable to output/
if not exist ..\output mkdir ..\output
copy hello.exe ..\output\hello.exe >nul

echo Build complete! Run: output\hello.exe
pause