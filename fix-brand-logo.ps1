$svg = @'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 160 160" fill="none">
  <rect width="160" height="160" rx="30" fill="#050505"/>
  <rect x="2" y="2" width="156" height="156" rx="28" stroke="#991b1b" stroke-width="4"/>
  <path d="M80 24L28 136H50L61 112H99L110 136H132L80 24ZM80 60L94 91H66L80 60Z" fill="#F8FAFC"/>
  <rect x="63" y="97" width="34" height="10" rx="5" fill="#DC2626"/>
  <circle cx="128" cy="32" r="6" fill="#DC2626"/>
</svg>
'@

$logoDataUri = 'data:image/svg+xml;utf8,' + [Uri]::EscapeDataString($svg)

$targets = @(
  ".\index.html",
  ".\_next\static\chunks\app\layout-461c346edec8cc20.js"
)

foreach ($file in $targets) {
  $path = Resolve-Path $file
  $content = [IO.File]::ReadAllText($path)

  $content = $content.Replace('./_next/static/media/logo.0bc81e29.png', $logoDataUri)
  $content = $content.Replace('./logo.png', $logoDataUri)
  $content = $content.Replace('/_next/static/media/logo.0bc81e29.png', $logoDataUri)
  $content = $content.Replace('/logo.png', $logoDataUri)
  $content = $content.Replace('alt="A Arup Kumar Patra Logo"', 'alt="Arup logo"')
  $content = $content.Replace('alt="A Arup Kumar Patra"', 'alt="Arup logo"')
  $content = $content.Replace('alt:"A Arup Kumar Patra Logo"', 'alt:"Arup logo"')
  $content = $content.Replace('alt:"A Arup Kumar Patra"', 'alt:"Arup logo"')

  if ($file -eq ".\index.html") {
    $content = $content.Replace(
      '<img alt="Arup logo" decoding="async" data-nimg="fill" class="object-cover grayscale group-hover:grayscale-0 transition-all duration-1000 group-hover:scale-110" style="position:absolute;height:100%;width:100%;left:0;top:0;right:0;bottom:0;color:transparent" sizes="(max-width: 768px) 100vw, 50vw" src="./pic3.jpg"/>',
      '<img alt="A Arup Kumar Patra" decoding="async" data-nimg="fill" class="object-cover grayscale group-hover:grayscale-0 transition-all duration-1000 group-hover:scale-110" style="position:absolute;height:100%;width:100%;left:0;top:0;right:0;bottom:0;color:transparent" sizes="(max-width: 768px) 100vw, 50vw" src="./pic3.jpg"/>'
    )
  }

  [IO.File]::WriteAllText($path, $content, [Text.UTF8Encoding]::new($false))
}
