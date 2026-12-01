$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

$releaseDirectory = Join-Path $PSScriptRoot 'release'
$outputPath = Join-Path $releaseDirectory 'GamePulseApi.zip'
$stagingRoot = Join-Path ([System.IO.Path]::GetTempPath()) "GamePulseApi-$([guid]::NewGuid().ToString('N'))"
$stagingDirectory = Join-Path $stagingRoot 'GamePulseApi'
$releaseFiles = @(
    'app',
    '.env.example',
    'check_database.py',
    'IIS_DEPLOYMENT.md',
    'requirements.txt',
    'run-api.ps1',
    'setup-iis.ps1',
    'web.config'
)

foreach ($file in $releaseFiles) {
    if (-not (Test-Path -LiteralPath (Join-Path $PSScriptRoot $file))) {
        throw "Required release file is missing: $file"
    }
}

New-Item -ItemType Directory -Path $stagingDirectory -Force | Out-Null
New-Item -ItemType Directory -Path $releaseDirectory -Force | Out-Null
try {
    foreach ($file in $releaseFiles) {
        Copy-Item -LiteralPath (Join-Path $PSScriptRoot $file) -Destination $stagingDirectory -Recurse -Force
    }
    Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'RELEASE-README.md') -Destination $stagingDirectory
    Get-ChildItem -LiteralPath $stagingDirectory -Directory -Filter '__pycache__' -Recurse -Force |
        Remove-Item -Recurse -Force
    Get-ChildItem -LiteralPath $stagingDirectory -File -Filter '*.pyc' -Recurse -Force |
        Remove-Item -Force
    Compress-Archive -Path (Join-Path $stagingDirectory '*') -DestinationPath $outputPath -Force
    Write-Host "FastAPI release created: $outputPath"
}
finally {
    Remove-Item -LiteralPath $stagingRoot -Recurse -Force
}
