$ErrorActionPreference = "Stop"

$baseUrl = "https://abdulbasit-005.vercel.app"
$html = (Invoke-WebRequest -UseBasicParsing $baseUrl).Content

$assetUrls = New-Object "System.Collections.Generic.HashSet[string]"

function Add-AssetUrl {
  param([string]$Path)

  if ([string]::IsNullOrWhiteSpace($Path)) {
    return
  }

  if ($Path.StartsWith("/#") -or $Path -eq "/") {
    return
  }

  if (-not $Path.StartsWith("/")) {
    $Path = "/$Path"
  }

  $isStaticAsset =
    $Path.StartsWith("/_next/") -or
    $Path -match '\.[a-zA-Z0-9]+$'

  if (-not $isStaticAsset) {
    return
  }

  [void]$assetUrls.Add($Path)
}

[regex]::Matches($html, '(?:href|src)="(?<path>/[^"]+)"') | ForEach-Object {
  $path = $_.Groups["path"].Value
  if ($path.StartsWith("/_next/image?")) {
    return
  }
  Add-AssetUrl $path
}

[regex]::Matches($html, '/_next/image\?url=(?<encoded>[^"&]+)') | ForEach-Object {
  $decoded = [System.Uri]::UnescapeDataString($_.Groups["encoded"].Value)
  Add-AssetUrl $decoded
}

foreach ($path in $assetUrls) {
  $localPath = "." + $path.Replace("/", "\")
  $localDir = Split-Path -Parent $localPath
  if ($localDir) {
    New-Item -ItemType Directory -Force -Path $localDir | Out-Null
  }
  Invoke-WebRequest -UseBasicParsing ($baseUrl + $path) -OutFile $localPath
}

$downloadedCss = @()
Get-ChildItem -Recurse -File .\_next\static\css -ErrorAction SilentlyContinue | ForEach-Object {
  $downloadedCss += $_.FullName
  $cssContent = Get-Content -Raw -Path $_.FullName

  [regex]::Matches($cssContent, 'url\((?<path>/[^)]+)\)') | ForEach-Object {
    $cssAssetPath = $_.Groups["path"].Value.Trim("'`"")
    Add-AssetUrl $cssAssetPath
  }
}

foreach ($path in $assetUrls) {
  $localPath = "." + $path.Replace("/", "\")
  if (-not (Test-Path $localPath)) {
    $localDir = Split-Path -Parent $localPath
    if ($localDir) {
      New-Item -ItemType Directory -Force -Path $localDir | Out-Null
    }
    Invoke-WebRequest -UseBasicParsing ($baseUrl + $path) -OutFile $localPath
  }
}

foreach ($cssFile in $downloadedCss) {
  $cssContent = Get-Content -Raw -Path $cssFile
  $cssContent = $cssContent -replace 'url\(/_next/static/media/', 'url(../media/'
  Set-Content -Path $cssFile -Value $cssContent -NoNewline
}

$html = $html -replace '\simageSrcSet="[^"]*"', ""
$html = $html -replace '\ssrcSet="[^"]*"', ""
$html = $html -replace '\sfetchPriority="[^"]*"', ""

$imageRegex = [regex]'/_next/image\?url=(?<encoded>[^"&]+)(?<rest>[^"]*)'
$html = $imageRegex.Replace($html, {
    param($match)
    $decoded = [System.Uri]::UnescapeDataString($match.Groups["encoded"].Value)
    return $decoded
  })

$html = $html -replace 'href="/#', 'href="#'
$html = $html -replace 'href="/"', 'href="#home"'
$html = $html -replace '(?<attr>(?:href|src)=")/(?<path>[^"]+)"', '${attr}./${path}"'

Set-Content -Path ".\index.html" -Value $html -NoNewline
