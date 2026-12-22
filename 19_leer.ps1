$Nombres = @(
    "Ana"
    "Bruno"
    "Alicia"
    "Carlos"
    "Andrés"
)

Set-Content -Path "nombres.txt" -Value $Nombres

$Contenido = Get-Content "nombres.txt"

$Contador = 1

foreach ($Nombre in $Contenido) {
    Write-Host "$Contador : $Nombre"
    $Contador++
}

Write-Host "El archivo tiene $($Contenido.Count) líneas"

$EmpiezanA = $Contenido | Where-Object { $_ -like "A*" }

Write-Host "Nombres que empiezan por A: $($EmpiezanA.Count)"