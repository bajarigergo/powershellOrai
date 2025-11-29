if($args.Count -ne 3){
    "Hibás használat! gyak2e <a> <b> <c>"
    exit
}

$a = [int]$args[0]
$b = [int]$args[1]
$c = [int]$args[2]

$gyoktenyezo = ($b*$b) - (4*$a*$c)

if($gyoktenyezo -lt 0){
    $gyoktenyezo = [math]::Sqrt($gyoktenyezo * (-1))
    $b=$b/(2*$a)
    $gyoktenyezo = $gyoktenyezo/(2*$a)
    "-$b + $gyoktenyezo i"
    "-$b - $gyoktenyezo i"

}else{
    $elso = (-$b + [math]::Sqrt($gyoktenyezo))/(2*$a)
    $masodik = (-$b - [math]::Sqrt($gyoktenyezo))/(2*$a)
}


"$gyoktenyezo"
"$elso"
"$masodik"