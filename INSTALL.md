# Установка

В релизе 7 файлов:

- `BLOODRITE-Mods-Part1.zip`
- `BLOODRITE-Mods-Part2.zip`
- `BLOODRITE-Mods-Part3.zip`
- `BLOODRITE-Mods-Part4.zip`
- `BLOODRITE-IGP_Resources.zip.001`
- `BLOODRITE-IGP_Resources.zip.002`
- `BLOODRITE-IGP_Resources.zip.003`

## Шаги
1. Скачай **все 7 файлов** в одну папку (например `Загрузки\BLOODRITE`).
2. Распакуй **Part1.zip, Part2.zip, Part3.zip, Part4.zip** (ПКМ → WinRAR/7-Zip → «Распаковать в текущую папку»).
3. `BLOODRITE-IGP_Resources.zip.001` — это один архив, разрезанный на 3 тома (IGP_Resources весит ~5 ГБ). Положи все три `IGP_Resources.zip.001/.002/.003` рядом и распакуй **.001** — тома склеятся сами, получится папка `IGP_Resources`.
4. У тебя получится **93 папки модов**. Скопируй их содержимое (все папки) в:
   - `...\Steam\steamapps\common\7 Days To Die\Mods`
   - согласись на замену.
5. **Отключи EAC:** в `launchersettings.json` → `"UseEAC": false`, или запуск `7DaysToDie.exe -noeac`.
6. Запусти игру. Первый запуск долгий.

Важно: не клади сами ZIP-файлы в папку Mods — игра читает только папки с `ModInfo.xml`.
