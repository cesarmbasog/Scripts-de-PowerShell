$Procesos = Get-Process |
    Sort-Object WorkingSet64 -Descending |
    Select-Object -First 5 Name, Id,
    @{Name="MemoriaMB"; Expression={[math]::Round($_.WorkingSet64 / 1MB, 1)}}

$Procesos | Format-Table -AutoSize

$Total = (Get-Process | Measure-Object).Count

Write-Host "Procesos en ejecución: $Total"