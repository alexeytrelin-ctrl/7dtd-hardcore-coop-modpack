# Changelog

## v1.1 — 2026-12-27 — для V3.5.0 (b16)
- Обновлены под 3.5: `zzzCombatSandboxFLTR` 3.5.0.310, `KitsuneShugyo` 1.5.1, `KitsuneFuelSaver` 1.2.0, `KitsuneTerrainFit` 0.1.10.
- Исключены (не работают на 3.5, ждут апдейта авторов): `HS_BetterEars`, `HS_Doors`, `HS_Lift`, `HS_Portal`, `HS_SideLift`, `HS_TraderProtection`, `HS_Unlock`, `HS_VehicleAsDecoration`, `HS_WorkingStuff` (refuse to load, поддерживают 3.0–3.4), `LunarEvents` и `VagrantStorms` (MissingMethodException: EntityBuffs.AddBuff).
- `BOOMHEADSHOT`: Switch получил `type="bool"` (ошибка Gears XmlSettingsParserV2).
- Итого активных модов: 83.

## v1.0 — 2026-11-29 — для V3.4.0 (b10)
- Сборка на V3.4.0 (b10), 94 мода.
- Отключено/исключено: DotCrosshair (V1-настройки несовместимы с Gears 8), AtmosphericWeather, HorizonFX, SilentFog Client/Server, KitsuneFlora (краш памяти), Ramos_MenuMusic, Khaines Reach, Echo Adaptive Backpack, PGz XL Backpack, LootableZombieCorpse dup, KitsuneTrapXP (AddLevelExp API).
- Фиксы: IZY WeaponPack — убраны ссылки на несуществующие Upgrade Kit; zzz_HardcoreZombies — правильный xpath (`replace_passive_effect`), убран конфликт урона с Project Z; ModInfo версии; Quartz установлен (Gears UI); GearsAPI 3.0.0.0.
- Графика: туман выключен (`zzz_NoFogDay`); Bloom/SunShafts/SSAO off; FSR off.
- Музыка: 20 public-domain/CC треков добавлены в Kitsune Blood Moon Music.
