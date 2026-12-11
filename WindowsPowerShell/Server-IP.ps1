# 1. Maak een array van objecten met Hostname en IP
$servers = @(
    [PSCustomObject]@{ Name = "Proxmox"; 	SSH = "root@192.168.2.69" },
    [PSCustomObject]@{ Name = "MEDIASERVER";    SSH = "root@192.168.2.153" },
    [PSCustomObject]@{ Name = "Minecraft"; 	SSH = "matsdj09@192.168.2.11" },
    [PSCustomObject]@{ Name = "Nginx"; 		SSH = "matsdj09@192.168.2.150" },
    [PSCustomObject]@{ Name = "ARRSTACK"; 	SSH = "matsdj09@192.168.2.50" }
)

# 2. Loop door elk element met foreach en print de gegevens
foreach ($server in $servers) {
    "{0,-15} {1}" -f "$($server.Name):", $server.SSH
}

Write-Host ""