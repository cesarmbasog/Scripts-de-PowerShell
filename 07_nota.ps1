[int]$numero = Read-Host "Introduce la nota (0-10)"
if ($numero -lt 5) {
    Write-Host "Calificación: Suspenso"
} elseif ($numero -eq 5 -or $numero -eq 6) {
    Write-Host "Calificación: Aprobado"
} elseif ($numero -eq 7 -or $numero -eq 8) {
    Write-Host "Calificación: Notable"
} elseif ($numero -eq 9 -or $numero -eq 10) {
    Write-Host "Calificación: Sobresaliente"
}