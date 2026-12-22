$Nombre = Read-Host "Nombre del servicio"

$Servicio = Get-Service -Name $Nombre -ErrorAction SilentlyContinue

if ($null -ne $Servicio) {

    Write-Host "Servicio: $($Servicio.DisplayName)"

    if ($Servicio.Status -eq "Running") {
        Write-Host "Estado: EN MARCHA" -ForegroundColor Green
    }
    else {
        Write-Host "Estado: PARADO" -ForegroundColor Red
    }

}
else {
    Write-Host "El servicio no existe"
}

$EnMarcha = (Get-Service | Where-Object {$_.Status -eq "Running"}).Count

$Parados = (Get-Service | Where-Object {$_.Status -eq "Stopped"}).Count

Write-Host "Servicios en marcha: $EnMarcha"
Write-Host "Servicios parados: $Parados"