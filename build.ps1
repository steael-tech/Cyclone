param(
    [string]$Device = ""
)

$ErrorActionPreference = "Stop"
$ProjectDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$KeyPath = Join-Path $ProjectDir "developer_key.der"
$JunglePath = Join-Path $ProjectDir "monkey.jungle"
$ManifestPath = Join-Path $ProjectDir "manifest.xml"
$OutPath = Join-Path $ProjectDir "bin\Cyclone.prg"

[xml]$manifest = Get-Content $ManifestPath -Encoding UTF8
$supported = @($manifest.SelectNodes("//*[local-name()='product']") | ForEach-Object {
    $_.GetAttribute("id")
})
if (-not $Device) {
    if ($supported.Count -eq 0) {
        throw "No target product found in manifest.xml and -Device was not specified."
    }
    $Device = $supported[0]
}
if ($supported -notcontains $Device) {
    throw "Device $Device is not listed in manifest.xml."
}

$ConnectIqDir = Join-Path $env:APPDATA "Garmin\ConnectIQ"
$CurrentSdkCfg = Join-Path $ConnectIqDir "current-sdk.cfg"
$SdkPath = ""
if (Test-Path $CurrentSdkCfg) {
    $SdkPath = (Get-Content $CurrentSdkCfg -Raw).Trim()
}
if (-not $SdkPath -or -not (Test-Path $SdkPath)) {
    throw "Active Connect IQ SDK not found. Check $CurrentSdkCfg in Garmin SDK Manager."
}

$MonkeyC = Join-Path $SdkPath "bin\monkeyc.bat"
if (-not (Test-Path $MonkeyC)) {
    throw "monkeyc.bat not found at $MonkeyC"
}

if (-not (Test-Path $KeyPath)) {
    throw "Developer signing key not found at $KeyPath"
}

New-Item -ItemType Directory -Force -Path (Join-Path $ProjectDir "bin") | Out-Null

Write-Host "Using SDK: $SdkPath"
Write-Host "Compiling Cyclone.prg for $Device..."

& $MonkeyC -d $Device -f $JunglePath -o $OutPath -y $KeyPath -w -r

if ($LASTEXITCODE -ne 0) {
    throw "monkeyc failed with exit code $LASTEXITCODE"
}

$Size = (Get-Item $OutPath).Length
Write-Host "SUCCESS: $OutPath ($Size bytes)"
