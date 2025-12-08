$nevek = Get-Content -Path nevek.txt

$nevek_aval = @()

foreach($nev in $nevek){

    $nevNagy = $nev.ToUpper()
    
    if($nevNagy -like "*A*"){
        $nevek_aval += $nevNagy
    }

}

$nevek_aval | Set-Content -Path "nevek_aval.txt"