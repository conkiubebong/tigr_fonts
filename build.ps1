# Builds the fonts into fonts\ and draws preview\sample.png.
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
& "$PSScriptRoot\tools\preview.ps1"
