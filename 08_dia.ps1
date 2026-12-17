[int]$numero = Read-Host "Numero del dia (1-7)"

switch ($numero) {
    1 {Write-Host "Lunes"}
    2 {Write-Host "Martes"}
    3 {Write-Host "Miercoles"}
    4 {Write-Host "Jueves"}
    5 {Write-Host "Viernes"}
    6 {Write-Host "Sabado" 
    Write-Host "¡Es fin de semana!"}
    7 {Write-Host "Domingo" 
    Write-Host "¡Es fin de semana!"}
    Default {Write-Host "No valida"}
}