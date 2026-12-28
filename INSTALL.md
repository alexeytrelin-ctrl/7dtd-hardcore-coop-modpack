# Установка (в один клик)

В релизе 7 обычных ZIP:

- `BLOODRITE-Mods-Part1.zip` … `Part4.zip` — папки модов (внутри Part1 также `INSTALL.bat`, `INSTALL.ps1`, `README-FIRST.txt`)
- `BLOODRITE-IGP_Resources-Part1.zip` … `Part3.zip` — мод IGP_Resources (5 ГБ), разбитый по файлам; при распаковке в одну папку сливается в `IGP_Resources`

## Шаги
1. Скачай все 7 ZIP в одну папку.
2. Распакуй все 7 архивов (WinRAR/7-Zip → «Извлечь в текущую папку»). Можно каждый в свою подпапку — не важно.
3. Запусти **`INSTALL.bat`** (лежит рядом с Part1). Скрипт:
   - найдёт установленную 7 Days To Die (Steam-библиотеки),
   - скопирует все 93 папки модов в `Mods` (и сольёт 3 части IGP_Resources в одну),
   - удалит лишние обёртки (`BLOODRITE-Mods-Part*`),
   - отключит EAC в `launchersettings.json`.
4. Запусти игру.

Вручную: скопировать все папки, внутри которых есть `ModInfo.xml`, в `SteamLibrary\steamapps\common\7 Days To Die\Mods`; EAC off (`"UseEAC": false` или запуск `7DaysToDie.exe -noeac`).

ZIP-файлы в папку Mods не класть.
