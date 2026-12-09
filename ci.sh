#!/usr/bin/env sh
set -eu

cmake -S . -B build -DBUILD_TESTING=ON
cmake --build build --config Release --parallel
ctest --test-dir build -C Release --output-on-failure

if [ -x build/hello ]; then
    build/hello
elif [ -x build/Release/hello ]; then
    build/Release/hello
else
    echo "Не вдалося знайти виконуваний файл hello" >&2
    exit 1
fi
