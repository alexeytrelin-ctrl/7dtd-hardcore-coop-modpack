$ErrorActionPreference = 'SilentlyContinue'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path

$modDirs = New-Object System.Collections.Generic.List[string]
function Scan-Mods([string]$dir, [int]$depth) {
    if ($depth -gt 5) { return }
    $children = Get-ChildItem -LiteralPath $dir -Directory -ErrorAction SilentlyContinue
    foreach ($d in $children) {
        if (Test-Path -LiteralPath (Join-Path $d.FullName 'ModInfo.xml')) {
            $script:modDirs.Add($d.FullName)
        } else {
            Scan-Mods $d.FullName ($depth + 1)
        }
    }
}

# ищем моды рядом со скриптом и на уровень выше (если зипы распакованы в отдельные папки рядом)
Scan-Mods $here 0
$parent = Split-Path -Parent $here
if ($parent -and (Test-Path -LiteralPath $parent)) { Scan-Mods $parent 0 }
$modDirs = $modDirs | Sort-Object -Unique
Write-Host ("Найдено папок-модов: " + $modDirs.Count)
if ($modDirs.Count -eq 0) { Write-Host 'Моды не найдены рядом с этим файлом. Распакуй все ZIP в одну папку и запусти INSTALL.bat снова.'; Read-Host 'Enter'; exit }

function Find-GameMods {
    $cands = @()
    $steam = $null
    try { $steam = (Get-ItemProperty 'HKCU:\Software\Valve\Steam' -Name SteamPath).SteamPath } catch {}
    if (-not $steam) { try { $steam = (Get-ItemProperty 'HKLM:\SOFTWARE\WOW6432Node\Valve\Steam' -Name InstallPath).InstallPath } catch {} }
    if ($steam) {
        $steam = $steam -replace '/', '\'
        $libs = @($steam)
        $lf = Join-Path $steam 'steamapps\libraryfolders.vdf'
        if (Test-Path -LiteralPath $lf) {
            $raw = Get-Content -LiteralPath $lf -Raw
            foreach ($m in [regex]::Matches($raw, '"path"\s+"([^"]+)"')) {
                $libs += ($m.Groups[1].Value -replace '\\\\', '\')
            }
        }
        foreach ($l in $libs) {
            $p = Join-Path $l 'steamapps\common\7 Days To Die\Mods'
            if (Test-Path -LiteralPath $p) { $cands += $p }
        }
    }
    foreach ($drv in (Get-PSDrive -PSProvider FileSystem).Root) {
        foreach ($sub in @('SteamLibrary', 'Steam', 'Games', 'SteamLibrary2')) {
            $p = Join-Path $drv ($sub + '\steamapps\common\7 Days To Die\Mods')
            if (Test-Path -LiteralPath $p) { $cands += $p }
        }
    }
    $cands | Select-Object -Unique
}

$mods = Find-GameMods | Select-Object -First 1
if (-not $mods) {
    Write-Host 'НЕ НАШЁЛ папку Mods игры (7 Days To Die). Скопируй папки модов вручную в SteamLibrary\steamapps\common\7 Days To Die\Mods.'
    Read-Host 'Enter'
    exit
}
Write-Host ("Папка игры: " + $mods)

# чистим обёртки от прошлых неудачных распаковок внутри Mods
foreach ($w in Get-ChildItem -LiteralPath $mods -Directory) {
    if ($w.Name -like 'BLOODRITE-Mods-Part*' -or $w.Name -like '7dtd-hardcore-coop-modpack*' -or $w.Name -like 'BLOODRITE-IGP*') {
        foreach ($sub in (Get-ChildItem -LiteralPath $w.FullName -Directory)) {
            if (Test-Path -LiteralPath (Join-Path $sub.FullName 'ModInfo.xml')) {
                Copy-Item -LiteralPath $sub.FullName -Destination (Join-Path $mods $sub.Name) -Recurse -Force
            }
        }
        Remove-Item -LiteralPath $w.FullName -Recurse -Force
        Write-Host ("Удалена лишняя обёртка: " + $w.Name)
    }
}

$done = 0
foreach ($md in $modDirs) {
    $name = Split-Path $md -Leaf
    $dst = Join-Path $mods $name
    if ($name -eq '0_TFP_Harmony') { continue }
    Copy-Item -LiteralPath $md -Destination $dst -Recurse -Force
    $done++
}
Write-Host ("Установлено/обновлено папок модов: " + $done)
Write-Host ("Всего папок в Mods сейчас: " + (Get-ChildItem -LiteralPath $mods -Directory).Count)

# EAC off
foreach ($u in @("$env:APPDATA\7DaysToDie", "$env:LOCALAPPDATA\7DaysToDie")) {
    $f = Join-Path $u 'launchersettings.json'
    if (Test-Path -LiteralPath $f) {
        $t = Get-Content -LiteralPath $f -Raw -Encoding UTF8
        if ($t -match '"UseEAC"\s*:\s*true') {
            $t = $t -replace '"UseEAC"\s*:\s*true', '"UseEAC": false'
            Set-Content -LiteralPath $f -Value $t -Encoding UTF8
            Write-Host ('EAC отключён: ' + $f)
        }
    }
}
Write-Host 'ГОТОВО. Запускай игру (лучше через ярлык из игры).'
Read-Host 'Enter'
