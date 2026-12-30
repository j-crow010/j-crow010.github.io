# Copy the latest Breakline and Market Lens demo files into demos/ and scan them.
#   powershell -ExecutionPolicy Bypass -File update-demos.ps1
# Copies ONLY the single-file demos, never project source code. Reads the projects; never changes them.
$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$demos = @{
  'breakline.html'   = Join-Path $HOME 'Documents\south-bay-property-finder\demo\breakline-demo.html'
  'market-lens.html' = Join-Path $HOME 'projects\market-lens\demo\market-lens-demo.html'
}
$pattern = 'crowjaiden|@gmail\.com|C:[\\/]+Users|sk-[A-Za-z0-9]{16}|ghp_[A-Za-z0-9]{20}|\(?\d{3}\)?[ .-]\d{3}-\d{4}'
foreach ($name in $demos.Keys) {
  $src = $demos[$name]
  if (-not (Test-Path $src)) { Write-Warning "Missing: $src"; continue }
  $hits = Select-String -Path $src -Pattern $pattern -AllMatches | ForEach-Object { $_.Matches.Value } | Sort-Object -Unique
  if ($hits) { Write-Warning "$name was NOT copied. Check these first: $($hits -join ', ')"; continue }
  $dest = Join-Path $here "demos\$name"
  Copy-Item $src $dest -Force
  # Add the "back to my website" button (bottom-left) to the copy only.
  $back = '<a data-site-back href="../index.html#projects" aria-label="Back to Jaiden Crow''s website" style="position:fixed;z-index:2147483000;left:calc(14px + env(safe-area-inset-left, 0px));bottom:calc(14px + env(safe-area-inset-bottom, 0px));display:inline-flex;align-items:center;padding:9px 14px;border-radius:999px;background:#1f3a2e;color:#fff;font:600 13px/1 system-ui,sans-serif;text-decoration:none;box-shadow:0 8px 24px rgba(0,0,0,.35);border:1px solid rgba(255,255,255,.2)">&larr; Jaiden Crow</a>'
  $html = [IO.File]::ReadAllText($dest)
  $i = $html.LastIndexOf('</body>')
  $html = if ($i -ge 0) { $html.Insert($i, "$back`n") } else { $html + $back }
  [IO.File]::WriteAllText($dest, $html)
  "Copied $name"
}
