# Builds the TigrSharp faces, one file per physical pixel size, into two ZIPs:
#   work/sharp-package/TigrSharp-fonts.zip  interface Regular, Thai and the other scripts
#   work/sharp-package/TigrSharp-CJK.zip    Han (SC, JP)
# -AppArchive reuses a ZIP made by build-app-package.ps1 instead of building one.
param(
    [string]$AppArchive,
    [string]$OutDir
)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem
if ($AppArchive) { $AppArchive = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($AppArchive) }
if ($OutDir) { $OutDir = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutDir) }
$root = Split-Path $PSScriptRoot
Set-Location $root
if (-not $OutDir) { $OutDir = Join-Path $root 'work\sharp-package' }

$sizes = 9..20
$heavySizes = 12, 13, 14, 16, 18, 20      # Han weighs megabytes per size
$utf8 = [Text.UTF8Encoding]::new($false)

function Get-Pinned([string]$Path, [string]$Uri, [string]$Sha256) {
    if ((Test-Path -LiteralPath $Path -PathType Leaf) -and (Get-FileHash -LiteralPath $Path).Hash -eq $Sha256) { return }
    $temporary = "$Path.$([Guid]::NewGuid().ToString('N')).download"
    try {
        for ($attempt = 1; $attempt -le 3; $attempt++) {
            try { Invoke-WebRequest -UseBasicParsing -Uri $Uri -OutFile $temporary -TimeoutSec 120; break }
            catch { if ($attempt -eq 3) { throw }; Start-Sleep -Seconds $attempt }
        }
        if ((Get-FileHash -LiteralPath $temporary).Hash -ne $Sha256) { throw "SHA-256 mismatch for $Uri" }
        Move-Item -LiteralPath $temporary -Destination $Path -Force
    } finally {
        if (Test-Path -LiteralPath $temporary) { Remove-Item -LiteralPath $temporary }
    }
}

function Invoke-Tool([string]$Exe, [string[]]$Arguments) {
    & $Exe @Arguments | Out-Host
    if ($LASTEXITCODE -ne 0) { throw "$(Split-Path -Leaf $Exe) failed with $LASTEXITCODE" }
}

