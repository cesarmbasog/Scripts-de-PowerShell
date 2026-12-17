$password = Read-Host "Introduce una contraseña"

[bool]$valida = $true

if ($password.Length -lt 8) {
    Write-Host "- Debe tener al menos 8 caracteres" -ForegroundColor Green
    $valida = $false
}

if (-not ($password -match "\d")) {
    Write-Host "- Le falta al menos un numero" -ForegroundColor Green
    $valida = $false
}

if (-not ($password -cmatch "[A-Z]")) {
    Write-Host "- Le falta al menos una mayuscula" -ForegroundColor Green
    $valida = $false
}

if ($valida) {
    Write-Host "Contraseña válida" -ForegroundColor Green
}