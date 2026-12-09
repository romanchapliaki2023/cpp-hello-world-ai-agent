# GitHub Actions

## Призначення
Створювати CI workflow для Windows, Linux і macOS.

## Вхід
- `.github/workflows/ci.yml`
- Робочі локальні скрипти `ci.bat` і `ci.sh`

## Дії
1. Створити одну job з матрицею операційних систем.
2. Додати checkout репозиторію.
3. Викликати скрипт збірки для поточної ОС.
4. Не зберігати секрети у workflow.

## Очікуваний результат
Workflow запускається при push і pull_request до `develop` або `master` і
містить усі три runner.

## Перевірки
- Наявність checkout action.
- Наявність `ubuntu-latest`, `windows-latest`, `macos-latest`.
- Наявність виклику `ci.bat` або `ci.sh`.
- Відсутність токенів і секретів у тексті workflow.

## Типова помилка
Якщо workflow містить тільки один ОС або запускає CMake без тестів,
виправити skill/command і повторно перевірити файл.
