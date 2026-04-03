$htmlPath = Resolve-Path ".\index.html"
$html = [IO.File]::ReadAllText($htmlPath)
$html = $html.Replace('</svg>Alphabase Private Ltd.</div>', '</svg></div>')
[IO.File]::WriteAllText($htmlPath, $html, [Text.UTF8Encoding]::new($false))

$jsPath = Resolve-Path ".\_next\static\chunks\app\page-3028af9e69298fba.js"
$js = [IO.File]::ReadAllText($jsPath)
$js = $js.Replace('company:"Alphabase Private Ltd."', 'company:""')
[IO.File]::WriteAllText($jsPath, $js, [Text.UTF8Encoding]::new($false))
