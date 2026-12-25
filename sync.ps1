$ErrorActionPreference = "Continue"
Set-Location "d:\MyProUserDesN\016 ?????"
$git = "C:\Program Files\Git\cmd\git.exe"
Write-Host "=== ZYN-AOLD sync to GitHub ==="
& $git add -A
$status = & $git status --porcelain
if ($status) { & $git commit -m "auto-sync $(Get-Date -Format yyyy-MM-dd-HH-mm)" } else { Write-Host "No local changes." -ForegroundColor Yellow }
& $git pull --rebase origin main
if ($LASTEXITCODE -ne 0) { Write-Host "PULL/CONFLICT FAILED" -ForegroundColor Red; exit 1 }
& $git push origin main
if ($LASTEXITCODE -ne 0) { Write-Host "PUSH FAILED" -ForegroundColor Red; exit 1 }
Write-Host "DONE. URL: https://zhaoyanan-s.github.io/zyn-AOLD/" -ForegroundColor Green
