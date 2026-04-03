$oldText = 'dedicated to building high-performance, user-centric web applications.'
$newText = 'driven to transform raw data into clear stories, predictive intelligence, and decisions that create real-world impact.'

$files = @(
  ".\index.html",
  ".\_next\static\chunks\181-25e96164227bdc7f.js"
)

foreach ($file in $files) {
  $path = Resolve-Path $file
  $content = [IO.File]::ReadAllText($path)
  $updated = $content.Replace($oldText, $newText)
  if ($updated -ne $content) {
    [IO.File]::WriteAllText($path, $updated, [Text.UTF8Encoding]::new($false))
  }
}
