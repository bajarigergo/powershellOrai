param(
    [string]$file
)


if(-not $file){
    "Hibás használat!"
    exit
}


$max = 0
$gyoztes = ""

$szavak = (Get-Content $file -Raw).ToLower().Split() |
    Where-Object { $_ -ne "" } |
    Sort-Object -Unique


foreach($szo in $szavak){
    $db = 0
    foreach($masik in $szavak){
        if("$szo" -ne "$masik"){
            if("$masik" | Select-String -Pattern "$szo" -Quiet){
                $db += 1
            }
        }
    }

    if($db -gt $max){
        $max = $db
        $gyoztes = $szo
    }
}

"Legtöbbször: $gyoztes ($max alkalommal)"