if($args.Count -ne 1){
    "Hibás használat! gyak2 <a>"
    exit
}
$n = [int]$args[0]
$sum = 0
for ( $i = 1; $i -le $n; $i++){
    $sum += $i
}
"$sum"

<#Ez a komment#>