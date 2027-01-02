# Builds Tigr Sans (the hand-drawn Bezier faces) into fonts\sans from data\outline.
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
# The name table gives every face the subfamily Regular, so the weight goes in the family.
foreach ($face in @(@('Regular', 400, 0), @('Semibold', 600, 13), @('Bold', 700, 25))) {
    $family = if ($face[0] -eq 'Regular') { 'Tigr Sans' } else { "Tigr Sans $($face[0])" }
    & ./work/outline_font.exe data/outline "fonts/app/TigrUI-$($face[0]).ttf" "fonts/sans/TigrSans-$($face[0]).ttf" $family $face[1] $face[2]
    if ($LASTEXITCODE -ne 0) { throw "TigrSans-$($face[0]) failed" }
    & ./work/sans_spacing.exe data/outline "fonts/app/TigrUI-$($face[0]).ttf" "fonts/sans/TigrSans-$($face[0]).ttf"
    if ($LASTEXITCODE -ne 0) { throw "spacing of TigrSans-$($face[0]) failed" }
}