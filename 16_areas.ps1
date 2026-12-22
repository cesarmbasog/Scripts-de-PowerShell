function Get-AreaRectangulo {
    param(
        [double]$Base,
        [double]$Altura
    )

    $Area = $Base * $Altura
    return $Area
}

function Get-AreaCirculo {
    param(
        [double]$Radio
    )

    $Area = [math]::PI * [math]::Pow($Radio, 2)
    return [math]::Round($Area, 2)
}

$Base = [double](Read-Host "Base del rectángulo")
$Altura = [double](Read-Host "Altura del rectángulo")

$ResultadoRectangulo = Get-AreaRectangulo -Base $Base -Altura $Altura

Write-Host "Área del rectángulo: $ResultadoRectangulo"

$Radio = [double](Read-Host "Radio del círculo")

$ResultadoCirculo = Get-AreaCirculo -Radio $Radio

Write-Host "Área del círculo: $ResultadoCirculo"