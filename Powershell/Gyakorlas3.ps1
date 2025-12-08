<#
Feladat: 
Fájllista mentése és visszaolvasása Leírás: Írj egy PowerShell szkriptet, ami a következõket csinálja: 
-Bekéri a felhasználótól egy mappa elérési útját. 
-Listázza a mappa összes fájlját és méretét (KB-ban). 
-Létrehoz egy objektumlistát, ahol minden objektum tartalmazza: 
    --Fájl neve 
    --Fájl mérete KB-ban 
    --Fájl kiterjesztése 
-Ezt az objektumlistát CSV fájlba menti a felhasználó által megadott útvonalra. 
-Ezután a szkript beolvassa a CSV-t, és megjeleníti a fájlok nevét és méretét a konzolon.
-Extra: Ha van olyan fájl, ami nagyobb, mint 1 MB, azt pirossal írja ki a konzolra.
#>

param(
    [string]$Path,
    [string]$CSVpath
)

function Process($Dic){

    $File_List = @()  #Ez lesz az objektumlista
    

   

    $files = Get-ChildItem -Path $Path -File -Recurse #Rekurzívan bejárom a mappát

    foreach ($file in $files){
        
        "Name: {0} -- Size: {1}" -f $file.Name, [math]::Round($file.Length/1KB, 2)

        if($CSVpath)
        {
            $my_obj = [pscustomobject]@{
                Name = $file.Name
                Size = [math]::Round($file.Length/1KB, 2)
                Ext = $file.Extension
            }
            $File_List += $my_obj
            
        }
    }
    if ($CSVpath -and (Test-Path $CSVpath))
    {
        Write-Host "`nA CSV file with this name already exists!" -ForegroundColor Red
    }

    if ($CSVpath -and (-not (Test-Path $CSVpath)))
    {
        $File_List | Export-Csv -Path $CSVpath -NoTypeInformation -Encoding UTF8
        Write-Host "Files saved in CSV: $CSVpath" -ForegroundColor Green
    }
    
    



}

function CSV_read($path)
{
    if (Test-Path $path)
    {
        Write-Host "READING FROM: $path`n---------------------------`n" -ForegroundColor Green

        foreach ($line in (Import-Csv -Path $path))
        {
            $sizeKB = [double]($line.Size -replace ",",".")
            if($sizeKB -gt 1024)
            {
                Write-Host ("{0} - {1}KB - {2}" -f $line.Name, $line.Size, $line.Ext) -ForegroundColor Red
            }
            else
            {
                Write-Host ("{0} - {1}KB - {2}" -f $line.Name, $line.Size, $line.Ext) -ForegroundColor Cyan
            }
            
                
            
            
        }
    }
    else
    {
        Write-Host "$path : Doesn't exits!" -ForegroundColor Red
    }

}

if($Path)
{
    if (Test-Path $Path -PathType Container)
    {
        Write-Host "Dictionary found!" -ForegroundColor Green
        Process($Path)
        CSV_read($CSVpath)
    }
    else
    {
        Write-Error "[ERROR]Invalid path or param `n is not a Dictionary!"
        return
    }
}
else
{
    Write-Error "[ERROR]Must have a path parameter!" 
}