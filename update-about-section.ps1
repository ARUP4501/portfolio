$emdash = [string][char]0x2014

$newHtml = 'I am a passionate data scientist who transforms raw data into meaningful insights that drive informed decision-making. With a strong foundation in analytical thinking and problem-solving, I specialize in uncovering patterns, building predictive models, and communicating results through clear and impactful visualizations. I believe that data is more than just numbers&mdash;it tells a story, and my goal is to translate that story into actionable solutions that create real-world value.'
$newJs = "I am a passionate data scientist who transforms raw data into meaningful insights that drive informed decision-making. With a strong foundation in analytical thinking and problem-solving, I specialize in uncovering patterns, building predictive models, and communicating results through clear and impactful visualizations. I believe that data is more than just numbers${emdash}it tells a story, and my goal is to translate that story into actionable solutions that create real-world value."

$htmlPath = Resolve-Path ".\index.html"
$html = [IO.File]::ReadAllText($htmlPath)
$html = [regex]::Replace(
  $html,
  '(?s)(<div class="about-description text-slate-300 text-lg lg:text-xl leading-relaxed text-justify space-y-4 font-medium italic">).*?(</div><div class="absolute  w-1 h-20 bg-gradient-to-b from-red-600 to-transparent left-0 top-10 rounded-full"></div>)',
  ('$1' + $newHtml + '$2'),
  1
)
[IO.File]::WriteAllText($htmlPath, $html, [Text.UTF8Encoding]::new($false))

$jsFiles = @(
  ".\_next\static\chunks\181-25e96164227bdc7f.js",
  ".\_next\static\chunks\app\layout-461c346edec8cc20.js"
)

foreach ($file in $jsFiles) {
  $path = Resolve-Path $file
  $content = [IO.File]::ReadAllText($path)
  $content = [regex]::Replace($content, 'description:"[^"]+"', ('description:"' + $newJs + '"'), 1)
  [IO.File]::WriteAllText($path, $content, [Text.UTF8Encoding]::new($false))
}
