param (
    [string]$Dictionary,
    [switch]$OnlyLarge,
    [string]$Ext
    
    
)



function Listazas($map){

    [double]$osszemeret = 0
    "DIC_CONTENT"
    "----------------------------------------"
    foreach($file in Get-ChildItem $map){


        if ($Ext -and $file.Extension -ne $Ext)
        {
            continue
        }
        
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
    $mappanev = Split-Path (Resolve-Path $map) -Leaf
    "$mappanev osszmeret: $osszemeret"
    
}

if ($Dictionary)
{
    if (Test-Path $Dictionary)
    {
        Write-Host "Van ilyen mappa!" -ForegroundColor Green
        Listazas($Dictionary)
    
    }
    else
    {
        Write-Host "Nincs ilyen mappa!" -ForegroundColor Red
        return
    }
    
}
else
{
    "Nem adtál meg mappát!"
}


