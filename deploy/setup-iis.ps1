# One time, as administrator: adds one app pool and one site bound to 127.0.0.1.
# It does not change any existing site. Undo: Remove-Website qrhtml; Remove-WebAppPool qrhtml
param(
    [string]$Root = 'E:\Projects\qrhtml',
    [int]$Port = 3020,
    [string]$Name = 'qrhtml'
)
$ErrorActionPreference = 'Stop'
Import-Module WebAdministration

if (Test-Path "IIS:\Sites\$Name") { "site $Name already exists"; return }
if (-not (Test-Path "IIS:\AppPools\$Name")) {
    New-WebAppPool -Name $Name | Out-Null
    Set-ItemProperty "IIS:\AppPools\$Name" -Name managedRuntimeVersion -Value ''   # static files only
}
New-Website -Name $Name -PhysicalPath (Join-Path $Root 'www') -ApplicationPool $Name -IPAddress 127.0.0.1 -Port $Port | Out-Null
Start-Website -Name $Name
"site $Name serves $Root\www on 127.0.0.1:$Port"
