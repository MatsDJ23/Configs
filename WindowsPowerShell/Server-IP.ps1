# Keeps a list of server names and ssh commands
$servers = @(
    [PSCustomObject]@{ Name = "Proxmox"; 	SSH = "root@192.168.2.69" },
    [PSCustomObject]@{ Name = "MEDIASERVER";    SSH = "root@192.168.2.153" },
    [PSCustomObject]@{ Name = "Minecraft"; 	SSH = "matsdj09@192.168.2.11" },
    [PSCustomObject]@{ Name = "Nginx"; 		SSH = "matsdj09@192.168.2.150" },
    [PSCustomObject]@{ Name = "ARRSTACK"; 	SSH = "matsdj09@192.168.2.50" }
)


# Loop door elk element van de array die word geinclude met '& $serverip' als
foreach ($server in $servers) {
    "{0,-15} {1}" -f "$($server.Name):", $server.SSH
}
Write-Host ""

