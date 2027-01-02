param(
    [Parameter(Mandatory)]
    [string]$Archive,
    [string]$CalibrationOut
)

$ErrorActionPreference = 'Stop'
# Windows PowerShell 5.1 does not load the ZIP types by itself.
Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem
$Archive = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Archive)
if ($CalibrationOut) {
    $CalibrationOut = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($CalibrationOut)
    if (Test-Path -LiteralPath $CalibrationOut) { throw "Calibration output already exists: $CalibrationOut" }
}
Set-Location (Split-Path $PSScriptRoot)
if (Test-Path -LiteralPath $Archive) { throw "Output archive already exists: $Archive" }

$inputs = (New-Item -ItemType Directory -Force 'work/app-package-inputs').FullName
$selawik = Join-Path $inputs 'selawik'
$dinish = Join-Path $inputs 'dinish'
if (-not (Test-Path -LiteralPath $selawik)) {
    $zip = Join-Path $inputs 'Selawik_Release.zip'
    Invoke-WebRequest 'https://github.com/microsoft/Selawik/releases/download/1.01/Selawik_Release.zip' -OutFile $zip
    Expand-Archive -LiteralPath $zip -DestinationPath $selawik
}
if (-not (Test-Path -LiteralPath $dinish)) {
    $zip = Join-Path $inputs 'dinish-ttf.zip'
    Invoke-WebRequest 'https://github.com/playbeing/dinish/releases/download/v4.007/dinish-ttf.zip' -OutFile $zip
    Expand-Archive -LiteralPath $zip -DestinationPath $dinish
}
$cousine = Join-Path $inputs 'Cousine-Regular.ttf'
if (-not (Test-Path -LiteralPath $cousine)) {
    Invoke-WebRequest 'https://raw.githubusercontent.com/google/fonts/e7c22d9f3e219cfd9a1a994a1ba672675034d5a4/ofl/cousine/Cousine-Regular.ttf' -OutFile $cousine
}
$lato = Join-Path $inputs 'Lato-Regular.ttf'
$latoHash = 'D636E4683231F931EDA222D588E944D082BFD3BDBA02F928BEE461C0F185B251'
if (-not (Test-Path -LiteralPath $lato) -or (Get-FileHash -Algorithm SHA256 -LiteralPath $lato).Hash -ne $latoHash) {
    $temporaryLato = "$lato.$([Guid]::NewGuid().ToString('N')).download"
    try {
        Invoke-WebRequest 'https://raw.githubusercontent.com/google/fonts/d50d12f162efc7bde4ce60f64b03949c56c9f317/ofl/lato/Lato-Regular.ttf' -OutFile $temporaryLato
        if ((Get-FileHash -Algorithm SHA256 -LiteralPath $temporaryLato).Hash -ne $latoHash) { throw 'Pinned Lato source checksum mismatch' }
        Copy-Item -LiteralPath $temporaryLato -Destination $lato -Force
    } finally {
        if (Test-Path -LiteralPath $temporaryLato) { Remove-Item -LiteralPath $temporaryLato }
    }
}

function Find-Font($Root, $Name) {
    $files = @(Get-ChildItem -LiteralPath $Root -Recurse -File -Filter $Name)
    if ($files.Count -ne 1) { throw "Expected exactly one $Name in $Root" }
    return $files[0].FullName
}

