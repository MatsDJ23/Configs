Write-Host "Where do you want to ssh to?"

$i = 1
foreach ($server in $servers) {
    "{0}.  -  {1,-15} {2}" -f $i, "$($server.Name):", $server.SSH
    $i++
}
Write-Host ""
$choice = (Read-Host "Enter number or server name").Trim()

$selected = $null
if ($choice -match '^\d+$') {
    $index = [int]$choice - 1
    if ($index -ge 0 -and $index -lt $servers.Count) {
        $selected = $servers[$index]
    }
} else {
    $selected = $servers | Where-Object { $_.Name -eq $choice } | Select-Object -First 1
}

if ($selected) {
    ssh $selected.SSH
} else {
    Write-Warning "No matching server found for '$choice'."
}