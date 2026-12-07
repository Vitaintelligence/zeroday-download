# Downloads and verifies the immutable v4.4.0-rc.2 archive. It never runs the client.
param([string]$Destination = 'ZeroDay-Client')
$ErrorActionPreference = 'Stop'
$expected = '485fa7c2f1ce490653b662c6b218a06afcf48743ee49cad2de61f7a47094d44a'
$uri = 'https://raw.githubusercontent.com/Vitaintelligence/zeroday-download/328af920cfca377bbd25b95471f65e39e75bc242/ZeroDay-Client.zip'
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
    Write-Host "This is v4.4.0-rc.2. Run client_package\START.bat after installing the prerequisites."
} finally {
    Remove-Item -LiteralPath $zip -Force -ErrorAction SilentlyContinue
}
