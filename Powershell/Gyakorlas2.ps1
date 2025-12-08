param(
    [string]$Path
)

if($Path)
{
    if (Test-Path $Path)
    {
        Write-Host "Létezik ilyen mappa!" -ForegroundColor Green
    }
    else
    {
        Write-Host "Nem létezik a mappa!" -ForegroundColor Red
        return
    }
}
else
{
    Write-Host "Muszáj mappát megadnod!" -ForegroundColor Red
}

