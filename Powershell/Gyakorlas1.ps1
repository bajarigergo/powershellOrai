param (
    [switch]$OnlyLarge
)

$mappa = $args[0]
if (Test-Path $mappa)
{
    "Van ilyen mappa"
}
else
{
    "Nincs ilyen mappa"
}

function Listazas($map){

    [double]$osszemeret = 0
    "DIC_CONTENT"
    "----------------------------------------"
    foreach($file in Get-ChildItem $map){
        
        $nev = $file.Name
        [int]$meretKB = $file.Length / 1KB
        [int]$meretMB = $file.Length / 1MB
        if($OnlyLarge)
        {
            if($file.Length -gt 1MB)
            {
                $osszemeret += $meretMB
                "$nev --$meretMB MB"
            }
        }
        else
        {
            $osszemeret += $meretKB
            "$nev --$meretKB KB"
        }
        

    }
    $mappanev = Split-Path $map -Leaf
    "$mappanev osszmeret: $osszemeret"
    
}

Listazas($mappa)