$argsApp = @{
    AppOnly = $true
    CompatibleIcons = $true
    SelawikRegular = Find-Font $selawik 'selawk.ttf'
    SelawikSemibold = Find-Font $selawik 'selawksb.ttf'
    SelawikBold = Find-Font $selawik 'selawkb.ttf'
    LatoRegular = $lato
    DINishMedium = Find-Font $dinish 'DINish-Medium.ttf'
    CousineRegular = $cousine
    NotoCache = Join-Path (Get-Location).Path 'work/noto'
}
$staging = (New-Item -ItemType Directory ("work/package-" + [Guid]::NewGuid())).FullName
$temporaryArchive = "$Archive.$([Guid]::NewGuid().ToString('N')).tmp"
try {
    $source = (New-Item -ItemType Directory (Join-Path $staging 'source')).FullName
    $package = (New-Item -ItemType Directory (Join-Path $staging 'package')).FullName
    foreach ($item in @('build.ps1','src','tools','data','modules')) {
        Copy-Item -LiteralPath $item -Destination $source -Recurse
    }
    & "$source/build.ps1" @argsApp
    if ($LASTEXITCODE -ne 0) { throw 'App font build failed' }
    # Tigr Sans takes its advances and undrawn characters from the faces just built.
    & "$source/tools/build-sans.ps1"
    if ($CalibrationOut) {
        Copy-Item -LiteralPath (Join-Path $source 'work/vi-compatible-calibration') -Destination $CalibrationOut -Recurse
    }
    Set-Location (Split-Path $PSScriptRoot)
    $packFonts = (New-Item -ItemType Directory (Join-Path $package 'fonts')).FullName
    foreach ($family in @('app','sans','thai','cjk')) {
        Copy-Item -LiteralPath "$source/fonts/$family" -Destination $packFonts -Recurse
    }
    Copy-Item -LiteralPath LICENSE -Destination $package
    Copy-Item -LiteralPath data/NOTICE-package.txt -Destination $package
    Copy-Item -LiteralPath data/OFL-NotoSansThai.txt -Destination (Join-Path $packFonts 'thai')
    Copy-Item -LiteralPath data/NOTICE-AOSP-fonts.txt -Destination (Join-Path $packFonts 'cjk')
    # Checkout newline settings must not affect notices or package hashes.
    $utf8 = [Text.UTF8Encoding]::new($false)
    [string[]]$names = foreach ($file in (Get-ChildItem -LiteralPath $package -File -Recurse)) {
        if ($file.Name -eq 'LICENSE' -or $file.Name -match '^(LICENSE|OFL|NOTICE)-.+\.txt$') {
            $notice = [IO.File]::ReadAllText($file.FullName).Replace("`r`n", "`n").Replace("`r", "`n")
            [IO.File]::WriteAllText($file.FullName, $notice, $utf8)
        }
        $file.FullName.Substring($package.Length + 1).Replace('\','/')
    }
    [Array]::Sort($names, [StringComparer]::Ordinal)
    $lines = foreach ($name in $names) {
        "$((Get-FileHash -LiteralPath (Join-Path $package $name)).Hash.ToLowerInvariant())  $name"
    }
    [IO.File]::WriteAllText((Join-Path $package 'SHA256SUMS'), ($lines -join [char]10) + [char]10, $utf8)

    $names += 'SHA256SUMS'
    [Array]::Sort($names, [StringComparer]::Ordinal)
    $zip = [IO.Compression.ZipFile]::Open($temporaryArchive, [IO.Compression.ZipArchiveMode]::Create, $utf8)
    try {
        $zipTime = [DateTimeOffset]::new(1980, 1, 1, 0, 0, 0, [TimeSpan]::Zero)
        foreach ($name in $names) {
            $entry = $zip.CreateEntry($name, [IO.Compression.CompressionLevel]::Optimal)
            $entry.LastWriteTime = $zipTime
            $entry.ExternalAttributes = 0
            $sourceFile = [IO.File]::OpenRead((Join-Path $package $name))
            try {
                $destination = $entry.Open()
                try { $sourceFile.CopyTo($destination) } finally { $destination.Dispose() }
            } finally {
                $sourceFile.Dispose()
            }
        }
    } finally {
        $zip.Dispose()
    }
    [IO.File]::Move($temporaryArchive, $Archive)
} finally {
    if ([IO.File]::Exists($temporaryArchive)) { [IO.File]::Delete($temporaryArchive) }
    Set-Location (Split-Path $PSScriptRoot)
    $work = (Resolve-Path -LiteralPath 'work').Path
    $folder = Get-Item -LiteralPath $staging
    if ($folder.Parent.FullName -eq $work -and $folder.Name -match '^package-[0-9a-f-]{36}$' -and
        -not ($folder.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
        Remove-Item -LiteralPath $staging -Recurse
    }
}
Get-FileHash -LiteralPath $Archive
