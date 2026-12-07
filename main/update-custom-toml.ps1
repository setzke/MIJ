$CurrentFolder = Split-Path -Leaf $PSScriptRoot
$IgnoreFile = Join-Path $PSScriptRoot ".packwizignore"

if (-not (Test-Path $IgnoreFile)) {
    Write-Host "Could not find .packwizignore in $PSScriptRoot" -ForegroundColor Red
    exit
}

$Lines = Get-Content $IgnoreFile | Where-Object { $_ -match '\S' -and $_ -notmatch '^#' }

foreach ($Line in $Lines) {
    $RelPath = $Line.Trim().TrimStart('/') -replace '/', '\'
    $TargetFile = Join-Path $PSScriptRoot $RelPath
    $PwTomlFile = "$TargetFile.pw.toml"

    if ((Test-Path $TargetFile) -and (Test-Path $PwTomlFile)) {
        $NewHash = (Get-FileHash -Path $TargetFile -Algorithm SHA256).Hash.ToLower()
        $Content = Get-Content $PwTomlFile -Raw

        $Content = $Content -replace '(url\s*=\s*"[^"]*)/(main|dev)/', "`$1/$CurrentFolder/"
        $Content = $Content -replace 'hash\s*=\s*"[a-fA-F0-9]{64}"', "hash = `"$NewHash`""

        Set-Content -Path $PwTomlFile -Value $Content -NoNewline
        Write-Host "[$CurrentFolder] Updated URL & SHA256: $RelPath.pw.toml" -ForegroundColor Green
    }
}
