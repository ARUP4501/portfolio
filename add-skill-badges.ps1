$path = Resolve-Path ".\_next\static\chunks\app\page-3028af9e69298fba.js"
$content = [IO.File]::ReadAllText($path)

$start = $content.IndexOf('let d=e=>{let{skill:t}=e,s=i(t),r=n(t);return')
$xIndex = $content.IndexOf('x=function(){let e=r.slice', $start)

if ($start -lt 0 -or $xIndex -lt 0) {
  throw 'Skill card renderer not found.'
}

$replacement = @'
let u=e=>{switch(e.toLowerCase()){case"html":return"H5";case"css":return"C3";case"java":return"JV";case"python":return"PY";case"pandas":return"PD";case"numpy":return"NP";case"sql":return"SQL";case"excel":return"XL";case"power bi":return"BI";case"tableau":return"TB";case"data analysis":return"DA";case"machine learning":return"ML";case"statistics":return"ST";case"data visualization":return"DV";case"scikit-learn":return"SK";default:return e.slice(0,2).toUpperCase()}},d=e=>{let{skill:t}=e,s=n(t),r=u(t);return(0,a.jsx)("div",{className:"mx-4 my-4 group",children:(0,a.jsxs)("div",{className:"relative px-8 py-6 rounded-2xl border border-white/5 bg-white/[0.02] backdrop-blur-3xl transition-all duration-500 hover:border-red-500/30 hover:bg-white/[0.05] flex items-center gap-4 shadow-xl",children:[(0,a.jsx)("div",{className:"w-14 h-14 rounded-2xl border border-white/10 flex items-center justify-center text-sm font-black tracking-[0.18em] uppercase transition-all duration-500 group-hover:scale-110 group-hover:shadow-[0_0_18px_var(--badge-color)]",style:{background:"linear-gradient(135deg, rgba(239,68,68,0.22), rgba(15,23,42,0.95))",color:s,"--badge-color":s},children:r}),(0,a.jsxs)("div",{className:"flex flex-col",children:[(0,a.jsx)("span",{className:"text-sm font-bold text-white tracking-wide uppercase group-hover:text-red-500 transition-colors",children:t}),(0,a.jsx)("span",{className:"text-[10px] text-slate-500 font-medium uppercase tracking-tighter",children:"Technology"})]}),(0,a.jsx)("div",{className:"absolute inset-0 opacity-0 group-hover:opacity-10 rounded-2xl transition-opacity duration-500 pointer-events-none blur-xl",style:{backgroundColor:s}})]})})},
'@

$content = $content.Substring(0, $start) + $replacement + $content.Substring($xIndex)
[IO.File]::WriteAllText($path, $content, [Text.UTF8Encoding]::new($false))
