$files = @(
  ".\index.html",
  ".\_next\static\chunks\app\page-3028af9e69298fba.js"
)

$oldDate = 'July 2025'
$newDate = 'January 2026'

foreach ($file in $files) {
  $path = Resolve-Path $file
  $content = [IO.File]::ReadAllText($path)
  $updated = $content.Replace($oldDate, $newDate)
  if ($updated -ne $content) {
    [IO.File]::WriteAllText($path, $updated, [Text.UTF8Encoding]::new($false))
  }
}
