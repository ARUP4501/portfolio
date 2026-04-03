$path = Resolve-Path ".\_next\static\chunks\app\page-3028af9e69298fba.js"
$content = [IO.File]::ReadAllText($path)

$oldArray = 'let r=["HTML","CSS","Javascript","Typescript","React","Next JS","Tailwind","Node Js","MongoDB","MySQL","Firebase","Git","Figma","Bootstrap","MaterialUI","Canva","Illustrator","Photoshop"];'
$newArray = 'let r=["HTML","CSS","Java","Python","Pandas","NumPy","SQL","Excel","Power BI","Tableau","Data Analysis","Machine Learning","Statistics","Data Visualization","Scikit-learn"];'
$content = $content.Replace($oldArray, $newArray)

$oldColorMap = 'n=e=>{switch(e.toLowerCase()){case"html":case"typescript":case"firebase":case"materialui":case"mui":default:return"#ef4444";case"css":case"react":case"git":return"#dc2626";case"javascript":case"node js":case"nodejs":case"figma":return"#b91c1c";case"next js":case"nextjs":case"next.js":return"#ffffff";case"tailwind":case"mysql":case"bootstrap":return"#991b1b";case"mongodb":return"#7f1d1d"}};'
$newColorMap = 'n=e=>{switch(e.toLowerCase()){case"html":case"java":case"statistics":default:return"#ef4444";case"css":case"python":case"excel":case"data analysis":return"#dc2626";case"pandas":case"numpy":case"sql":case"machine learning":return"#b91c1c";case"power bi":case"tableau":case"data visualization":return"#991b1b";case"scikit-learn":return"#7f1d1d"}};'
$content = $content.Replace($oldColorMap, $newColorMap)

[IO.File]::WriteAllText($path, $content, [Text.UTF8Encoding]::new($false))
