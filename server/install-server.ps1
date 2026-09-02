param(
    [string]$Java = ""
)

$ErrorActionPreference = "Stop"
$serverRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$installer = Join-Path $serverRoot "server-1.20.1.jar"
if (-not (Test-Path -LiteralPath $installer)) {
    throw "Missing server-1.20.1.jar (Fabric installer)."
}

$javaCommand = if (-not [string]::IsNullOrWhiteSpace($Java)) {
    $Java
} elseif (-not [string]::IsNullOrWhiteSpace($env:INFINITE_CARD_JAVA)) {
    $env:INFINITE_CARD_JAVA
} elseif (Test-Path -LiteralPath "C:\Program Files\Java\jdk-17\bin\java.exe") {
    "C:\Program Files\Java\jdk-17\bin\java.exe"
} else {
    "java"
}

Push-Location $serverRoot
try {
    # Fabric Installer 1.1.1 doubles as the server launcher. On a clean
    # directory it installs the bundled 1.20.1/Loader setup, then starts once
    # to generate eula.txt. Do not forward installer CLI flags here: the
    # launcher forwards them to Minecraft after installation.
    & $javaCommand -jar $installer nogui
    if ($LASTEXITCODE -ne 0) {
        exit $LASTEXITCODE
    }
} finally {
    Pop-Location
}
