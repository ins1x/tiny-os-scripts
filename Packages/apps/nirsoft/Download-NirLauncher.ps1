Write-Host "Download NirLAuncer from https://launcher.nirsoft.net/downloads/index.html"
Write-Host "This zip file is password-protected. The password for extracting the files is nirsoft9876$"
$headers = @{
    "Referer" = "https://nirsoft.net"
    "User-Agent" = "Mozilla/5.0 (Windows NT 10.0; Win64; x64)"
}
Invoke-WebRequest -Uri "https://download.nirsoft.net/nirsoft_package_enc_1.30.27.zip" -Headers $headers -OutFile ".\nirsoft_package_enc_1.30.27.zip"