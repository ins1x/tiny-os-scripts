# Download Sysinternals Utilities
# https://learn.microsoft.com/en-us/sysinternals/downloads/
$headers = @{
    "Referer" = "learn.microsoft.com"
    "User-Agent" = "Mozilla/5.0 (Windows NT 10.0; Win64; x64)"
}
Write-Host "Download Sysinternals Utilities form https://learn.microsoft.com/en-us/sysinternals/downloads/"
Invoke-WebRequest -Uri "https://download.sysinternals.com/files/SysinternalsSuite.zip" -Headers $headers -OutFile ".\SysinternalsSuite.zip"