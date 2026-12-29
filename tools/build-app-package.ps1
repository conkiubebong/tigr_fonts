param(
    [Parameter(Mandatory)]
    [string]$Archive
)

$ErrorActionPreference = 'Stop'
$Archive = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Archive)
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
    DINishMedium = Find-Font $dinish 'DINish-Medium.ttf'
    CousineRegular = $cousine
    NotoCache = Join-Path (Get-Location).Path 'work/noto'
}
$staging = (New-Item -ItemType Directory ("work/package-" + [Guid]::NewGuid())).FullName
try {
    $source = (New-Item -ItemType Directory (Join-Path $staging 'source')).FullName
    $package = (New-Item -ItemType Directory (Join-Path $staging 'package')).FullName
    foreach ($item in @('build.ps1','src','tools','data','modules')) {
        Copy-Item -LiteralPath $item -Destination $source -Recurse
    }
    & "$source/build.ps1" @argsApp
    if ($LASTEXITCODE -ne 0) { throw 'App font build failed' }
    Set-Location (Split-Path $PSScriptRoot)
    $packFonts = (New-Item -ItemType Directory (Join-Path $package 'fonts')).FullName
    foreach ($family in @('app','thai','cjk')) {
        Copy-Item -LiteralPath "$source/fonts/$family" -Destination $packFonts -Recurse
    }
    Copy-Item -LiteralPath LICENSE -Destination $package
    Copy-Item -LiteralPath data/OFL-NotoSansThai.txt -Destination (Join-Path $packFonts 'thai')
    Copy-Item -LiteralPath data/OFL-NotoSansCJK.txt -Destination (Join-Path $packFonts 'cjk')
    $lines = foreach ($file in (Get-ChildItem -LiteralPath $package -File -Recurse | Sort-Object FullName)) {
        $name = $file.FullName.Substring($package.Length + 1).Replace('\','/')
        "$((Get-FileHash -LiteralPath $file.FullName).Hash.ToLowerInvariant())  $name"
    }
    [IO.File]::WriteAllText((Join-Path $package 'SHA256SUMS'), ($lines -join [char]10) + [char]10)
    [IO.Compression.ZipFile]::CreateFromDirectory($package, $Archive)
} finally {
    Set-Location (Split-Path $PSScriptRoot)
    $work = (Resolve-Path -LiteralPath 'work').Path
    $folder = Get-Item -LiteralPath $staging
    if ($folder.Parent.FullName -eq $work -and $folder.Name -match '^package-[0-9a-f-]{36}$' -and
        -not ($folder.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
        Remove-Item -LiteralPath $staging -Recurse
    }
}
Get-FileHash -LiteralPath $Archive
