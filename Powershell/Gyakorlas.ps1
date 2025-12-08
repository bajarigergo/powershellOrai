$file = [string]$args[0]
if ($args.Count -lt 1)
{
    "Nincs megadott paraméterfile!"
    exit
}
if (-not (Test-Path $file))
{
    "Nem létezik a paraméterfile!"
    exit   
}
else
{
    
    $sorcounter = [int]1
    foreach($line in Get-Content $file)
    {
        if ($line -ne "")
        {
            
            if ($sorcounter % 2 -eq 0)
            {
                $parosszamosszeg = [int]0

                foreach($szam in $line.Split(","))
                {
                    if ([int]$szam % 2 -eq 0)
                    {
                        $parosszamosszeg += [int]$szam
                    }
                }

                "$sorcounter. sor: páros összeg: $parosszamosszeg"
            }
            else
            {
                $paratlanszamosszeg = [int]0
                foreach ($szam in $line.Split(","))
                {
                    if ([int]$szam % 2 -eq 1)
                    {
                        $paratlanszamosszeg += [int]$szam
                    }
                }
                "$sorcounter. sor páratlan számok összege: $paratlanszamosszeg"
            }
        }
        else
        {
            "Ez a sor üres!"
        }
        $sorcounter++

    }
}
