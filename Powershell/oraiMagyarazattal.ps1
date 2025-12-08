param (
    [switch]$help,
    [switch]$Analyse,
    [switch]$AnalyseFiles,
    [switch]$Age
)

# Ha help kapcsolót használunk, kilépünk
if ($help) { Show-Help; exit }

# 1. Feladat - Használati útmutató megjelenítése
function Show-Help {
    Write-Host "=== Log Analyzer Tool ==="
    Write-Host ""
    Write-Host "Használat:"
    Write-Host "  -help           : Ezt az üzenetet jeleníti meg"
    Write-Host "  -Analyse        : Egyetlen log fájl [ERROR] sorainak kiírása"
    Write-Host "                    Példa: .\script.ps1 -Analyse 'C:\logs\app.log'"
    Write-Host "  -AnalyseFiles   : Egy mappa összes fájljának [ERROR] sorainak kiírása"
    Write-Host "                    Példa: .\script.ps1 -AnalyseFiles 'C:\logs'"
    Write-Host "  -Age            : 30 napnál régebbi fájlok listázása"
    Write-Host "                    Példa: .\script.ps1 -Age 'C:\logs'"
}

# 2. Feladat - Egyetlen fájl ERROR sorainak elemzése
function Analyze-SingleLogFile($logFilePath) {
    # Beolvassuk a fájl tartalmát
    $logLines = Get-Content $logFilePath
    
    # Végigmegyünk minden soron
    foreach ($line in $logLines) {
        # Ellenőrizzük, hogy a sor tartalmazza-e az [ERROR] szöveget
        $containsError = $line.Contains("[ERROR]")
        
        if ($containsError) {
            # Ha igen, kiírjuk
            Write-Output $line
        }
    }
}

# 3. Feladat - Egy mappa összes fájljának ERROR sorainak elemzése
function Analyze-LogFilesInDirectory($logDirectoryPath) {
    # Lekérjük a mappa összes fájlját
    $filesInDirectory = Get-ChildItem $logDirectoryPath
    
    # Végigmegyünk minden fájlon
    foreach ($file in $filesInDirectory) {
        # Beolvassuk az aktuális fájl tartalmát
        $currentFileContent = Get-Content (Join-Path $logDirectoryPath $file.Name)
        
        # Végigmegyünk a fájl sorain
        foreach ($line in $currentFileContent) {
            # Ellenőrizzük, hogy van-e benne [ERROR]
            $hasError = $line.Contains("[ERROR]")
            
            if ($hasError) {
                # Kiírjuk az error sort (opcionálisan fájlnévvel együtt)
                Write-Output "$($file.Name): $line"
            }
        }
    }
}

# 4. Feladat - 30 napnál régebbi fájlok keresése
function Find-OldFiles($directoryPath) {
    # Lekérjük a mappa összes fájlját
    $filesInDirectory = Get-ChildItem $directoryPath
    
    # Végigmegyünk minden fájlon
    foreach ($file in $filesInDirectory) {
        # Lekérjük a fájl létrehozási idejét
        $fileCreationTime = $file.CreationTime
        
        # Lekérjük az aktuális időpontot
        $currentTime = Get-Date
        
        # Kiszámoljuk a különbséget napokban
        $ageInDays = ($currentTime - $fileCreationTime).TotalDays
        
        # Ha 30 napnál régebbi
        if ($ageInDays -gt 30) {
            $roundedAge = [math]::Round($ageInDays)
            Write-Output "$($file.Name) törlésre került (vagy kerülhetne), mert $roundedAge napos"
            
            # Ha tényleg törölni akarjuk:
            # Remove-Item $file.FullName -Force
        }
    }
}

# Kapcsolók kezelése
if ($Analyse) { 
    Analyze-SingleLogFile $args[0]
    exit 
}

if ($AnalyseFiles) { 
    Analyze-LogFilesInDirectory $args[0]
    exit 
}

if ($Age) { 
    Find-OldFiles $args[0]
    exit 
}