$CurrentFolder = Split-Path -Leaf $PSScriptRoot
$RepoName = Split-Path -Leaf (Split-Path -Parent $PSScriptRoot)
$PwTomlFiles = Get-ChildItem -Path $PSScriptRoot -Recurse -Filter "*.pw.toml"

foreach ($PwToml in $PwTomlFiles) {
    $Content = Get-Content $PwToml.FullName -Raw

    if ($Content -match 'url\s*=\s*"https?://(?:setzke\.github\.io|raw\.githubusercontent\.com/setzke)/') {
        $Updated = $Content -replace '(url\s*=\s*"https?://(?:setzke\.github\.io|raw\.githubusercontent\.com/setzke)/)[^/]+(?:/(?:main|dev))?/', "`$1$RepoName/$CurrentFolder/"

        if ($Updated -match 'filename\s*=\s*"([^"]+)"') {
            $RawFile = Join-Path $PwToml.DirectoryName $Matches[1]
            if (Test-Path $RawFile) {
                $NewHash = (Get-FileHash -Path $RawFile -Algorithm SHA256).Hash.ToLower()
                $Updated = $Updated -replace 'hash\s*=\s*"[a-fA-F0-9]{64}"', "hash = `"$NewHash`""
            }
        }

        if ($Updated -ne $Content) {
            Set-Content -Path $PwToml.FullName -Value $Updated -NoNewline
            $RelPath = $PwToml.FullName.Substring($PSScriptRoot.Length + 1)
            Write-Host "[$CurrentFolder] Updated URL & SHA256: $RelPath" -ForegroundColor Green
        }
    }
}
