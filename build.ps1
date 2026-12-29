# Builds the fonts into fonts\ and draws preview\sample.png.
param(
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
& .\work\tigr_fonts.exe
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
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
& "$PSScriptRoot\tools\preview.ps1"

# Han characters: cut from Noto Sans CJK (SIL OFL 1.1), downloaded once from the notofonts repository.
New-Item -ItemType Directory -Force work\noto, fonts\cjk | Out-Null
& $daomai build tools\subset_cjk.tg @paths --path tools --target=windows -o work\subset_cjk.exe
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
foreach ($l in 'SC', 'JP') {
    $otf = "work\noto\NotoSans$l-Regular.otf"
    if (-not (Test-Path $otf)) {
        Invoke-WebRequest -UseBasicParsing "https://raw.githubusercontent.com/notofonts/noto-cjk/main/Sans/SubsetOTF/$l/NotoSans$l-Regular.otf" -OutFile $otf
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
