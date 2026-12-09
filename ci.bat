@echo off
setlocal

set "CMAKE_SYSTEM_VERSION="

if exist "D:\VisualStudioBuildTools\VC\Auxiliary\Build\vcvars64.bat" (
    call "D:\VisualStudioBuildTools\VC\Auxiliary\Build\vcvars64.bat"
    if exist "C:\Program Files (x86)\Windows Kits\10\Lib\10.0.20348.0\ucrt\x64\ucrt.lib" (
        set "WindowsSdkDir=C:\Program Files (x86)\Windows Kits\10\"
        set "WindowsSDKVersion=10.0.20348.0\"
        set "UCRTVersion=10.0.20348.0"
        set "CMAKE_SYSTEM_VERSION=-DCMAKE_SYSTEM_VERSION=10.0.20348.0"
    )
)

cmake -S . -B build -G "Visual Studio 17 2022" -A x64 -DBUILD_TESTING=ON %CMAKE_SYSTEM_VERSION%
if errorlevel 1 exit /b 1

cmake --build build --config Release --parallel
if errorlevel 1 exit /b 1

ctest --test-dir build -C Release --output-on-failure
if errorlevel 1 exit /b 1

if exist build\Release\hello.exe (
    build\Release\hello.exe
) else (
    echo Не вдалося знайти виконуваний файл hello.exe
    exit /b 1
)
