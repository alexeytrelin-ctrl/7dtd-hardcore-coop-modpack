# Changelog

## v1.3b — 2026-12-28 — установка в один клик
- IGP_Resources переупакован из томов .001-003 в 3 обычных ZIP (BLOODRITE-IGP_Resources-Part1..3.zip), которые сливаются в одну папку при распаковке.
- В BLOODRITE-Mods-Part1.zip добавлены INSTALL.bat / INSTALL.ps1 / README-FIRST.txt — автоустановщик: находит игру, копирует 93 мода в Mods, чистит обёртки, отключает EAC.

## v1.3 — 2026-12-28 — исправлена упаковка
- Вместо разрезанного `7DTD-Mods-v1.2.zip.001…007` — 4 независимых ZIP-архива (`BLOODRITE-Mods-Part1…4.zip`) + 3 тома только для тяжёлого `IGP_Resources` (5 ГБ): `BLOODRITE-IGP_Resources.zip.001…003`.
- Состав модов тот же: 93 мода, V3.5.0 (b16).

## v1.2 — 2026-12-27 — для V3.5.0 (b16), 93 мода
- LunarEvents 0.4.0 — пересобран из исходников под API 3.5 (AddBuff 3 аргумента), работает.
- HS_* (9 модов: Lift, SideLift, Doors, Portal, Unlock, WorkingStuff, TraderProtection, VehicleAsDecoration, BetterEars) — исходники с GitHub Crumb3D пропатчены на поддержку 3.5 и пересобраны:
  - HSGameVersion.cs: Supported += "3.5", Is33 включает 3.5;
  - HS_TraderProtection / HS_WorkingStuff: убран override NetPackage.GetLength() (удалён в 3.5, используется emitted net package);
  - HS_WorkingStuff: удалён HSPatchGodBuff (AddBuff c Vector3i удалён в 3.5).
  - Проверено по логу: 9/9 «on supported list», 0 Harmony-ошибок.
- VagrantStorms 1.2.0 — остаётся отключён (нет исходников; старый AddBuff).

## v1.1 — 2026-12-27 — для V3.5.0 (b16)
- Обновлены под 3.5: `zzzCombatSandboxFLTR` 3.5.0.310, `KitsuneShugyo` 1.5.1, `KitsuneFuelSaver` 1.2.0, `KitsuneTerrainFit` 0.1.10.
- Исключены: 9× HS_*, LunarEvents, VagrantStorms.
- `BOOMHEADSHOT`: Switch получил `type="bool"`.
- Итого: 83 мода.

## v1.0 — 2026-11-29 — для V3.4.0 (b10)
- Сборка на V3.4.0 (b10), 94 мода.
- Отключено/исключено: DotCrosshair, AtmosphericWeather, HorizonFX, SilentFog Client/Server, KitsuneFlora, Ramos_MenuMusic, Khaines Reach, Echo Adaptive Backpack, PGz XL Backpack, KitsuneTrapXP.
- Фиксы: IZY WeaponPack (битые Upgrade Kit), zzz_HardcoreZombies (xpath + убран конфликт урона с PZ), ModInfo версии, Quartz для Gears, GearsAPI 3.0.0.0.
- Графика: туман выключен (`zzz_NoFogDay`); Bloom/SunShafts/SSAO off; FSR off.
- Музыка: 20 public-domain/CC треков в Kitsune Blood Moon Music.
