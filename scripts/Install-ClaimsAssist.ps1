[CmdletBinding()]
param(
    [switch]$SkipBuild
)

$ErrorActionPreference = 'Stop'
$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
Push-Location $repoRoot
try {
    npm ci
    if ($LASTEXITCODE -ne 0) {
        throw "Claims Assist dependency installation failed with exit code $LASTEXITCODE."
    }
    if (-not $SkipBuild) {
        npm run build
        if ($LASTEXITCODE -ne 0) {
            throw "Claims Assist build failed with exit code $LASTEXITCODE."
        }
    }
}
finally {
    Pop-Location
}
