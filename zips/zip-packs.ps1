# Auto-download unsup.jar if missing (e.g., on a fresh git clone)
if (-not (Test-Path (Join-Path $PSScriptRoot "main\Server\unsup.jar"))) {
    & (Join-Path $PSScriptRoot "update-unsup.ps1")
}

$RepoName = Split-Path -Leaf (Split-Path -Parent $PSScriptRoot)
$Targets = @("main", "dev")
$Platforms = @("CurseForge", "Prism", "Server")

foreach ($Target in $Targets) {
    $Prefix = if ($Target -eq "main") { $RepoName } else { "$RepoName-$Target" }

    foreach ($Platform in $Platforms) {
        $SourceFolder = Join-Path $PSScriptRoot "$Target\$Platform"
        $OutputZip = Join-Path $PSScriptRoot "$Target\$Prefix-$Platform.zip"

        if (Test-Path $SourceFolder) {
            if (Test-Path $OutputZip) {
                Remove-Item $OutputZip -Force
            }

            Compress-Archive -Path "$SourceFolder\*" -DestinationPath $OutputZip -CompressionLevel Optimal
            Write-Host "Built: $Target\$Prefix-$Platform.zip" -ForegroundColor Green
        }
    }
}