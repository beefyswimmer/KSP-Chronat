Add-Type -AssemblyName System.Drawing
$in = $args[1]
$out = "C:\Program Files (x86)\Steam\steamapps\common\Kerbal Space Program\GameData\Chronat\asset\accretiondisk.png"
$border = 16

$src = [System.Drawing.Image]::FromFile($in)
$bmp = New-Object System.Drawing.Bitmap($src.Width, $src.Height)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.Clear([System.Drawing.Color]::Transparent)
$g.DrawImage($src, $border, $border, $src.Width - ($border * 2), $src.Height - ($border * 2))

# Flip vertically so it is ready for KSP DDS conversion
$bmp.RotateFlip([System.Drawing.RotateFlipType]::RotateNoneFlipY)

$bmp.Save($out, [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $bmp.Dispose(); $src.Dispose()
