$Equipos = @(
    "127.0.0.1"
    "192.168.1.1"
    "8.8.8.8"
    "192.168.1.250"
)

$Contador = 0

Write-Host "Comprobando $($Equipos.Count) equipos..."

foreach ($IP in $Equipos) {

    if (Test-Connection -ComputerName $IP -Count 1 -Quiet) {
        Write-Host "$IP responde" -ForegroundColor Green
        $Contador++
    }
    else {
        Write-Host "$IP no responde" -ForegroundColor Red
    }
}

Write-Host "Han respondido $Contador de $($Equipos.Count) equipos"