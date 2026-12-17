[int]$1 = Read-Host "Primer numero"
[int]$2 = Read-Host "Segundo numero"


Write-Host "$1 + $2 = $($1 + $2)"
Write-Host "$1 - $2 = $($1 - $2)"
Write-Host "$1 * $2 = $($1 * $2)"
Write-Host "$1 / $2 = $([math]::Round($1 / $2, 2))"
Write-Host "$1 % $2 = $($1 % $2)"
