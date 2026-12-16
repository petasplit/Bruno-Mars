param([string]$Root = (Split-Path -Parent $MyInvocation.MyCommand.Path))
$manifest = Get-Content (Join-Path $Root 'manifest.json') -Raw | ConvertFrom-Json
foreach($archive in $manifest.archives){
  $out=Join-Path $Root $archive.name
  $stream=[IO.File]::Open($out,[IO.FileMode]::Create)
  try { foreach($part in $archive.parts){ $bytes=[IO.File]::ReadAllBytes((Join-Path (Split-Path $Root) $part.path)); $stream.Write($bytes,0,$bytes.Length) } } finally { $stream.Dispose() }
  Write-Output "$($archive.name) -> $out"
}
