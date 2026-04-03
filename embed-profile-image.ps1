Add-Type -AssemblyName System.Drawing

$source = Resolve-Path ".\profile.png"
$tempJpeg = Join-Path $env:TEMP "myportfolio-profile-embed.jpg"

$image = [System.Drawing.Image]::FromFile($source)
try {
  $codec = [System.Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() | Where-Object { $_.MimeType -eq 'image/jpeg' }
  $encoder = [System.Drawing.Imaging.Encoder]::Quality
  $parameters = New-Object System.Drawing.Imaging.EncoderParameters 1
  $parameters.Param[0] = New-Object System.Drawing.Imaging.EncoderParameter($encoder, [long]88)
  $image.Save($tempJpeg, $codec, $parameters)
} finally {
  $image.Dispose()
}

$dataUri = 'data:image/jpeg;base64,' + [Convert]::ToBase64String([IO.File]::ReadAllBytes($tempJpeg))

$targets = @(
  ".\index.html",
  ".\_next\static\chunks\181-25e96164227bdc7f.js",
  ".\_next\static\chunks\app\layout-461c346edec8cc20.js"
)

foreach ($file in $targets) {
  $path = Resolve-Path $file
  $content = [IO.File]::ReadAllText($path)
  $content = $content.Replace('./profile.png', $dataUri)
  $content = $content.Replace('/profile.png', $dataUri)
  [IO.File]::WriteAllText($path, $content, [Text.UTF8Encoding]::new($false))
}
