if($args.Count -ne 1){
    "Hibás használat! gyak2 <a>"
    exit
}
$n = [int]$args[0]
$fact = 1
for ( $i = 1; $i -le $n; $i++){
    $fact *= $i
}
"$fact"