# A ZIP with ordinal entry order and fixed times, listing its own hashes.
function New-Package([string]$Folder, [string]$SumsName, [string]$Archive) {
    [string[]]$names = foreach ($file in Get-ChildItem -LiteralPath $Folder -File -Recurse) {
        $file.FullName.Substring($Folder.Length + 1).Replace('\', '/')
    }
    [Array]::Sort($names, [StringComparer]::Ordinal)
    $lines = foreach ($name in $names) {
        "$((Get-FileHash -LiteralPath (Join-Path $Folder $name)).Hash.ToLowerInvariant())  $name"
    }
    [IO.File]::WriteAllText((Join-Path $Folder $SumsName), ($lines -join [char]10) + [char]10, $utf8)
    $names += $SumsName
    [Array]::Sort($names, [StringComparer]::Ordinal)
    if (Test-Path -LiteralPath $Archive) { Remove-Item -LiteralPath $Archive }
    $zip = [IO.Compression.ZipFile]::Open($Archive, [IO.Compression.ZipArchiveMode]::Create, $utf8)
    try {
        $time = [DateTimeOffset]::new(1980, 1, 1, 0, 0, 0, [TimeSpan]::Zero)
        foreach ($name in $names) {
            $entry = $zip.CreateEntry($name, [IO.Compression.CompressionLevel]::Optimal)
            $entry.LastWriteTime = $time
            $entry.ExternalAttributes = 0
            $source = [IO.File]::OpenRead((Join-Path $Folder $name))
            try {
                $destination = $entry.Open()
                try { $source.CopyTo($destination) } finally { $destination.Dispose() }
            } finally { $source.Dispose() }
        }
    } finally { $zip.Dispose() }
}

function Copy-Text([string]$Source, [string]$Destination) {
    # .NET resolves relative paths against the process folder, not this location.
    $text = [IO.File]::ReadAllText((Resolve-Path -LiteralPath $Source).ProviderPath).Replace("`r`n", "`n").Replace("`r", "`n")
    [IO.File]::WriteAllText($Destination, $text, $utf8)
}

New-Item -ItemType Directory -Force work, $OutDir | Out-Null
$stage = (New-Item -ItemType Directory (Join-Path $root ("work\sharp-build-" + [Guid]::NewGuid().ToString('N')))).FullName
try {
    # ---- sources -------------------------------------------------------------
    if (-not $AppArchive) {
        # build-app-package.ps1 takes what it finds here, so pin it first.
        $inputs = (New-Item -ItemType Directory -Force 'work\app-package-inputs').FullName
        foreach ($zipInput in @(
                @('selawik', 'Selawik_Release.zip', 'https://github.com/microsoft/Selawik/releases/download/1.01/Selawik_Release.zip', '3F62C51E05E3B5A1E6241CF92A371F0BE2EA1183AA87B30718BBD40832A8D423'),
                @('dinish', 'dinish-ttf.zip', 'https://github.com/playbeing/dinish/releases/download/v4.007/dinish-ttf.zip', 'A75D47E600AA9E522DA59F760C269AAD617B097F9EB11C9BE41C1B357F9D2B3D'))) {
            $file = Join-Path $inputs $zipInput[1]
            $folder = Join-Path $inputs $zipInput[0]
            Get-Pinned $file $zipInput[2] $zipInput[3]
            if (Test-Path -LiteralPath $folder) { Remove-Item -LiteralPath $folder -Recurse }
            Expand-Archive -LiteralPath $file -DestinationPath $folder
        }
        Get-Pinned (Join-Path $inputs 'Cousine-Regular.ttf') 'https://raw.githubusercontent.com/google/fonts/e7c22d9f3e219cfd9a1a994a1ba672675034d5a4/ofl/cousine/Cousine-Regular.ttf' '1DA22250675FC4C42FCF3A9736C44BC0570516105331443B663FD5CFBD1412FE'
        $AppArchive = Join-Path $stage 'app.zip'
        # Windows PowerShell 5.1 does not load the ZIP types that script uses.
        $command = "Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem; " +
            "& '$($root.Replace("'", "''"))\tools\build-app-package.ps1' -Archive '$($AppArchive.Replace("'", "''"))'"
        & powershell -NoProfile -ExecutionPolicy Bypass -Command $command | Out-Host
        if ($LASTEXITCODE -ne 0) { throw 'build-app-package.ps1 failed' }
        Set-Location $root
    }
    $app = Join-Path $stage 'app'
    Expand-Archive -LiteralPath $AppArchive -DestinationPath $app

    $revision = 'e0ddd89f2ace818daaa29029b6f19374b8ce4d77'
    # File suffix, Noto family, style, SHA-256.
    $noto = @(
        @('LGC', 'NotoSans', 'Regular', '478C558EA716033CD60C03438F628DFA75694DCF6B5F6D505A2F05FD2B4F3823'),
        @('Armenian', 'NotoSansArmenian', 'Regular', '720DF88C332417A235B4D6209D14EC2E2BF4BFE2A954B7453D869EA593BFCE1E'),
        @('Georgian', 'NotoSansGeorgian', 'Regular', 'D3E33254B09E7BB2C5CF0F17E554B80462056C5A107097F258D495168C3A9346'),
        @('Ethiopic', 'NotoSansEthiopic', 'Regular', 'F6F7FC379DB9438959A2B0527E7A2CF36EA9C84626D56EC444FFF37FC24C3C10'),
        @('Cherokee', 'NotoSansCherokee', 'Regular', 'C052352137AE8D283840A0E2991A675D47859D8FDBAE5726D373D4F0D97A8C87'),
        @('CanadianAboriginal', 'NotoSansCanadianAboriginal', 'Regular', '6F489BA696FAFF1D96F8ACE395C0D22FE3B82621F69BF50B337112FB47FF1F17'),
        @('OlChiki', 'NotoSansOlChiki', 'Regular', '4B1AD6EC4A30277C75FD66465B0B9AE489E19F8FDF44EF3179B6FDA7F5CEB32D'),
        @('Tifinagh', 'NotoSansTifinagh', 'Regular', '8058054786BC572007193988654D1DED342BC2538C2D91C50D1A7238EA1A99CC'),
        @('Vai', 'NotoSansVai', 'Regular', '3B454157B5FC64CC21FB9C76CC86390997B1540499906179A1D1375E59D1BF33'),
        @('Lisu', 'NotoSansLisu', 'Regular', 'F56F6BCA7618C5D95D9E2ADF45168844F161DEDD95ABEADBD58C1FBBA7BE750D'),
        @('Bamum', 'NotoSansBamum', 'Regular', '0282610E6923D06A4D120CFF3824E829B4535A8C4C57C07E11DBE73475541084'),
        @('Ogham', 'NotoSansOgham', 'Regular', '5B3705F2DBC34A493EAA968AF282456F319DD74CD230A61614D5B7F6BAA31121'),
        @('Runic', 'NotoSansRunic', 'Regular', 'C43F941EF6C8A4F8217E7FFB332FCE74F760140A7FD5919F86347E5E2A10B5C9'),
        @('NewTaiLue', 'NotoSansNewTaiLue', 'Regular', '35499F3B79C2A4683BA2784B0D4C652D58E2C28C48775B33C9E8E94F2DEE965A'),
        @('TaiLe', 'NotoSansTaiLe', 'Regular', '25D2EF9AA4438C7B651ADA7F32801E196B5A4A3CA8D6E41CF36E37ECB99AFF22'),
        @('Yi', 'NotoSansYi', 'Regular', '9D5D3F9912F14BEE3F32C9D8ADD8A5DD02910DCABC00E3702A2B9883556852C9'),
        @('Coptic', 'NotoSansCoptic', 'Regular', 'E70BD535D7E6CDF2346EAB36EA76441059B18EE14D3243E85240B5E65EB0AD45'),
        @('Glagolitic', 'NotoSansGlagolitic', 'Regular', 'BB00B6D9CACBAB378EF11B1F83250495CD7B6503D143C75D90B1EFAFA76C691E')
    )
    $downloads = (New-Item -ItemType Directory (Join-Path $stage 'noto')).FullName
    foreach ($entry in $noto) {
        $name = "$($entry[1])-$($entry[2]).ttf"
        Get-Pinned (Join-Path $downloads $name) "https://raw.githubusercontent.com/notofonts/notofonts.github.io/$revision/fonts/$($entry[1])/hinted/ttf/$name" $entry[3]
    }

    # ---- tools ---------------------------------------------------------------
    $daomai = (Get-Command daomai -ErrorAction SilentlyContinue).Source
    if (-not $daomai) { $daomai = "$env:LOCALAPPDATA\Programs\Tigr\SelfHost\daomai.exe" }
    $paths = @('--path', 'src', '--path', 'tools', '--path', 'modules')
    foreach ($d in Get-ChildItem modules -Directory) { $paths += @('--path', "modules\$($d.Name)") }
    $sharpen = Join-Path $stage 'sharpen.exe'
    $helper = Join-Path $stage 'sharp_scripts.exe'
    Invoke-Tool $daomai (@('build', 'tools\sharpen.tg') + $paths + @('--target=windows', '-o', $sharpen))
    Invoke-Tool $daomai (@('build', 'tools\sharp_scripts.tg') + $paths + @('--target=windows', '-o', $helper))

    # ---- faces ---------------------------------------------------------------
    $main = (New-Item -ItemType Directory (Join-Path $stage 'main')).FullName
    $cjk = (New-Item -ItemType Directory (Join-Path $stage 'cjk')).FullName
    $mainFonts = (New-Item -ItemType Directory (Join-Path $main 'fonts\sharp')).FullName
    $cjkFonts = (New-Item -ItemType Directory (Join-Path $cjk 'fonts\sharp')).FullName
    $parts = (New-Item -ItemType Directory (Join-Path $stage 'parts')).FullName

    function New-Faces($Source, $Folder, $Stem, $Family, $Weight, $Notice, $Licence, $Px) {
        Invoke-Tool $sharpen (@($Source, $Folder, $Stem, $Family, "$Weight", $Notice, $Licence) + @($Px | ForEach-Object { "$_" }))
    }

    $mit = 'MIT License. https://opensource.org/licenses/MIT'
    $tigr = 'Copyright (c) 2026 Tigr Fonts contributors. Grid-fitted by Tigr.'
    $ofl = 'This Font Software is licensed under the SIL Open Font License, Version 1.1. https://openfontlicense.org'
    $source = Join-Path $app 'fonts\app'
    # Only faces that came out clearer than the pixel-fitted ones ship. Grid-fitted
    # Semibold, Bold, Mono, Digits and Hangul were compared and dropped.
    $part = Join-Path $parts 'ui-Regular.ttf'
    Invoke-Tool $helper @('take', (Join-Path $app 'fonts\app\TigrUI-Regular.ttf'), $part, 'nohangul')
    New-Faces $part $mainFonts 'TigrSharp-Regular' 'Tigr Sharp Regular' 400 $tigr $mit $sizes

    function Get-Notice([string]$Slug) {
        $latin = 'https://github.com/notofonts/latin-greek-cyrillic'
        $from = if ($Slug -eq 'latin-greek-cyrillic') { $latin } else { "https://github.com/notofonts/$Slug, $latin" }
        "Copyright 2022 The Noto Project Authors ($from). Modified: grid-fitted and renamed by Tigr."
    }
    foreach ($face in @(, @('Regular', 400))) {
        $part = Join-Path $parts "thai-$($face[0]).ttf"
        Invoke-Tool $helper @('merge', (Join-Path $app "fonts\thai\TigrThai-$($face[0]).ttf"), (Join-Path $downloads "NotoSans-$($face[0]).ttf"), $part)
        New-Faces $part $mainFonts "TigrSharpThai-$($face[0])" "Tigr Sharp Thai $($face[0])" $face[1] (Get-Notice 'thai') $ofl $sizes
    }
    foreach ($entry in $noto) {
        if (-not $entry[0]) { continue }
        $key = $entry[0]
        $from = Join-Path $downloads "$($entry[1])-Regular.ttf"
        if ($key -eq 'LGC') {
            $slug = 'latin-greek-cyrillic'
        } else {
            $slug = ($key -creplace '(?<=[a-z])(?=[A-Z])', '-').ToLowerInvariant()
        }
        $part = Join-Path $parts "$key.ttf"
        Invoke-Tool $helper @('merge', $from, (Join-Path $downloads 'NotoSans-Regular.ttf'), $part)
        New-Faces $part $mainFonts "TigrSharp$key" "Tigr Sharp $key" 400 (Get-Notice $slug) $ofl $sizes
    }
    foreach ($locale in 'SC', 'JP') {
        $droid = if ($locale -eq 'SC') { 'Droid Sans Fallback' } else { 'Droid Sans Japanese' }
        New-Faces (Join-Path $app "fonts\cjk\TigrCJK-$locale.ttf") $cjkFonts "TigrSharpCJK-$locale" "Tigr Sharp CJK $locale" 400 "$droid, copyright Google Corporation and Ascender. Subset, grid-fitted and renamed by Tigr. AOSP revision dba35c09e3456af1a58a33e60ae04c32d106f6b3." 'Licensed under the Apache License, Version 2.0. http://www.apache.org/licenses/LICENSE-2.0' $heavySizes
    }

    # ---- packages ------------------------------------------------------------
    Copy-Text LICENSE (Join-Path $mainFonts 'LICENSE')
    Copy-Text data\OFL-NotoSharp.txt (Join-Path $mainFonts 'OFL-NotoSharp.txt')
    Copy-Text LICENSE (Join-Path $cjkFonts 'LICENSE')
    Copy-Text data\NOTICE-AOSP-fonts.txt (Join-Path $cjkFonts 'NOTICE-AOSP-fonts.txt')
    $packages = @(
        @($main, 'SHA256SUMS', 'TigrSharp-fonts.zip'),
        @($cjk, 'SHA256SUMS-CJK', 'TigrSharp-CJK.zip')
    )
    foreach ($package in $packages) {
        $archive = Join-Path $stage $package[2]
        New-Package $package[0] $package[1] $archive

        # What ships is checked: hashes, then every face through DaoMaiUI.
        $unpacked = Join-Path $stage ("check-" + $package[1])
        Expand-Archive -LiteralPath $archive -DestinationPath $unpacked
        foreach ($line in [IO.File]::ReadAllLines((Join-Path $unpacked $package[1]))) {
            $hash, $name = $line -split '  ', 2
            if ((Get-FileHash -LiteralPath (Join-Path $unpacked $name)).Hash -ne $hash) { throw "Checksum mismatch: $name" }
        }
        $faces = @(Get-ChildItem -LiteralPath (Join-Path $unpacked 'fonts\sharp') -Filter *.ttf | ForEach-Object FullName)
        for ($i = 0; $i -lt $faces.Count; $i += 40) {
            Invoke-Tool $helper (@('check') + $faces[$i..([Math]::Min($i + 39, $faces.Count - 1))])
        }
        Move-Item -LiteralPath $archive -Destination (Join-Path $OutDir $package[2]) -Force
    }
} finally {
    Set-Location $root
    if ((Split-Path $stage) -eq (Join-Path $root 'work') -and (Split-Path -Leaf $stage) -match '^sharp-build-[0-9a-f]{32}$') {
        Remove-Item -LiteralPath $stage -Recurse -Force
    }
}
Get-ChildItem -LiteralPath $OutDir -Filter TigrSharp-*.zip |
    ForEach-Object { "$($_.Name)  $($_.Length)  $((Get-FileHash -LiteralPath $_.FullName).Hash.ToLowerInvariant())" }
