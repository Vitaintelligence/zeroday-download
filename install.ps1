# Downloads and verifies the immutable v4.4.0-rc.8 archive. It never runs the client.
param([string]$Destination = 'ZeroDay-Client')
$ErrorActionPreference = 'Stop'
$expected = '7924b4096adb89b40fa335ff208a56cca61a2cc0d17c9439a910489c4a3536ca'
$uri = 'https://github.com/Vitaintelligence/zeroday-download/releases/download/v4.4.0-rc.8/ZeroDay-Client.zip'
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
    Write-Host "This is v4.4.0-rc.8. Run client_package\START.bat after installing the prerequisites."
} finally {
    Remove-Item -LiteralPath $zip -Force -ErrorAction SilentlyContinue
}
