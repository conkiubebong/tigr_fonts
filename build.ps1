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
if ($createdQuickMarker) {
    New-Item -ItemType File -Path $quick | Out-Null
}
try {
    & .\work\tigr_fonts.exe
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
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
if (-not $AppOnly) { & "$PSScriptRoot\tools\preview.ps1" }

# Han outlines are derived from the pinned Noto Sans CJK Sans2.004 sources (SIL OFL 1.1).
$cjkRevision = '523d033d6cb47f4a80c58a35753646f5c3608a78'
$cjkChecksums = @{
    SC = 'FAA6C9DF652116DDE789D351359F3D7E5D2285A2B2A1F04A2D7244DF706D5EA9'
    JP = 'DFF723BA59D57D136764A04B9B2D03205544F7CD785A711442D6D2D085AC5073'
}
$cjkCache = Join-Path $NotoCache 'sans-2.004'
New-Item -ItemType Directory -Force $cjkCache, fonts\cjk | Out-Null
& $daomai build tools\subset_cjk.tg @paths --path tools --target=windows -o work\subset_cjk.exe
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
foreach ($locale in 'SC', 'JP') {
    $name = "NotoSans$locale-Regular.otf"
    $otf = Join-Path $cjkCache $name
    $uri = "https://raw.githubusercontent.com/notofonts/noto-cjk/$cjkRevision/Sans/SubsetOTF/$locale/$name"
    Get-VerifiedNotoFont $otf $uri $cjkChecksums[$locale]
    & .\work\subset_cjk.exe $otf "data\cjk-$($locale.ToLower()).txt" "fonts\cjk\TigrCJK-$locale.ttf" "Tigr CJK $locale"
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
