$files = @(
  ".\index.html",
  ".\manifest.webmanifest",
  ".\_next\static\chunks\app\layout-461c346edec8cc20.js",
  ".\_next\static\chunks\181-25e96164227bdc7f.js"
)

$oldName = 'Abdul Basit'
$newName = 'A Arup Kumar Patra'

foreach ($file in $files) {
  $path = Resolve-Path $file
  $content = [IO.File]::ReadAllText($path)
  $updated = $content.Replace($oldName, $newName)
  if ($updated -ne $content) {
    [IO.File]::WriteAllText($path, $updated, [Text.UTF8Encoding]::new($false))
  }
}
