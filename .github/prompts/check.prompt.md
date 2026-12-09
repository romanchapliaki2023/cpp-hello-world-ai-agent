# Команда check

## Передумови
- Команда не змінює проєкт.

## Дії
Перевірити agent manifest, skills, commands, структуру коду, CMake,
складання, CTest, YAML, `.gitignore` і стан Git.

## Перевірки
```sh
cmake -S . -B build -DBUILD_TESTING=ON
cmake --build build --config Release --parallel
ctest --test-dir build -C Release --output-on-failure
git check-ignore -v build/example.txt
git status --short
```

## Очікування
Усі перевірки завершуються успішно; у разі помилки повертається конкретний
невдалий пункт.
