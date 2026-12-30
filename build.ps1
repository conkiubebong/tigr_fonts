# Builds the fonts into fonts\ and draws preview\sample.png.
param(
    [switch]$AppOnly,
    [switch]$CompatibleIcons,
    [string]$LucideReference = 'modules/tigr_daomaiui/daomaiui/resources/lucide.ttf',
    [string]$SelawikBold,
    [string]$SelawikRegular,
    [string]$SelawikSemibold,
    [string]$LatoRegular,
    [string]$DINishMedium,
    [string]$CousineRegular,
    [string]$NotoCache
)

$ErrorActionPreference = 'Stop'
if ($NotoCache) {
    $NotoCache = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($NotoCache)
}
Set-Location $PSScriptRoot
if (-not $NotoCache) { $NotoCache = Join-Path $PSScriptRoot 'work/noto' }
New-Item -ItemType Directory -Force work | Out-Null
$daomai = (Get-Command daomai -ErrorAction SilentlyContinue).Source
if (-not $daomai) { $daomai = "$env:LOCALAPPDATA\Programs\Tigr\SelfHost\daomai.exe" }
$paths = @('--path', 'src', '--path', 'modules')
foreach ($d in Get-ChildItem modules -Directory) { $paths += @('--path', "modules\$($d.Name)") }
& $daomai build src\main.tg @paths --target=windows -o work\tigr_fonts.exe
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
$quick = 'work\quick'
$createdQuickMarker = $AppOnly -and -not (Test-Path -LiteralPath $quick)
$calibrate = [bool]($SelawikRegular -or $SelawikSemibold -or $SelawikBold)
if ($createdQuickMarker) {
    New-Item -ItemType File -Path $quick | Out-Null
}
try {
    # Compatible calibrations still depend on the unadjusted Tigr mark geometry.
    if ($calibrate) { & .\work\tigr_fonts.exe --compatible-calibration }
    else { & .\work\tigr_fonts.exe }
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    if ($calibrate) {
        # Retain a reproducible verifier fixture outside the distributable ZIP.
        $calibration = (New-Item -ItemType Directory -Force 'work/vi-compatible-calibration/app/hint').FullName
        Copy-Item -LiteralPath 'fonts/app/TigrMono-Regular.ttf' -Destination (Split-Path $calibration) -Force
        foreach ($role in @('Regular','Semibold','Bold')) {
            Copy-Item -LiteralPath "fonts/app/TigrUI-$role.ttf" -Destination (Split-Path $calibration) -Force
            foreach ($px in 9..20) {
                Copy-Item -LiteralPath "fonts/app/hint/TigrUI-$role-$px.ttf" -Destination $calibration -Force
            }
        }
    }
} finally {
    if ($createdQuickMarker) { Remove-Item -LiteralPath $quick }
}
if ($CompatibleIcons) {
    if (-not (Test-Path -LiteralPath $LucideReference -PathType Leaf)) {
        throw 'Lucide font missing. Install tigr_daomaiui or pass -LucideReference pointing to lucide-static 0.460.0.'
    }
    & $daomai run --native @paths --path tools tools\compatible_icons.tg -- $LucideReference fonts/app
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
if ($SelawikBold) {
    & $daomai run --native @paths --path tools tools\compatible_bold.tg -- $SelawikBold fonts/app
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
$uiFaces = @(
    @('Regular', $SelawikRegular),
    @('Semibold', $SelawikSemibold),
    @('Bold', $SelawikBold)
)
foreach ($face in $uiFaces) {
    if ($face[1]) {
        if ($face[0] -eq 'Regular') {
            if (-not $LatoRegular) { throw 'Regular compatible font needs the pinned Lato Regular source.' }
            & $daomai run --native @paths --path tools tools\compatible_ui.tg -- $face[0] $face[1] fonts/app $LatoRegular
        } else {
            & $daomai run --native @paths --path tools tools\compatible_ui.tg -- $face[0] $face[1] fonts/app
        }
        if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    }
}
if ($DINishMedium) {
    & $daomai run --native @paths --path tools tools\compatible_roles.tg -- digits $DINishMedium fonts/app
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
function Get-VerifiedNotoFont([string]$Path, [string]$Uri, [string]$Sha256) {
    if ((Test-Path -LiteralPath $Path -PathType Leaf) -and (Get-FileHash -LiteralPath $Path).Hash -eq $Sha256) {
        return
    }

    # Publish a cache entry only after the download matches the pinned source.
    $temporary = "$Path.$([guid]::NewGuid().ToString('N')).download"
    try {
        for ($attempt = 1; $attempt -le 3; $attempt++) {
            try {
                Invoke-WebRequest -UseBasicParsing -Uri $Uri -OutFile $temporary -TimeoutSec 45
                break
            } catch {
                if ($attempt -eq 3) { throw "Failed to download $Uri after three attempts: $($_.Exception.Message)" }
                Start-Sleep -Seconds $attempt
            }
        }
        if ((Get-FileHash -LiteralPath $temporary).Hash -ne $Sha256) {
            throw "SHA-256 mismatch for $Uri"
        }
        Move-Item -LiteralPath $temporary -Destination $Path -Force
    } finally {
        if (Test-Path -LiteralPath $temporary -PathType Leaf) { Remove-Item -LiteralPath $temporary }
    }
}

if ($CousineRegular) {
    New-Item -ItemType Directory -Force $NotoCache | Out-Null
    $monoRevision = 'd50d12f162efc7bde4ce60f64b03949c56c9f317'
    $notoMono = Join-Path $NotoCache 'NotoSansMono-console.ttf'
    $monoUri = "https://raw.githubusercontent.com/google/fonts/$monoRevision/ofl/notosansmono/NotoSansMono%5Bwdth%2Cwght%5D.ttf"
    Get-VerifiedNotoFont $notoMono $monoUri '2CB2ADB378A8F574213E23DF697050B83C54C27DF465A2015552740B2769A081'
    & $daomai run --native @paths --path tools tools\compatible_roles.tg -- console $CousineRegular fonts/app $notoMono
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
if ($calibrate) {
    # Build all compatible faces from calibration geometry before refining
    # the Original UI and Mono faces in the final pass.
    $secondQuick = -not (Test-Path -LiteralPath $quick)
    if ($secondQuick) { New-Item -ItemType File -Path $quick | Out-Null }
    try {
        & .\work\tigr_fonts.exe
        if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    } finally {
        if ($secondQuick) { Remove-Item -LiteralPath $quick }
    }
}
if (-not $AppOnly) { & "$PSScriptRoot\tools\preview.ps1" }

# Han outlines come from exact Apache-2.0 AOSP Droid Sans source blobs.
$cjkRevision = 'dba35c09e3456af1a58a33e60ae04c32d106f6b3'
$cjkChecksums = @{
    SC = '730B5A43DF486DDFCA711CDF54A87836CA0913E2930F7E52D646BEEB8EFC5DC8'
    JP = '935867C21B8484C959170E62879460AE9363EAE91F9B35E4519D24080E2EAC30'
}
function Get-VerifiedAospFont([string]$Path, [string]$Uri, [string]$Sha256) {
    if ((Test-Path -LiteralPath $Path -PathType Leaf) -and (Get-FileHash -LiteralPath $Path).Hash -eq $Sha256) { return }
    $temporary = "$Path.$([Guid]::NewGuid().ToString('N')).download"
    try {
        $encoded = (Invoke-WebRequest -Uri $Uri).Content.Trim()
        [IO.File]::WriteAllBytes($temporary, [Convert]::FromBase64String($encoded))
        if ((Get-FileHash -LiteralPath $temporary).Hash -ne $Sha256) { throw "SHA-256 mismatch for $Uri" }
        Move-Item -LiteralPath $temporary -Destination $Path -Force
    } finally {
        if (Test-Path -LiteralPath $temporary) { Remove-Item -LiteralPath $temporary }
    }
}
$cjkCache = Join-Path $NotoCache 'aosp-dba35c09'
New-Item -ItemType Directory -Force $cjkCache, fonts\cjk | Out-Null
& $daomai build tools\subset_droid.tg @paths --path tools --target=windows -o work\subset_droid.exe
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
foreach ($locale in 'SC', 'JP') {
    $name = if ($locale -eq 'SC') { 'DroidSansFallback.ttf' } else { 'DroidSansJapanese.ttf' }
    $ttf = Join-Path $cjkCache $name
    $uri = "https://android.googlesource.com/platform/frameworks/base/+/$cjkRevision/data/fonts/$($name)?format=TEXT"
    Get-VerifiedAospFont $ttf $uri $cjkChecksums[$locale]
    & .\work\subset_droid.exe $ttf "data\cjk-$($locale.ToLower()).txt" "fonts\cjk\TigrCJK-$locale.ttf" $locale
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}

# Thai outlines come from the pinned hinted TTFs in the Noto distribution (SIL OFL 1.1).
$thaiRevision = 'e0ddd89f2ace818daaa29029b6f19374b8ce4d77'
$thaiChecksums = @{
    Regular = '61CF814EEC46B294D6EA4401AC295D0CECD5207BD2331DCC5A15E7301D30EE44'
    Bold = '2AC6C6E8A478E23B15F76E4894AF1FA2210F8F350E4E6E54AAD530BEC03EFBFB'
}
New-Item -ItemType Directory -Force fonts\thai | Out-Null
& $daomai build tools\thai_font.tg @paths --path tools --target=windows -o work\thai_font.exe
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
foreach ($entry in @(@('Regular', 400), @('Bold', 700))) {
    $name = "NotoSansThai-$($entry[0]).ttf"
    $ttf = Join-Path $NotoCache $name
    $uri = "https://raw.githubusercontent.com/notofonts/notofonts.github.io/$thaiRevision/fonts/NotoSansThai/hinted/ttf/$name"
    Get-VerifiedNotoFont $ttf $uri $thaiChecksums[$entry[0]]
    & .\work\thai_font.exe $ttf "fonts\thai\TigrThai-$($entry[0]).ttf" $entry[1]
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
