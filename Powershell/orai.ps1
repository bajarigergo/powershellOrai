#1 feladat -help
param (
    [switch]$help,
    [switch]$Analyse,
    [switch]$AnalyseFiles,
    [switch]$Age
    )

if ($help) { Show-Help; exit }
function Show-Help {
    "fasza a kód"
}
#2. feladat minden "[ERROR] kezdetű sort írja ki egy fileból"
function AnaliseLogs($Logs){
$file=Get-Content "$Logs"
foreach ($item in $file){
$valami=$item.Contains("[ERROR]")
    if ($valami)
    {
        echo $item
    }
}
}

if ($Analyse) { AnaliseLogs $args[0]; exit }
#3. ugyan az mint a 2. csak egy egész mappában"
function AnaliseLogFiles($LogF){
$files=Get-ChildItem "$LogF"
foreach ($file in $files){
$filexdd=Get-Content "$Logf/$file"
foreach ($item in $filexdd){
$xdxd=$item.Contains("[ERROR]")
    if ($xdxd)
    {
        $item
    }
}
}
}
if ($AnalyseFiles) { AnaliseLogFiles $args[0]; exit }
#4. törölje ki az összes filet ami 30 napnál idősebb
function AnaliseAge($Logs){
$files=Get-ChildItem "$Logs"
foreach ($item in $files){
    $ct= ($item.CreationTime)
    $time= Get-Date
    if (( $time - $ct).Totaldays -gt 30)
    {
     echo "$item törlésre került, mert $([math]::Round(($time - $ct).TotalDays)) napos (nem)"
    }
}
}
if ($Age) { AnaliseAge $args[0]; exit }

#azt mondta az óra végén, hogy ennél nem lesz nehezebb, mivel nem nagyon tudta megtanítani az extrásabb dolgokat (ezek az én megoldásaim, az övéi szép powershellesek voltak, de így is működik)
