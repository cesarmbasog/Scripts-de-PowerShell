[int]$edad = read-Host "Introduce tu edad"

if ($edad -ge 0 -and $edad -lt 18) {
    Write-Host "Eres menor de edad"
} elseif ($edad -ge 18 -and $edad -le 64) {
    Write-Host "Eres mayor de edad"
}elseif ($edad -ge 65) {
    Write-Host "Estas en edad de jubilación"
} else {
    Write-Host "edad no válida"
}
