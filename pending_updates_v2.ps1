#Requires -Version 5.1

try {
    # Initialize Windows Update session
    $Session = New-Object -ComObject Microsoft.Update.Session -ErrorAction Stop
    $Searcher = $Session.CreateUpdateSearcher()
    $Searcher.ServerSelection = 2

    Write-Host "=== PENDING WINDOWS UPDATES (NO DRIVERS) ===" `
        -ForegroundColor Yellow

    # Search for applicable software updates
    $Criteria = "IsInstalled=0 and IsHidden=0 and Type='Software'"
    $Result = $Searcher.Search($Criteria)

    # Validate search completion
    if ($Result.ResultCode -ne 2) {
        throw "Update search incomplete. Result code: $($Result.ResultCode)"
    }

    $Pending = $Result.Updates

    # Display results
    if ($Pending.Count -eq 0) {
        Write-Host "No pending Windows updates found." `
            -ForegroundColor Green
    }
    else {
        Write-Host "Pending updates: $($Pending.Count)" `
            -ForegroundColor Yellow

        $Pending | Select-Object `
            @{Name='Status'; Expression={'Pending'}},
            @{Name='KB'; Expression={
                ($_.KBArticleIDs | ForEach-Object { "KB$_" }) -join ', '
            }},
            Title |
            Format-Table -AutoSize -Wrap
    }
}
catch {
    Write-Error "Windows Update search failed. $($_.Exception.Message)"
    exit 1
}
