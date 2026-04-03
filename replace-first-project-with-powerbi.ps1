param(
  [string]$SourcePath
)

function Write-Utf8NoBom {
  param(
    [Parameter(Mandatory = $true)][string]$Path,
    [Parameter(Mandatory = $true)][string]$Content
  )

  [IO.File]::WriteAllText((Resolve-Path $Path), $Content, [Text.UTF8Encoding]::new($false))
}

$projectTitle = 'Amazon Sales Dashboard'
$cardDescription = 'An interactive Power BI dashboard built to analyze Amazon sales performance across regions, categories, ship modes, payment methods, and return trends through dynamic visuals and KPI tracking.'
$detailDescription = 'An interactive Power BI dashboard designed to analyze Amazon sales performance across regions, categories, ship modes, payment methods, and return behavior. It highlights key metrics such as total sales, profit, order volume, and profitable sub-categories through dynamic filters, geo distribution mapping, monthly and quarterly trend visuals, and executive-style reporting.'
$targetDir = Join-Path (Resolve-Path ".") "projects\powerbi"
$targetImage = Join-Path $targetDir "powerbi.jpg"

if (-not (Test-Path $targetDir)) {
  New-Item -ItemType Directory -Path $targetDir | Out-Null
}

if ($SourcePath) {
  Add-Type -AssemblyName System.Drawing

  $source = Resolve-Path $SourcePath
  $image = [System.Drawing.Image]::FromFile($source)
  try {
    $codec = [System.Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() | Where-Object { $_.MimeType -eq 'image/jpeg' }
    $encoder = [System.Drawing.Imaging.Encoder]::Quality
    $parameters = New-Object System.Drawing.Imaging.EncoderParameters 1
    $parameters.Param[0] = New-Object System.Drawing.Imaging.EncoderParameter($encoder, [long]92)
    $image.Save($targetImage, $codec, $parameters)
  } finally {
    $image.Dispose()
  }
} elseif (-not (Test-Path $targetImage)) {
  throw "Missing image: $targetImage"
}

$indexPath = ".\index.html"
$index = [IO.File]::ReadAllText((Resolve-Path $indexPath))

$index = $index.Replace('./projects/docs-now/docs-now-landing.png', './projects/powerbi/powerbi.jpg')
$index = $index.Replace('alt="Docs-now"', 'alt="' + $projectTitle + '"')
$index = $index.Replace('>Docs-now<svg', '>' + $projectTitle + '<svg')
$index = $index.Replace('An AI-powered SaaS application that enables intelligent conversations with PDF documents. Built with Next.js 15, TypeScript, and advanced AI technologies including OpenAI, LangChain, and Pinecone vector database. Features include real-time streaming responses, semantic search, secure authentication via Kinde, subscription management with Stripe, and a comprehensive dashboard for document management. The application uses tRPC for type-safe APIs, Prisma for database management, and UploadThing for seamless file uploads.', $cardDescription)

$oldTagBlock = '<div class="flex flex-wrap gap-2"><span class="px-3 py-1 text-[11px] font-bold bg-white/5 border border-white/10 text-slate-400 rounded-lg hover:bg-red-500/10 hover:border-red-500/30 hover:text-red-500 transition-all duration-300">Next.js 15</span><span class="px-3 py-1 text-[11px] font-bold bg-white/5 border border-white/10 text-slate-400 rounded-lg hover:bg-red-500/10 hover:border-red-500/30 hover:text-red-500 transition-all duration-300">TypeScript</span><span class="px-3 py-1 text-[11px] font-bold bg-white/5 border border-white/10 text-slate-400 rounded-lg hover:bg-red-500/10 hover:border-red-500/30 hover:text-red-500 transition-all duration-300">Tailwind CSS</span><span class="px-3 py-1 text-[11px] font-bold bg-white/5 border border-white/10 text-slate-400 rounded-lg hover:bg-red-500/10 hover:border-red-500/30 hover:text-red-500 transition-all duration-300">Shadcn UI</span><span class="px-3 py-1 text-[11px] font-bold bg-white/5 border border-white/10 text-slate-400 rounded-lg hover:bg-red-500/10 hover:border-red-500/30 hover:text-red-500 transition-all duration-300">tRPC</span><button class="flex items-center gap-1 text-red-500 hover:text-red-400 text-[11px] font-black transition-colors pl-1 uppercase tracking-widest">+9</button></div>'
$newTagBlock = '<div class="flex flex-wrap gap-2"><span class="px-3 py-1 text-[11px] font-bold bg-white/5 border border-white/10 text-slate-400 rounded-lg hover:bg-red-500/10 hover:border-red-500/30 hover:text-red-500 transition-all duration-300">Power BI</span><span class="px-3 py-1 text-[11px] font-bold bg-white/5 border border-white/10 text-slate-400 rounded-lg hover:bg-red-500/10 hover:border-red-500/30 hover:text-red-500 transition-all duration-300">DAX</span><span class="px-3 py-1 text-[11px] font-bold bg-white/5 border border-white/10 text-slate-400 rounded-lg hover:bg-red-500/10 hover:border-red-500/30 hover:text-red-500 transition-all duration-300">Excel</span><span class="px-3 py-1 text-[11px] font-bold bg-white/5 border border-white/10 text-slate-400 rounded-lg hover:bg-red-500/10 hover:border-red-500/30 hover:text-red-500 transition-all duration-300">Data Analysis</span><span class="px-3 py-1 text-[11px] font-bold bg-white/5 border border-white/10 text-slate-400 rounded-lg hover:bg-red-500/10 hover:border-red-500/30 hover:text-red-500 transition-all duration-300">Data Visualization</span><button class="flex items-center gap-1 text-red-500 hover:text-red-400 text-[11px] font-black transition-colors pl-1 uppercase tracking-widest">+2</button></div>'
$index = $index.Replace($oldTagBlock, $newTagBlock)

$oldActionBlock = '<div class="items-center p-6 pt-2 flex gap-4"><a target="_blank" class="flex-1" href="https://docs-now.vercel.app"><button class="whitespace-nowrap focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring disabled:pointer-events-none disabled:opacity-50 [&amp;_svg]:pointer-events-none [&amp;_svg]:size-4 [&amp;_svg]:shrink-0 px-4 py-2 w-full h-11 rounded-xl text-xs font-bold uppercase tracking-widest transition-all duration-300 flex items-center justify-center gap-2 border border-white/10 bg-white/5 hover:bg-red-600 text-white hover:border-red-500 shadow-xl hover:shadow-red-600/20"><svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="lucide lucide-globe w-4 h-4"><circle cx="12" cy="12" r="10"></circle><path d="M12 2a14.5 14.5 0 0 0 0 20 14.5 14.5 0 0 0 0-20"></path><path d="M2 12h20"></path></svg>Live Demo</button></a><a target="_blank" class="flex-1" href="#"><button class="whitespace-nowrap focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring disabled:pointer-events-none disabled:opacity-50 [&amp;_svg]:pointer-events-none [&amp;_svg]:size-4 [&amp;_svg]:shrink-0 shadow hover:bg-primary/90 px-4 py-2 w-full h-11 rounded-xl text-xs font-bold uppercase tracking-widest transition-all duration-300 flex items-center justify-center gap-2 border border-white/10 bg-white/2 text-slate-800 cursor-not-allowed border-none" disabled=""><svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="lucide lucide-code w-4 h-4"><polyline points="16 18 22 12 16 6"></polyline><polyline points="8 6 2 12 8 18"></polyline></svg>Source</button></a>'
$newActionBlock = '<div class="items-center p-6 pt-2 flex gap-4"><a target="_blank" class="flex-1" href="./projects/1"><button class="whitespace-nowrap focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring disabled:pointer-events-none disabled:opacity-50 [&amp;_svg]:pointer-events-none [&amp;_svg]:size-4 [&amp;_svg]:shrink-0 px-4 py-2 w-full h-11 rounded-xl text-xs font-bold uppercase tracking-widest transition-all duration-300 flex items-center justify-center gap-2 border border-white/10 bg-white/5 hover:bg-red-600 text-white hover:border-red-500 shadow-xl hover:shadow-red-600/20"><svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="lucide lucide-globe w-4 h-4"><circle cx="12" cy="12" r="10"></circle><path d="M12 2a14.5 14.5 0 0 0 0 20 14.5 14.5 0 0 0 0-20"></path><path d="M2 12h20"></path></svg>View Project</button></a><a target="_blank" class="flex-1" href="./projects/powerbi/powerbi.jpg"><button class="whitespace-nowrap focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring disabled:pointer-events-none disabled:opacity-50 [&amp;_svg]:pointer-events-none [&amp;_svg]:size-4 [&amp;_svg]:shrink-0 px-4 py-2 w-full h-11 rounded-xl text-xs font-bold uppercase tracking-widest transition-all duration-300 flex items-center justify-center gap-2 border border-white/10 bg-white/5 hover:bg-red-600 text-white hover:border-red-500 shadow-xl hover:shadow-red-600/20"><svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="lucide lucide-code w-4 h-4"><polyline points="16 18 22 12 16 6"></polyline><polyline points="8 6 2 12 8 18"></polyline></svg>Dashboard</button></a>'
$index = $index.Replace($oldActionBlock, $newActionBlock)
Write-Utf8NoBom -Path $indexPath -Content $index

$projectPath = ".\projects\1"
$project = [IO.File]::ReadAllText((Resolve-Path $projectPath))

$projectReplacements = [ordered]@{
  'Docs-now' = $projectTitle
  '/projects/docs-now/docs-now-landing.png' = '/projects/powerbi/powerbi.jpg'
  '/projects/docs-now/Docs-now.png' = '/projects/powerbi/powerbi.jpg'
  '/projects/docs-now/docs-now-chat.jpg' = '/projects/powerbi/powerbi.jpg'
  '/projects/docs-now/Amazon Sales Dashboard.png' = '/projects/powerbi/powerbi.jpg'
  '%2Fprojects%2Fdocs-now%2Fdocs-now-landing.png' = '%2Fprojects%2Fpowerbi%2Fpowerbi.jpg'
  '%2Fprojects%2Fdocs-now%2FDocs-now.png' = '%2Fprojects%2Fpowerbi%2Fpowerbi.jpg'
  '%2Fprojects%2Fdocs-now%2Fdocs-now-chat.jpg' = '%2Fprojects%2Fpowerbi%2Fpowerbi.jpg'
  '%2Fprojects%2Fdocs-now%2FAmazon Sales Dashboard.png' = '%2Fprojects%2Fpowerbi%2Fpowerbi.jpg'
  'An AI-powered SaaS application that enables intelligent conversations with PDF documents. Built with Next.js 15, TypeScript, and advanced AI technologies including OpenAI, LangChain, and Pinecone vector database. Features include real-time streaming responses, semantic search, secure authentication via Kinde, subscription management with Stripe, and a comprehensive dashboard for document management. The application uses tRPC for type-safe APIs, Prisma for database management, and UploadThing for seamless file uploads.' = $detailDescription
  'https://docs-now.vercel.app' = '/projects/powerbi/powerbi.jpg'
  'Live Preview' = 'View Dashboard'
  '2025-10-14' = '2026-04-02'
  'Full-stack Developer' = 'Data Analyst'
  'Implemented AI-powered chat using OpenAI GPT with streaming responses for real-time interactions. ' = 'Built an interactive Power BI dashboard to monitor sales, profit, orders, and business performance from a single executive view. '
  'Integrated vector-based semantic search using Pinecone for accurate document understanding. ' = 'Designed filters for region, ship mode, and segment to explore sales performance across multiple dimensions. '
  'Built type-safe end-to-end APIs with tRPC for enhanced developer experience. ' = 'Created monthly and quarterly trend visuals to compare revenue growth and profit patterns over time. '
  'Designed subscription system with Stripe integration supporting Free and Pro plans. ' = 'Highlighted top profitable sub-categories, category-wise sales, and return status for faster decision-making. '
  'Developed comprehensive dashboard with PDF viewer and chat history management.' = 'Used geo distribution mapping and KPI cards to deliver a clear, interactive overview of Amazon sales insights.'
  'Next.js 15' = 'Power BI'
  'TypeScript' = 'DAX'
  'Tailwind CSS' = 'Excel'
  'Shadcn UI' = 'Power Query'
  'tRPC' = 'Data Analysis'
  'Prisma' = 'Data Visualization'
  'TanStack Query' = 'Sales Analytics'
  'React Hook Form' = 'Dashboard Design'
  'Zod' = 'KPI Tracking'
  'OpenAI' = 'Business Intelligence'
  'Pinecone' = 'Geo Mapping'
  'Kinde Auth' = 'Trend Analysis'
  'UploadThing' = 'Filter Panels'
  'Stripe' = 'Reporting'
}

foreach ($entry in $projectReplacements.GetEnumerator()) {
  $project = $project.Replace($entry.Key, $entry.Value)
}

Write-Utf8NoBom -Path $projectPath -Content $project

$chunkPath = ".\_next\static\chunks\432-59e067a2408ecd5c.js"
$chunk = [IO.File]::ReadAllText((Resolve-Path $chunkPath))
$oldProjectObject = '{id:1,name:"Docs-now",description:"An AI-powered SaaS application that enables intelligent conversations with PDF documents. Built with Next.js 15, TypeScript, and advanced AI technologies including OpenAI, LangChain, and Pinecone vector database. Features include real-time streaming responses, semantic search, secure authentication via Kinde, subscription management with Stripe, and a comprehensive dashboard for document management. The application uses tRPC for type-safe APIs, Prisma for database management, and UploadThing for seamless file uploads.",tools:["Next.js 15","TypeScript","Tailwind CSS","Shadcn UI","tRPC","Prisma","TanStack Query","React Hook Form","Zod","OpenAI","Pinecone","Kinde Auth","UploadThing","Stripe"],role:"Full-stack Developer",code:"",demo:"https://docs-now.vercel.app",date:"2025-10-14",images:["/projects/docs-now/docs-now-landing.png","/projects/docs-now/Docs-now.png","/projects/docs-now/docs-now-chat.jpg"],videos:[""],highlights:["Implemented AI-powered chat using OpenAI GPT with streaming responses for real-time interactions. ","Integrated vector-based semantic search using Pinecone for accurate document understanding. ","Built type-safe end-to-end APIs with tRPC for enhanced developer experience. ","Designed subscription system with Stripe integration supporting Free and Pro plans. ","Developed comprehensive dashboard with PDF viewer and chat history management."],challenges:["Implementing efficient vector embeddings and semantic search across large PDF documents.","Managing real-time streaming responses while maintaining context accuracy.","Integrating multiple third-party services (OpenAI, Pinecone, Stripe, Kinde) seamlessly.","Optimizing database queries and state management for handling multiple concurrent chats."]}'
$newProjectObject = '{id:1,name:"Amazon Sales Dashboard",description:"An interactive Power BI dashboard built to analyze Amazon sales performance across regions, categories, ship modes, payment methods, and return trends through dynamic visuals and KPI tracking.",tools:["Power BI","DAX","Excel","Power Query","Data Analysis","Data Visualization","Sales Analytics","Dashboard Design","KPI Tracking","Business Intelligence","Geo Mapping","Trend Analysis","Filter Panels","Reporting"],role:"Data Analyst",code:"",demo:"/projects/1",date:"2026-04-02",images:["/projects/powerbi/powerbi.jpg","/projects/powerbi/powerbi.jpg","/projects/powerbi/powerbi.jpg"],videos:[""],highlights:["Built an interactive Power BI dashboard to monitor sales, profit, orders, and business performance from a single executive view. ","Designed filters for region, ship mode, and segment to explore sales performance across multiple dimensions. ","Created monthly and quarterly trend visuals to compare revenue growth and profit patterns over time. ","Highlighted top profitable sub-categories, category-wise sales, and return status for faster decision-making. ","Used geo distribution mapping and KPI cards to deliver a clear, interactive overview of Amazon sales insights."],challenges:["Cleaning inconsistent sales data from multiple dimensions before dashboard modeling.","Designing clear KPI visuals without overwhelming the dashboard layout.","Balancing category, region, and timeline filters while keeping interactions intuitive.","Structuring DAX calculations for accurate profit, return, and performance analysis."]}'
$chunk = $chunk.Replace($oldProjectObject, $newProjectObject)
Write-Utf8NoBom -Path $chunkPath -Content $chunk
