# Top 10 Local Ports in Use
Get-NetTCPConnection | Group-Object LocalPort | Sort-Object Count -Descending | Select-Object -First 10 @{Name='LocalPort';Expression={$_.Name}}, Count | Format-Table -AutoSize
