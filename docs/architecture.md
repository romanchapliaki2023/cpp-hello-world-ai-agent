# Архітектура AI-агента

## Призначення
Агент перетворює вимоги варіанта 1 на C++ проєкт CMake із GoogleTest/CTest,
локальною перевіркою і CI для трьох операційних систем.

## Agent manifest
[build-engineer.agent.md](../.github/agents/build-engineer.agent.md)
визначає роль, обмеження, allowed/forbidden actions і критерії завершення.

## Skills
- [project-scaffold](../.github/skills/project-scaffold/SKILL.md) — створює каркас.
- [build-and-test](../.github/skills/build-and-test/SKILL.md) — налаштовує збірку й тест.
- [github-actions](../.github/skills/github-actions/SKILL.md) — створює CI.

## Commands
- `git-init`, `create-project`, `create-build`, `create-actions`, `check`
задокументовані у `.github/prompts/`.
- `init` є оркестратором і послідовно викликає перші п’ять кроків.

## Передача даних
Каркас передає файли та структуру в крок збірки. Крок збірки передає перевірені
`ci.bat`/`ci.sh` у workflow. Оркестратор передає стан кожного кроку в наступний
через поточну файлову систему; фінальна перевірка не змінює файли.

## Обробка помилок
Будь-яка невдала перевірка зупиняє `init`, повідомляє назву невдалого кроку
і не запускає наступні операції. `check` лише перевіряє і не приховує помилки.
