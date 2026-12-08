# ------------------------------------------------------------
# info-systeme.ps1
# Objet    : affiche le nom, l'OS, la version et la RAM de la machine
# Auteur   : olivier.yvin@oclock.school
# Usage    : .\info-systeme.ps1
# Prérequis: PowerShell 5.1 ou supérieur, testé sur Windows 11
# ------------------------------------------------------------
$info = Get-ComputerInfo -Property CsName, OsName, OsVersion, CsTotalPhysicalMemory
$ramGo = [math]::Round($info.CsTotalPhysicalMemory / 1GB, 1)

Write-Output "Nom de la machine : $($info.CsName)"
Write-Output "Système           : $($info.OsName)"
Write-Output "Version           : $($info.OsVersion)"
Write-Output "Mémoire (Go)      : $ramGo"
