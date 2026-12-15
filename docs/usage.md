# Запуск агента і перевірка проєкту

## Запуск агента у VS Code Copilot

1. Відкрити репозиторій у VS Code.
2. Відкрити Copilot Chat у режимі агента.
3. Надати запит:

```text
Read .github/agents/build-engineer.agent.md and execute
.github/prompts/init.prompt.md. Do not make unsafe changes.
```

4. Переглянути запропоновані зміни перед прийняттям.
5. Повторно запустити той самий `init`; очікувано без руйнування або дублювання.

## Окремі команди

```text
/create-project
/create-build
/create-actions
/check
```

## Локальна перевірка

### Windows

```bat
ci.bat
```

Скрипт автоматично активує локальні Visual Studio Build Tools, якщо вони
встановлені в `D:\VisualStudioBuildTools`. При наявності повного SDK
`10.0.20348.0` скрипт вибирає сумісні бібліотеки UCRT для native MSVC-збірки.

### Linux/macOS

```sh
chmod +x ci.sh
./ci.sh
```

### Ручні CMake-команди

```sh
cmake -S . -B build -DBUILD_TESTING=ON
cmake --build build --config Release --parallel
ctest --test-dir build -C Release --output-on-failure
```

## Очікуваний результат

- Вивід програми: `Hello, World!`
- Тест `HelloWorldTest.BasicAddition`: пройдено
- Тест `HelloWorldTest.BasicMessage`: пройдено
- Каталог `build/` ігнорований Git
