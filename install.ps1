# Downloads and verifies the immutable v4.4.0-rc.10 archive. It never runs the client.
param([string]$Destination = 'ZeroDay-Client')
$ErrorActionPreference = 'Stop'
$expected = '728b38eeb512d1d02eeaf28f4c72c93e897381520aafa912fb23e36dad742f3a'
$uri = 'https://github.com/Vitaintelligence/zeroday-download/releases/download/v4.4.0-rc.10/ZeroDay-Client.zip'
$target = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Destination)
if (Test-Path -LiteralPath $target) {
    throw "Destination already exists: $target. Choose a new folder with -Destination."
}
$zip = Join-Path ([IO.Path]::GetTempPath()) ("ZeroDay-" + [Guid]::NewGuid().ToString("N") + ".zip")
try {
    Invoke-WebRequest -Uri $uri -OutFile $zip -UseBasicParsing
    if ((Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash -ne $expected) {
        throw "ZeroDay ZIP checksum did not match. Nothing was installed."
    }
    New-Item -Path $target -ItemType Directory -ErrorAction Stop | Out-Null
    Expand-Archive -LiteralPath $zip -DestinationPath $target
    Write-Host "Verified files extracted to: $target"
    Write-Host "This is v4.4.0-rc.10. Run client_package\START.bat after installing the prerequisites."
} finally {
    Remove-Item -LiteralPath $zip -Force -ErrorAction SilentlyContinue
}
