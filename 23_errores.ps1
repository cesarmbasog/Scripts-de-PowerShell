do {

    $Texto = Read-Host "Dividendo (o 'salir')"

    if ($Texto -eq "salir") {
        break
    }

    try {

        $Dividendo = [double]$Texto

        $Divisor = [double](Read-Host "Divisor")

        if ($Divisor -eq 0) {
            throw "DIVISION_CERO"
        }

        $Resultado = $Dividendo / $Divisor

        Write-Host "Resultado: $Resultado"

    }
    catch {

        if ($_.Exception.Message -eq "DIVISION_CERO") {
            Write-Host "Error: no se puede dividir entre cero."
        }
        else {
            Write-Host "Error: lo que has escrito no es un número."
        }

    }
    finally {
        Write-Host "Fin del cálculo"
    }

} until ($Texto -eq "salir")

Write-Host "Adiós"