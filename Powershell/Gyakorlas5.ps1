<#

Írj egy ps scriptet ami:
Beolvassa a fájlt.

Minden sort feldolgoz, és PSCustomObject-ként tárolja a dolgozó adatait (Név, Beosztás, Fizetés).

Számítsa ki a dolgozók átlagfizetését.

Készítsen egy listát azokból a dolgozókból, akik fizetése az átlag felett van.

Minden objektumot írj ki egy új fájlba fizetes_atlag_felett.txt formátumban, pl. "Név: Anna Szabó, Beosztás: Projektvezetõ, Fizetés: 700000"

A konzolra írja ki a teljes átlagfizetést és az átlag feletti dolgozók számát.

#>

$sample = Get-Content -Path sample.txt

$obj_lista = @()
$sorcount = 1
$fizetesosszeg = 0
foreach ($line in $sample)
{
    if ($sorcount -eq 1)
    {
        $sorcount++
        continue
    }
    $sor = $line.Split(",")
    $custom_object = [pscustomobject]@{
        Name = $sor[0].Trim()
        Beosztas = $sor[1].Trim()
        Fizu = [int]$sor[2].Trim()
    
    }
    $fizetesosszeg += $custom_object.Fizu
    $obj_lista += $custom_object
    $sorcount++

}
$atlag_feletti = @()
$fizetesatlag = [double]($fizetesosszeg / ($obj_lista.Count))
foreach ($dolgozo in $obj_lista){
    if ($dolgozo.Fizu -gt $fizetesatlag)
    {
        $atlag_feletti += $dolgozo
    }   
}

$output_file = "fizetes_atlag_felett.txt"

$atlag_feletti | ForEach-Object {"$($_.Name), Beosztas: $($_.Beosztas), Fizu: $($_.Fizu)"} | Set-Content -Path $output_file

Write-Host "Átlagfizetés: $fizetesatlag" -ForegroundColor Cyan
Write-Host "Atlag feletti dolgozok szama: $($atlag_feletti.Count)" -ForegroundColor Green