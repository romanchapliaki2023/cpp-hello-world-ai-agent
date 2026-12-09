# Build and Test

## Призначення
Налаштовувати CMake, GoogleTest і CTest для проєкту C++.

## Вхід
- Вихідні каталоги `src/` і `tests/`.
- Підтримка локальної збірки на Windows і POSIX-системах.

## Дії
1. Створити `CMakeLists.txt`.
2. Зібрати бібліотеку й виконуваний файл `hello`.
3. Додати GoogleTest і CTest.
4. Створити `ci.bat` і `ci.sh`.
5. Додати тест `BasicAddition`.

## Очікуваний результат
- Конфігурація `BUILD_TESTING=ON`.
- Виконується збірка та команда `ctest --test-dir build -C Release`.
- Тест має назву `HelloWorldTest.BasicAddition`.

## Перевірки
```sh
cmake -S . -B build -DBUILD_TESTING=ON
cmake --build build --config Release --parallel
ctest --test-dir build -C Release --output-on-failure
```

## Типова помилка
Якщо CMake, компілятор або залежності недоступні, показати команду та
повідомлення помилки, не вважати збірку успішною.
