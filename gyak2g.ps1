if($args.Count -ne 1){
    "Hibás használat! gyak2 <a>"
    exit
}
$n = [int]$args[0]

for ( $i = 2; $i -le $n-1; $i++){
    if($n % $i -eq 0){
        return "Nem prím a számod --> $n osztója: $i"
    }
}

"Prím a számod --> $n"
