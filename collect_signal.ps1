param([string]$TestName="experiment",[int]$Duration=60)
$results=@()
Write-Host "Wi-Fi Movement Experiment: $TestName"
for($i=1;$i -le $Duration;$i++){$signal=netsh wlan show interfaces | Select-String '^\s*Signal\s*:' | ForEach-Object {[int]($_.ToString() -replace '[^\d]','')};$results += [PSCustomObject]@{Timestamp=Get-Date -Format "yyyy-MM-dd HH:mm:ss";Test=$TestName;SignalPercent=$signal};Write-Host "Reading $i : $signal%";Start-Sleep -Seconds 1}
$file="$TestName.csv"
$results | Export-Csv $file -NoTypeInformation
Write-Host "Results saved to $file"
