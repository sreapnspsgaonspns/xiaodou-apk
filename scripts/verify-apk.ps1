# Verify the Xiaodou APK published by this repository (Windows PowerShell).
#
# Usage:
#   .\scripts\verify-apk.ps1 [path-to-apk]
#
# Defaults track the latest published release (see README "Quick facts").
# Maintainers publishing a new version must update the expected values
# below in the same commit as README.md and checksums.txt. To verify an
# older release without editing the script, override via environment:
#   $env:EXPECTED_SHA256 = "..."; $env:EXPECTED_SIZE = 123
#   .\scripts\verify-apk.ps1 .\old.apk
param(
    [string]$ApkPath = "xiaodou_16.4.0_com.larus.doubaom.apk"
)

$ErrorActionPreference = "Stop"

$ExpectedName        = if ($env:EXPECTED_NAME)        { $env:EXPECTED_NAME }        else { "xiaodou_16.4.0_com.larus.doubaom.apk" }
$ExpectedSha256      = if ($env:EXPECTED_SHA256)      { $env:EXPECTED_SHA256 }      else { "ef0d2aae524fed050bd6426ceb3e4e0cbe70ac49c9302106492c84472a2771e1" }
$ExpectedSize        = if ($env:EXPECTED_SIZE)        { [long]$env:EXPECTED_SIZE }  else { 465583182 }
$ExpectedCertSha256  = if ($env:EXPECTED_CERT_SHA256) { $env:EXPECTED_CERT_SHA256 } else { "ff04b47ec9dd20b79f758af67a184926db00ac55cfd2a01e03fba9a1dca9de2a" }

function Fail($msg) { Write-Host "FAIL: $msg" -ForegroundColor Red; exit 1 }
function Ok($msg)   { Write-Host "OK: $msg" }

if (-not (Test-Path -LiteralPath $ApkPath)) { Fail "file not found: $ApkPath" }

$base = Split-Path -Leaf $ApkPath
if ($base -ne $ExpectedName) {
    Write-Host "WARN: filename is '$base', expected '$ExpectedName' (renamed downloads are fine if the hash matches)"
}

# --- size -------------------------------------------------------------------
$size = (Get-Item -LiteralPath $ApkPath).Length
if ($size -ne $ExpectedSize) { Fail "size mismatch: got $size bytes, expected $ExpectedSize bytes - do not install, re-download" }
Ok "size is $size bytes"

# --- SHA-256 ----------------------------------------------------------------
$actualHash = (Get-FileHash -LiteralPath $ApkPath -Algorithm SHA256).Hash.ToLowerInvariant()
if ($actualHash -ne $ExpectedSha256.ToLowerInvariant()) {
    Fail "SHA-256 mismatch: got $actualHash, expected $ExpectedSha256 - do not install, re-download"
}
Ok "SHA-256 matches ($actualHash)"

# --- APK structure: ZIP with manifest + dex -----------------------------------
try {
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $zip = [System.IO.Compression.ZipFile]::OpenRead((Resolve-Path -LiteralPath $ApkPath).Path)
    $names = $zip.Entries | ForEach-Object { $_.FullName }
    $zip.Dispose()
    if ($names -notcontains "AndroidManifest.xml") { Fail "AndroidManifest.xml not found inside APK" }
    if ($names -notcontains "classes.dex")         { Fail "classes.dex not found inside APK" }
    Ok "APK structure looks valid (AndroidManifest.xml + classes.dex present)"
} catch {
    if ($_.Exception.Message -like "FAIL:*") { throw }
    Write-Host "WARN: could not inspect ZIP entries ($($_.Exception.Message)) - SHA-256 above is the gate"
}

# --- signer certificate (optional, needs apksigner) -------------------------
$apksigner = Get-Command apksigner -ErrorAction SilentlyContinue
if ($apksigner -and $ExpectedCertSha256) {
    $certOut = & apksigner verify --print-certs $ApkPath 2>&1
    if ($LASTEXITCODE -ne 0) { Fail "apksigner verify failed" }
    $line = ($certOut | Select-String -Pattern "SHA-256 digest" | Select-Object -First 1).Line
    if ($line) {
        $certHash = ($line -split "\s+")[-1] -replace ":", ""
        $expectedCert = $ExpectedCertSha256 -replace ":", ""
        if ($certHash.ToLowerInvariant() -ne $expectedCert.ToLowerInvariant()) {
            Fail "signer certificate SHA-256 mismatch: got $certHash, expected $ExpectedCertSha256"
        }
        Ok "signer certificate SHA-256 matches"
    } else {
        Write-Host "WARN: apksigner ran but no certificate digest line was found - check manually: apksigner verify --print-certs $ApkPath"
    }
} else {
    Write-Host "SKIP: apksigner not found - signer fingerprint checked at publish time (see README); install Android SDK build-tools to check it here"
}

Write-Host "PASS: $ApkPath is the expected published file ($ExpectedName, $ExpectedSize bytes)."
