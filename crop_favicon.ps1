Add-Type -AssemblyName System.Drawing
$img = [System.Drawing.Image]::FromFile("c:\Users\USER\OneDrive\noorlink web\logo.png")
$bmp = New-Object System.Drawing.Bitmap($img)

$minX = $bmp.Width
$minY = $bmp.Height
$maxX = 0
$maxY = 0

for ($y = 0; $y -lt $bmp.Height; $y++) {
    for ($x = 0; $x -lt $bmp.Width; $x++) {
        $pixel = $bmp.GetPixel($x, $y)
        if ($pixel.A -gt 10) {
            if ($x -lt $minX) { $minX = $x }
            if ($x -gt $maxX) { $maxX = $x }
            if ($y -lt $minY) { $minY = $y }
            if ($y -gt $maxY) { $maxY = $y }
        }
    }
}

if ($minX -le $maxX -and $minY -le $maxY) {
    $width = $maxX - $minX + 1
    $height = $maxY - $minY + 1

    # Add a tiny bit of padding (e.g. 5%)
    $padding = [math]::Truncate([math]::Max($width, $height) * 0.05)
    
    $size = [math]::Max($width, $height) + ($padding * 2)
    $newBmp = New-Object System.Drawing.Bitmap($size, $size)
    $g = [System.Drawing.Graphics]::FromImage($newBmp)
    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::HighQuality
    $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic

    # Center it
    $offsetX = [math]::Truncate(($size - $width) / 2)
    $offsetY = [math]::Truncate(($size - $height) / 2)

    $srcRect = New-Object System.Drawing.Rectangle($minX, $minY, $width, $height)
    $destRect = New-Object System.Drawing.Rectangle($offsetX, $offsetY, $width, $height)

    $g.DrawImage($bmp, $destRect, $srcRect, [System.Drawing.GraphicsUnit]::Pixel)

    $newBmp.Save("c:\Users\USER\OneDrive\noorlink web\favicon.png", [System.Drawing.Imaging.ImageFormat]::Png)

    $g.Dispose()
    $newBmp.Dispose()
} else {
    Write-Host "Image is completely transparent."
}

$bmp.Dispose()
$img.Dispose()
