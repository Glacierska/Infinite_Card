param(
    [string]$Java = "",
    [string]$MinMemory = "2G",
    [string]$MaxMemory = "4G",
    [switch]$Official
)

$ErrorActionPreference = "Stop"
$serverRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$launchJar = Join-Path $serverRoot "server-1.20.1.jar"

$javaCommand = if (-not [string]::IsNullOrWhiteSpace($Java)) {
    $Java
} elseif (-not [string]::IsNullOrWhiteSpace($env:INFINITE_CARD_JAVA)) {
    $env:INFINITE_CARD_JAVA
} elseif (Test-Path -LiteralPath "C:\Program Files\Java\jdk-17\bin\java.exe") {
    "C:\Program Files\Java\jdk-17\bin\java.exe"
} else {
    "java"
}

if (-not (Test-Path -LiteralPath $launchJar)) {
    throw "Missing server-1.20.1.jar (Fabric server launcher). Run install-server.ps1 first."
}

if ($Official) {
    $modsRoot = Join-Path $serverRoot "mods"
    $publicMod = Get-ChildItem -LiteralPath $modsRoot -Filter "Infinite_Card-*.jar" -File -ErrorAction SilentlyContinue | Select-Object -First 1
    $officialMod = Get-ChildItem -LiteralPath $modsRoot -Filter "Infinite_Card_Official_Server-*.jar" -File -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($null -eq $publicMod -or $null -eq $officialMod) {
        throw "Official startup requires both Infinite_Card-<version>.jar and Infinite_Card_Official_Server-<version>.jar in server/mods."
    }
}

Push-Location $serverRoot
try {
    & $javaCommand "-Xms$MinMemory" "-Xmx$MaxMemory" -jar $launchJar nogui
    if ($LASTEXITCODE -ne 0) {
        exit $LASTEXITCODE
    }
} finally {
    Pop-Location
}
