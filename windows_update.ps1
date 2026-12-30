[Windows Update]

# Install Get-WindowsUpdate module
Set-ExecutionPolicy RemoteSigned
Install-Module -Name PSWindowsUpdate -Force
Import-Module PSWindowsUpdate

Get-WindowsUpdate
Get-WUHistory | Select-Object Date, KB, Title, Result
