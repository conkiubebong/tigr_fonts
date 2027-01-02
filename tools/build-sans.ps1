# Builds Tigr Sans (the hand-drawn Bezier faces) into fonts\sans from data\outline and data\han.
# The widths, kerning and the characters not drawn yet come from fonts\app\TigrUI-*.ttf.
$ErrorActionPreference = 'Stop'
Set-Location (Split-Path $PSScriptRoot)
if (-not (Test-Path fonts/app/TigrUI-Bold.ttf)) { & ./build.ps1 -AppOnly }
$paths = @('--path', 'src', '--path', 'tools', '--path', 'modules')
foreach ($d in Get-ChildItem modules -Directory) { $paths += @('--path', "modules/$($d.Name)") }
New-Item -ItemType Directory -Force work, fonts/sans | Out-Null
& daomai build tools/outline_font.tg @paths --target=windows --mem-stats -o work/outline_font.exe
if ($LASTEXITCODE -ne 0) { throw 'outline_font did not build' }
& daomai build tools/sans_spacing.tg @paths --target=windows --mem-stats -o work/sans_spacing.exe
if ($LASTEXITCODE -ne 0) { throw 'sans_spacing did not build' }
& daomai build tools/italic.tg @paths --target=windows --mem-stats -o work/italic.exe
if ($LASTEXITCODE -ne 0) { throw 'italic did not build' }
& daomai build tools/han_compose.tg @paths --target=windows --mem-stats -o work/han_compose.exe
if ($LASTEXITCODE -ne 0) { throw 'han_compose did not build' }
# Han characters: data\han holds their parts; outline_font reads the result with the other extra_*.txt.
& ./work/han_compose.exe build data/han data/outline/extra_han.txt
if ($LASTEXITCODE -ne 0) { throw 'han_compose failed' }

# One face: outlines over fonts\app\TigrUI-<base>.ttf, then the base's side bearings.
function New-SansFace($Base, $Out, $Family, $Weight, $Grow, $Mode) {
    $from = "fonts/app/TigrUI-$Base.ttf"
    $extra = @(); if ($Mode) { $extra = @($Mode) }
    & ./work/outline_font.exe data/outline $from $Out $Family $Weight $Grow @extra
    if ($LASTEXITCODE -ne 0) { throw "$Out failed" }
    if ($Mode -ne 'mono') {
        & ./work/sans_spacing.exe data/outline $from $Out
        if ($LASTEXITCODE -ne 0) { throw "spacing of $Out failed" }
    }
}

# The name table gives upright faces the subfamily Regular, so the weight goes in the family.
New-SansFace Regular fonts/sans/TigrSans-Light.ttf 'Tigr Sans Light' 300 -10
New-SansFace Regular fonts/sans/TigrSans-Regular.ttf 'Tigr Sans' 400 0
New-SansFace Regular fonts/sans/TigrSans-Medium.ttf 'Tigr Sans Medium' 500 7
New-SansFace Semibold fonts/sans/TigrSans-Semibold.ttf 'Tigr Sans Semibold' 600 13
New-SansFace Bold fonts/sans/TigrSans-Bold.ttf 'Tigr Sans Bold' 700 25
# Semibold figures are proportional (as its advances always were); the others are already tabular.
New-SansFace Semibold fonts/sans/TigrSans-SemiboldTabular.ttf 'Tigr Sans Semibold Tabular' 600 13 tabular
foreach ($face in @(@('Regular', 400, 0, 'Italic', 'Tigr Sans'), @('Semibold', 600, 13, 'SemiboldItalic', 'Tigr Sans Semibold'), @('Bold', 700, 25, 'BoldItalic', 'Tigr Sans Bold'))) {
    New-SansFace $face[0] work/italic-upright.ttf $face[4] $face[1] $face[2] italic
    & ./work/italic.exe work/italic-upright.ttf "fonts/sans/TigrSans-$($face[3]).ttf" $face[4]
    if ($LASTEXITCODE -ne 0) { throw "TigrSans-$($face[3]) failed" }
}
New-SansFace Regular fonts/sans/TigrSansMono-Regular.ttf 'Tigr Sans Mono' 400 0 mono
New-SansFace Bold fonts/sans/TigrSansMono-Bold.ttf 'Tigr Sans Mono' 700 22 mono