param(
    [string]$ExpectedModelPattern = "epix"
)

$ErrorActionPreference = "Stop"
$ProjectDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$PrgPath = Join-Path $ProjectDir "bin\EpixOcean.prg"
$BackupDir = Join-Path $ProjectDir "backups"

if (-not (Test-Path $PrgPath)) {
    throw "PRG_NOT_FOUND: $PrgPath. Run build.ps1 first."
}

function Test-GarminDeviceXml([string]$GarminRoot, [string]$Pattern) {
    $devXml = Join-Path $GarminRoot "GarminDevice.xml"
    if (-not (Test-Path $devXml)) { return $null }
    try {
        [xml]$doc = Get-Content $devXml
        $desc = $doc.Device.Model.Description
        if ($desc -and ($desc -match $Pattern)) {
            return $desc
        }
    } catch {
        Write-Warning "Cannot read $devXml : $($_.Exception.Message)"
        return $null
    }
    return $null
}

# 1. Check standard USB drives with GarminDevice.xml verification
$matchedDrives = @()
foreach ($d in Get-PSDrive -PSProvider FileSystem) {
    $garminDir = Join-Path $d.Root "GARMIN"
    $appsDir = Join-Path $garminDir "APPS"
    if (Test-Path $appsDir) {
        $model = Test-GarminDeviceXml $garminDir $ExpectedModelPattern
        if ($model) {
            $matchedDrives += [PSCustomObject]@{ Model = $model; AppsDir = $appsDir }
        }
    }
}

if ($matchedDrives.Count -gt 1) {
    $models = ($matchedDrives | ForEach-Object { $_.Model }) -join ", "
    throw ("AMBIGUOUS_DEVICES: Multiple matching Garmin devices connected: " + $models)
}

if ($matchedDrives.Count -eq 1) {
    $target = $matchedDrives[0]
    $destFile = Join-Path $target.AppsDir "EpixOcean.prg"
    if (Test-Path $destFile) {
        New-Item -ItemType Directory -Force -Path $BackupDir | Out-Null
        $stamp = Get-Date -Format "yyyyMMdd_HHmmss"
        Copy-Item $destFile (Join-Path $BackupDir ("EpixOcean_" + $stamp + ".prg")) -Force
    }
    Copy-Item $PrgPath $destFile -Force
    $destItem = Get-Item $destFile
    $sourceHash = (Get-FileHash -LiteralPath $PrgPath -Algorithm SHA256).Hash
    $copiedHash = (Get-FileHash -LiteralPath $destFile -Algorithm SHA256).Hash
    if ($sourceHash -ne $copiedHash) {
        throw "VERIFY_FAILED: the copied file differs from the build."
    }
    Write-Output ("COPIED_USB_VERIFIED: " + $target.Model + " -> " + $destFile +
        " (" + $destItem.Length + " bytes)")
    exit 0
}

# 2. Check MTP devices under This PC matching ExpectedModelPattern
$sh = New-Object -ComObject Shell.Application
$pc = $sh.NameSpace(17)
$matchedMtp = @()
foreach ($item in $pc.Items()) {
    if ($item.Name -match $ExpectedModelPattern) {
        $matchedMtp += $item
    }
}

if ($matchedMtp.Count -gt 1) {
    throw ("AMBIGUOUS_MTP_DEVICES: " + (($matchedMtp | ForEach-Object { $_.Name }) -join ", "))
}

if ($matchedMtp.Count -eq 1) {
    $dev = $matchedMtp[0]
    foreach ($storage in $dev.GetFolder.Items()) {
        $stFolder = $storage.GetFolder
        if ($null -eq $stFolder) { continue }
        $garmin = $null
        foreach ($f1 in $stFolder.Items()) {
            if ($f1.Name -ieq "GARMIN") { $garmin = $f1; break }
        }
        if ($null -eq $garmin) { continue }
        $apps = $null
        foreach ($f2 in $garmin.GetFolder.Items()) {
            if ($f2.Name -ieq "APPS") { $apps = $f2; break }
        }
        if ($null -eq $apps) { continue }

        $appsFolder = $apps.GetFolder
        $appsFolder.CopyHere($PrgPath, 16)
        Start-Sleep -Seconds 3
        foreach ($f3 in $appsFolder.Items()) {
            if ($f3.Name -ieq "EpixOcean.prg" -or $f3.Name -ieq "EpixOcean") {
                $copiedPath = $dev.Name + "\" + $storage.Name + "\GARMIN\APPS\" + $f3.Name
                Write-Output ("COPIED_MTP_PRESENT: " + $copiedPath)
                exit 0
            }
        }
        throw ("COPIED_MTP_UNVERIFIED: " + $dev.Name)
    }
}

throw "NO_MATCHING_WATCH_FOUND (pattern: $ExpectedModelPattern)"
