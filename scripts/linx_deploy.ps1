# Deploy sidecar changes from our fork (linx-main) into the installed StarNet app.
# Backs up every installed file it replaces. Only runtime JS under sidecar/ and shared/ is copied;
# anything else changed (frontend, src-tauri) is reported, not copied, because it needs a real build.
param(
  [string]$Repo = 'C:\Users\manni\agent-brain\starnet-source',
  [string]$App = 'C:\Users\manni\AppData\Local\StarNet',
  [string]$Base = '9e6b45c9d',
  [string]$Branch = 'linx-main'
)
$ErrorActionPreference = 'Stop'
$env:GIT_CONFIG_COUNT = '0'
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$backup = "C:\Users\manni\agent-brain\starnet-backups\$stamp"
$files = git -C $Repo diff --name-only "$Base..$Branch"
$copied = 0
foreach ($f in $files) {
  $rel = $f -replace '/', '\'
  if ($f -notmatch '^(sidecar|shared)/') { Write-Output "SKIP (needs build or not runtime): $f"; continue }
  $src = Join-Path $Repo $rel
  $dst = Join-Path $App $rel
  if (Test-Path $dst) {
    $bk = Join-Path $backup $rel
    New-Item -ItemType Directory -Force -Path (Split-Path $bk) | Out-Null
    Copy-Item $dst $bk -Force
  }
  New-Item -ItemType Directory -Force -Path (Split-Path $dst) | Out-Null
  Copy-Item $src $dst -Force
  $want = (git -C $Repo rev-parse "${Branch}:$f").Trim()
  $got = (git hash-object $dst).Trim()
  if ($want -ne $got) { throw "HASH MISMATCH after copy: $f" }
  & "$App\node.exe" --check $dst
  if ($LASTEXITCODE -ne 0) { throw "SYNTAX CHECK FAILED: $f" }
  Write-Output "DEPLOYED: $f ($got)"
  $copied++
}
Write-Output "BACKUP=$backup"
Write-Output "COPIED=$copied"
