# Support Snapshot - quick troubleshooting info

$stamp = Get-Date -Format "yyyy-MM-dd_HH-mm"
$outDir = Join-Path $PSScriptRoot "..\output\$stamp"
New-Item -ItemType Directory -Force -Path $outDir | Out-Null

"=== SYSTEM ===" | Out-File "$outDir\system.txt"
Get-ComputerInfo | Select-Object CsName, OSName, OSVersion, WindowsVersion |
  Out-File "$outDir\system.txt" -Append

"=== NETWORK ===" | Out-File "$outDir\network.txt"
ipconfig /all | Out-File "$outDir\network.txt" -Append

"--- ping 8.8.8.8 ---" | Out-File "$outDir\network.txt" -Append
ping 8.8.8.8 -n 2 | Out-File "$outDir\network.txt" -Append

"--- ping google.com ---" | Out-File "$outDir\network.txt" -Append
ping google.com -n 2 | Out-File "$outDir\network.txt" -Append

"=== DISK ===" | Out-File "$outDir\disk.txt"
Get-Volume | Out-File "$outDir\disk.txt"

Write-Host "Saved output to: $outDir"
