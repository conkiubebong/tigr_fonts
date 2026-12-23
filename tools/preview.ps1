# Draws every built font with Windows' own text engine into preview\sample.png.
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot
Add-Type -AssemblyName System.Drawing
New-Item -ItemType Directory -Force "$root\preview" | Out-Null
$fonts = 'Thin', 'Regular', 'Bold', 'Black', 'Condensed-Regular', 'Wide-Regular', 'Regular-Italic', 'Tech-Regular'
$rowH = 190
$bmp = New-Object Drawing.Bitmap 1500, ($rowH * $fonts.Count)
$g = [Drawing.Graphics]::FromImage($bmp)
$g.Clear([Drawing.Color]::White)
$g.TextRenderingHint = 'AntiAliasGridFit'
$label = New-Object Drawing.Font 'Segoe UI', 11
$icons = -join ([char[]](0xE158, 0xE17C, 0xE122, 0xE140, 0xE0B6, 0xE28F, 0xE35A, 0xE193, 0xE070, 0xE071, 0xE149, 0xE16B))
$y = 0
foreach ($n in $fonts) {
    $pfc = New-Object Drawing.Text.PrivateFontCollection
    $pfc.AddFontFile("$root\fonts\text\Tigr-$n.ttf")
    $style = [Drawing.FontStyle]::Regular
    if (-not $pfc.Families[0].IsStyleAvailable($style)) { $style = [Drawing.FontStyle]::Italic }
    $f = New-Object Drawing.Font $pfc.Families[0], 30, $style, ([Drawing.GraphicsUnit]::Pixel)
    $g.DrawString("Tigr $n", $label, [Drawing.Brushes]::Crimson, 20, ($y + 8))
    $g.DrawString('Đào Mai Flash Rom  0123456789', $f, [Drawing.Brushes]::Black, 20, ($y + 28))
    $g.DrawString('Thiết bị đã sẵn sàng: ấn Nạp để cài lại. Hà Nội, Đắk Lắk', $f, [Drawing.Brushes]::Black, 20, ($y + 72))
    $g.DrawString('ABCDEFGHIJKLMNOPQRSTUVWXYZ abcdefghijklmnopqrstuvwxyz', $f, [Drawing.Brushes]::Black, 20, ($y + 116))
    $g.DrawString($icons, $f, [Drawing.Brushes]::Crimson, 960, ($y + 28))
    $g.DrawLine([Drawing.Pens]::LightGray, 20, ($y + $rowH - 6), 1480, ($y + $rowH - 6))
    $y += $rowH
}
$bmp.Save("$root\preview\sample.png")
$g.Dispose(); $bmp.Dispose()
"preview\sample.png"

# every icon of the regular icon font
$pfc = New-Object Drawing.Text.PrivateFontCollection
$pfc.AddFontFile("$root\fonts\icons\Tigr-Icons-Regular.ttf")
$f = New-Object Drawing.Font $pfc.Families[0], 30, ([Drawing.FontStyle]::Regular), ([Drawing.GraphicsUnit]::Pixel)
$all = @(Get-Content "$root\fonts\icons\names.txt")
$plain = @($all | Where-Object { $c = [int]($_ -split ' ')[0]; $c -lt 59392 -or $c -ge 61440 })
$badged = @($all | Where-Object { $c = [int]($_ -split ' ')[0]; $c -ge 59392 -and $c -lt 61440 } | Select-Object -First 100)
$set = $plain + $badged
$cols = 25
$bmp = New-Object Drawing.Bitmap ($cols * 52 + 20), ([int][Math]::Ceiling($set.Count / $cols) * 52 + 20)
$g = [Drawing.Graphics]::FromImage($bmp)
$g.Clear([Drawing.Color]::White)
$g.TextRenderingHint = 'AntiAliasGridFit'
for ($i = 0; $i -lt $set.Count; $i++) {
    $ch = [string][char][int]($set[$i] -split ' ')[0]
    $g.DrawString($ch, $f, [Drawing.Brushes]::Black, (10 + ($i % $cols) * 52), (10 + [Math]::Floor($i / $cols) * 52))
}
$bmp.Save("$root\preview\icons.png")
$g.Dispose(); $bmp.Dispose()
"preview\icons.png ($($plain.Count) icons, $($all.Count) with badges)"