if ($env:OS -eq "Windows_NT") {
    $Carpeta = "C:\PracticasPS"
}
else {
    $Carpeta = "$HOME/PracticasPS"
}

if (-not (Test-Path $Carpeta)) {
    New-Item -Path $Carpeta -ItemType Directory
    Write-Host "Carpeta creada"
}
else {
    Write-Host "La carpeta ya existe"
}

$Archivo = "$Carpeta/registro.txt"

$Fecha = Get-Date -Format "dd/MM/yyyy HH:mm:ss"

Add-Content -Path $Archivo -Value "$Fecha - Usuario: $env:USERNAME"

Write-Host "Línea añadida al registro"

Write-Host "--- Contenido de registro.txt ---"

Get-Content $Archivo