$path = Resolve-Path ".\index.html"
$html = [IO.File]::ReadAllText($path)
$bad = [string][char]0xFFFD

$directReplacements = [ordered]@{
  '<link rel="preload" as="image" imageSizes="(max-width: 768px) 100vw, 50vw"/>' = ''
  "AI Automation Expert $bad Building the future of the web." = 'AI Automation Expert &#8226; Building the future of the web.'
  "I${bad}m Abdul Basit" = 'I&rsquo;m Abdul Basit'
  "Prisma${bad}leveraging" = 'Prisma&mdash;leveraging'
  "Prisma${bad}s" = 'Prisma&rsquo;s'
  "(July 2025 $bad Present)" = '(July 2025 &ndash; Present)'
  "<p>$bad <!-- -->2026<!-- --> Abdul Basit. All rights reserved.</p>" = '<p>&copy; <!-- -->2026<!-- --> Abdul Basit. All rights reserved.</p>'
  '>??</span> in Pakistan' = '>&#10084;&#65039;</span> in Pakistan'
}

foreach ($entry in $directReplacements.GetEnumerator()) {
  $html = $html.Replace($entry.Key, $entry.Value)
}

$sections = [ordered]@{
  'About' = 'about'
  'Experience' = 'experience'
  'Skills' = 'skills'
  'Projects' = 'projects'
  'Contact' = 'contact'
}

$desktopClass = 'cursor-pointer transition-all duration-300 relative group px-2 py-1 text-sm lg:text-base font-medium text-slate-300 hover:text-white'
$footerClass = 'text-gray-400 hover:text-red-500 transition-all cursor-pointer font-medium'

foreach ($entry in $sections.GetEnumerator()) {
  $label = $entry.Key
  $id = $entry.Value

  $desktopFrom = "<a class=""$desktopClass"">$label<span"
  $desktopTo = "<a href=""#$id"" class=""$desktopClass"">$label<span"
  $html = $html.Replace($desktopFrom, $desktopTo)

  $footerFrom = "<a class=""$footerClass"">$label</a>"
  $footerTo = "<a href=""#$id"" class=""$footerClass"">$label</a>"
  $html = $html.Replace($footerFrom, $footerTo)
}

[IO.File]::WriteAllText($path, $html, [Text.UTF8Encoding]::new($false))
