@echo off
setlocal

cmake -S . -B build -DBUILD_TESTING=ON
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
