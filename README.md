# Math Utils

Лабораторная работа №4 «Системы сборки и тестирования».
Автор: Назаренко Данила

## Описание
Пакет math_utils вычисляет среднее арифметическое (mean)
и дисперсию (variance). Для пустого набора — ValueError.

## Установка (Windows CMD)
```cmd
python -m venv .venv
.venv\Scripts\activate.bat
python -m pip install -r requirements.txt
python -m pip install -e .
```

## Тестирование
```cmd
python -m pytest -v
```
6 модульных и 1 интеграционный тест. Дополнительно
проверяются среднее генератора 1–5 и дисперсия чисел 1–100.

## Покрытие
```cmd
python -m coverage run -m pytest
python -m coverage report -m
python -m coverage html
```
HTML-отчёт: htmlcov/index.html.
## Сборка
```cmd
python -m build
```
Артефакты sdist и wheel находятся в dist/.
## Зависимости и Make
requirements.in — прямые зависимости; requirements.txt —
результат pip-compile. Автоматизация: make test, make build.
Для Makefile требуется GNU Make на Windows.