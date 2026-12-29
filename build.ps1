# Builds the fonts into fonts\ and draws preview\sample.png.
param(
    [switch]$AppOnly,
    [switch]$CompatibleIcons,
    [string]$LucideReference = 'modules/tigr_daomaiui/daomaiui/resources/lucide.ttf',
    [string]$SelawikBold,
    [string]$SelawikRegular,
    [string]$SelawikSemibold,
    [string]$DINishMedium,
    [string]$CousineRegular
)

$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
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
        & $daomai run --native @paths --path tools tools\compatible_ui.tg -- $face[0] $face[1] fonts/app
        if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    }
}
if ($DINishMedium) {
    & $daomai run --native @paths --path tools tools\compatible_roles.tg -- digits $DINishMedium fonts/app
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
if ($CousineRegular) {
    & $daomai run --native @paths --path tools tools\compatible_roles.tg -- console $CousineRegular fonts/app
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
if (-not $AppOnly) { & "$PSScriptRoot\tools\preview.ps1" }

# Han outlines are derived from the pinned Noto Sans CJK Sans2.004 sources (SIL OFL 1.1).
$cjkRevision = '523d033d6cb47f4a80c58a35753646f5c3608a78'
$cjkChecksums = @{
    SC = 'FAA6C9DF652116DDE789D351359F3D7E5D2285A2B2A1F04A2D7244DF706D5EA9'
    JP = 'DFF723BA59D57D136764A04B9B2D03205544F7CD785A711442D6D2D085AC5073'
}
New-Item -ItemType Directory -Force work\noto, work\noto\sans-2.004, fonts\cjk | Out-Null
& $daomai build tools\subset_cjk.tg @paths --path tools --target=windows -o work\subset_cjk.exe
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
foreach ($l in 'SC', 'JP') {
    $otf = "work\noto\sans-2.004\NotoSans$l-Regular.otf"
    if (-not (Test-Path -LiteralPath $otf -PathType Leaf) -or (Get-FileHash -LiteralPath $otf).Hash -ne $cjkChecksums[$l]) {
        $download = "$otf.download"
        Invoke-WebRequest -UseBasicParsing "https://raw.githubusercontent.com/notofonts/noto-cjk/$cjkRevision/Sans/SubsetOTF/$l/NotoSans$l-Regular.otf" -OutFile $download
        if ((Get-FileHash -LiteralPath $download).Hash -ne $cjkChecksums[$l]) {
            throw "SHA-256 mismatch for Noto Sans $l Sans2.004"
        }
        Move-Item -LiteralPath $download -Destination $otf -Force
    }
    & .\work\subset_cjk.exe $otf "data\cjk-$($l.ToLower()).txt" "fonts\cjk\TigrCJK-$l.ttf" "Tigr CJK $l"
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}

# Thai: cut from Noto Sans Thai (SIL OFL 1.1), downloaded once from the notofonts repository.
New-Item -ItemType Directory -Force fonts\thai | Out-Null
& $daomai build tools\thai_font.tg @paths --path tools --target=windows -o work\thai_font.exe
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
foreach ($w in @(@('Regular', 400), @('Bold', 700))) {
    $ttf = "work\noto\NotoSansThai-$($w[0]).ttf"
    if (-not (Test-Path $ttf)) {
        Invoke-WebRequest -UseBasicParsing "https://raw.githubusercontent.com/notofonts/notofonts.github.io/main/fonts/NotoSansThai/hinted/ttf/NotoSansThai-$($w[0]).ttf" -OutFile $ttf
    }
    & .\work\thai_font.exe $ttf "fonts\thai\TigrThai-$($w[0]).ttf" $w[1]
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
