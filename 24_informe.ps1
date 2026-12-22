param(
    [string]$Carpeta = $HOME,
    [int]$Cantidad = 10
)

if (-not (Test-Path $Carpeta)) {
    New-Item -Path $Carpeta -ItemType Directory
}

$Fecha = Get-Date -Format "yyyy-MM-dd"

$ArchivoCSV = "$Carpeta\procesos_$Fecha.csv"
$ArchivoTXT = "$Carpeta\resumen_$Fecha.txt"

$Procesos = Get-Process |
    Sort-Object CPU -Descending |
    Select-Object -First $Cantidad Name, Id, CPU,
    @{Name="MemoriaMB"; Expression={[math]::Round($_.WorkingSet64 / 1MB, 1)}}

$Procesos | Export-Csv -Path $ArchivoCSV -NoTypeInformation

$Total = (Get-Process | Measure-Object).Count

$Resumen = @"
Nombre del equipo: $([Environment]::MachineName)
Usuario: $env:USERNAME
Fecha: $(Get-Date)
Versión de PowerShell: $($PSVersionTable.PSVersion)
Número total de procesos: $Total
"@

$Resumen | Out-File -FilePath $ArchivoTXT

Write-Host "Informe creado:"
Write-Host $ArchivoCSV
Write-Host $ArchivoTXT