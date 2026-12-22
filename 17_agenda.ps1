$Agenda = @{
    "Ana" = "611223344"
    "Jorge" = "644556677"
    "Luis" = "655667788"
    "Marta" = "677889900"
}

Write-Host "--- AGENDA ---"

foreach ($Nombre in $Agenda.Keys) {
    Write-Host "$Nombre : $($Agenda[$Nombre])"
}

$Buscar = Read-Host "Buscar contacto"

if ($Agenda.ContainsKey($Buscar)) {
    Write-Host "$Buscar : $($Agenda[$Buscar])"
}
else {
    Write-Host "$Buscar no está en la agenda"

    $Telefono = Read-Host "Teléfono de $Buscar"

    $Agenda[$Buscar] = $Telefono

    Write-Host "Contacto añadido."
}

Write-Host "La agenda tiene $($Agenda.Count) contactos."