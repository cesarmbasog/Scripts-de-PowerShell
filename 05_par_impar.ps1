[int]$numero = Read-Host "introduce un numero"

if ($numero % 2 -eq 0) {
    Write-Host "$numero es un numero par"
} else {
    Write-Host "$numero es un numero impar"
}