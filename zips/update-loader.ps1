$RepoRoot = Split-Path -Parent $PSScriptRoot

foreach ($Target in @("main", "dev")) {
    $PackToml = Join-Path $RepoRoot "$Target\pack.toml"
    $ServerDir = Join-Path $PSScriptRoot "$Target\Server"

    # Skip if packwiz init hasn't created pack.toml yet
    if (-not (Test-Path $PackToml) -or -not (Test-Path $ServerDir)) { continue }

    $Content = Get-Content $PackToml -Raw
    if ($Content -match 'minecraft\s*=\s*"([^"]+)"') { $McVer = $Matches[1] }

    # --- CASE 1: FORGE ---
    if ($Content -match 'forge\s*=\s*"([^"]+)"') {
        $ForgeVer = $Matches[1]
        $JarName = "forge-$McVer-$ForgeVer-installer.jar"
        $DestJar = Join-Path $ServerDir $JarName
        $Url = "https://maven.minecraftforge.net/net/minecraftforge/forge/$McVer-$ForgeVer/$JarName"

        if (-not (Test-Path $DestJar)) {
            # Remove any outdated Forge installer jars before downloading the new version
            Get-ChildItem -Path $ServerDir -Filter "forge-*-installer.jar" | Remove-Item -Force
            Write-Host "[$Target] Downloading $JarName..." -ForegroundColor Cyan
            Invoke-WebRequest -Uri $Url -OutFile $DestJar
            Write-Host "[$Target] Downloaded $JarName" -ForegroundColor Green
        }

        # Write Forge server installer & startup batch file
        $InstallBat = @"
java -jar .\$JarName --installServer
echo. >> user_jvm_args.txt
echo -Xmx16G >> user_jvm_args.txt
echo -XX:+UseZGC >> user_jvm_args.txt
echo -javaagent:unsup.jar >> user_jvm_args.txt
echo run.bat nogui > _run-nogui.bat
"@
        Set-Content -Path (Join-Path $ServerDir "install.bat") -Value $InstallBat
    }
    # --- CASE 2: FABRIC ---
    elseif ($Content -match 'fabric\s*=\s*"([^"]+)"') {
        $FabricVer = $Matches[1]
        $MetaBase = "https://" + "meta.fabricmc.net/v2/versions"
        $LauncherInfo = Invoke-RestMethod -Uri "$MetaBase/installer"
        $InstallerVer = $LauncherInfo[0].version
        $JarName = "fabric-server-mc.$McVer-loader.$FabricVer-launcher.$InstallerVer.jar"
        $DestJar = Join-Path $ServerDir $JarName
        $Url = "$MetaBase/loader/$McVer/$FabricVer/$InstallerVer/server/jar"

        if (-not (Test-Path $DestJar)) {
            # Remove any outdated Fabric server jars before downloading the new version
            Get-ChildItem -Path $ServerDir -Filter "fabric-server-*.jar" | Remove-Item -Force
            Write-Host "[$Target] Downloading $JarName..." -ForegroundColor Cyan
            Invoke-WebRequest -Uri $Url -OutFile $DestJar
            Write-Host "[$Target] Downloaded $JarName" -ForegroundColor Green
        }

        # Fabric's universal server jar runs directly without needing an --installServer step
        $RunBat = "java -Xmx16G -XX:+UseZGC -javaagent:unsup.jar -jar $JarName nogui"
        Set-Content -Path (Join-Path $ServerDir "_run-nogui.bat") -Value $RunBat
    }
}
