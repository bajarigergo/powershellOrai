if($args.Count -eq 0){
    "Hibás használat! gyak2c <*args>"
    exit
}
$n = 0
foreach($a in $args){

    if($a -is [int]){
        $n+=$a
    }
    <#$n+=$a#>
}

"$n"