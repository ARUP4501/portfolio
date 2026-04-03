param(
  [Parameter(Mandatory = $true)]
  [string]$SourcePath
)

$source = Resolve-Path $SourcePath
$destination = Join-Path (Resolve-Path ".") "profile.png"

Copy-Item -Path $source -Destination $destination -Force

$targets = @(
  ".\index.html",
  ".\_next\static\chunks\181-25e96164227bdc7f.js",
  ".\_next\static\chunks\app\layout-461c346edec8cc20.js"
)

foreach ($file in $targets) {
  $path = Resolve-Path $file
  $content = [IO.File]::ReadAllText($path)
  $content = $content.Replace('./pic3.jpg', './profile.png')
  $content = $content.Replace('/pic3.jpg', '/profile.png')
  [IO.File]::WriteAllText($path, $content, [Text.UTF8Encoding]::new($false))
}
