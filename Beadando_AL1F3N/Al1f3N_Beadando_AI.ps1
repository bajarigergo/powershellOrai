param(
    [Parameter(Mandatory=$true)]
    [string]$FajlNev
)

# Ellenőrzés, hogy létezik-e a fájl
if (-not (Test-Path $FajlNev)) {
    Write-Error "A megadott fájl nem található: $FajlNev"
    exit 1
}

# Fájl beolvasása és szavak kinyerése
$tartalom = Get-Content -Path $FajlNev -Raw -Encoding UTF8

# Szavak szétválasztása (alfanumerikus karakterek és magyar ékezetes betűk)
$szavak = $tartalom -split '\W+' | Where-Object { $_ -ne '' } | 
    ForEach-Object { $_.ToLower() } | Select-Object -Unique

Write-Host "Összesen $($szavak.Count) egyedi szó található a fájlban."
Write-Host "Elemzés folyamatban..." -ForegroundColor Yellow

# Hashtable létrehozása a találatok tárolására
$szamlalo = @{}

foreach ($szo in $szavak) {
    $szamlalo[$szo] = 0
}

# Minden szó ellenőrzése minden más szóban
$osszesSzo = $szavak.Count
$aktualis = 0

foreach ($keresetSzo in $szavak) {
    $aktualis++
    
    # Haladás kijelzése minden 100. szónál
    if ($aktualis % 100 -eq 0) {
        Write-Progress -Activity "Szavak elemzése" -Status "$aktualis / $osszesSzo" -PercentComplete (($aktualis / $osszesSzo) * 100)
    }
    
    foreach ($celSzo in $szavak) {
        # Ne számoljuk, ha ugyanaz a szó
        if ($keresetSzo -eq $celSzo) {
            continue
        }
        
        # Ellenőrzés, hogy a keresett szó benne van-e a célszóban
        if ($celSzo -like "*$keresetSzo*") {
            $szamlalo[$keresetSzo]++
        }
    }
}

Write-Progress -Activity "Szavak elemzése" -Completed

# A legtöbb előfordulással rendelkező szó megkeresése
$maxSzo = $null
$maxErtek = 0

foreach ($szo in $szamlalo.Keys) {
    if ($szamlalo[$szo] -gt $maxErtek) {
        $maxErtek = $szamlalo[$szo]
        $maxSzo = $szo
    }
}

# Eredmény kiírása
Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "EREDMÉNY" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

if ($maxErtek -gt 0) {
    Write-Host "`nA legtöbb szóban részszóként előforduló szó:" -ForegroundColor Green
    Write-Host "  Szó: '$maxSzo'" -ForegroundColor Yellow
    Write-Host "  Előfordulások száma: $maxErtek" -ForegroundColor Yellow
    
    # Példák megjelenítése (max 10)
    Write-Host "`nPéldák, ahol ez a szó szerepel:" -ForegroundColor Green
    $peldak = $szavak | Where-Object { $_ -ne $maxSzo -and $_ -like "*$maxSzo*" } | Select-Object -First 10
    foreach ($pelda in $peldak) {
        $kiemelt = $pelda -replace "($maxSzo)", '[$1]'
        Write-Host "  - $kiemelt"
    }
    
    if ($maxErtek -gt 10) {
        Write-Host "  ... és még $($maxErtek - 10) további szó" -ForegroundColor Gray
    }
} else {
    Write-Host "`nNincs olyan szó, amely más szavakban részszóként szerepelne." -ForegroundColor Yellow
}

Write-Host "`n========================================`n" -ForegroundColor Cyan