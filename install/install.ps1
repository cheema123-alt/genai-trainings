# GenAI Trainings skills installer for Windows (PowerShell)
# Run from the repository folder:  powershell -ExecutionPolicy Bypass -File install\install.ps1
$root = Split-Path -Parent $PSScriptRoot
$claude = Join-Path $env:USERPROFILE ".claude"
New-Item -ItemType Directory -Force -Path (Join-Path $claude "skills"), (Join-Path $claude "agents") | Out-Null
foreach ($s in "genai-builder", "genai-publish") {
    $dest = Join-Path $claude "skills\$s"
    if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
    Copy-Item -Recurse (Join-Path $root "skills\$s") $dest
    Write-Host "Installed skill /$s"
}
Copy-Item -Force (Join-Path $root "agents\genai-guru.md") (Join-Path $claude "agents\genai-guru.md")
Write-Host "Installed agent @genai-guru"
Write-Host "Done. Open Claude Code and type / to see /genai-builder and /genai-publish."
