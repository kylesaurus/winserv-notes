$Session = New-Object -ComObject Microsoft.Update.Session
$Searcher = $Session.CreateUpdateSearcher()
$Searcher.ServerSelection = 2 # 2 = Windows Update service only

Write-Host "=== PENDING WINDOWS UPDATES (NO DRIVERS) ===" -ForegroundColor Yellow
$Pending = $Searcher.Search("IsInstalled=0 and IsHidden=0 and Type='Software'").Updates
if ($Pending.Count -eq 0) {
    Write-Host "No pending Windows updates found.`n" -ForegroundColor Green
} else {
    $Pending | Select-Object @{Name="Status";Expression={"Pending"}}, @{Name="Date";Expression={"N/A"}}, Title | Format-Table -AutoSize
}

Write-Host "=== INSTALLED WINDOWS UPDATE HISTORY (NO DRIVERS) ===" -ForegroundColor Cyan
$Count = $Searcher.GetTotalHistoryCount()
$Searcher.QueryHistory(0, $Count) | Where-Object { 
    $_.Operation -eq 1 -and 
    $_.ResultCode -eq 2 -and 
    $_.Title -notmatch "Driver|Intel|Realtek|NVIDIA|AMD|Hewlett-Packard|HP Inc\.|Dell|Lenovo|Logitech"
} | Select-Object @{Name="Status";Expression={"Installed"}}, Date, Title | Format-Table -AutoSize
