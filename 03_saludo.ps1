$nombre = Read-Host "¿Como te llamas?"
$ciudad = Read-Host "¿De que ciudad eres?"

Write-Host "Hola, $nombre de $ciudad. ¡Bienvenido!"
Write-Host "Tu nombre tiene "$nombre.length "letras"
Write-Host "En mayusculas:" $nombre.ToUpper()