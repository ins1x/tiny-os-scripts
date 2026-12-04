@echo off
echo Simple test Internet Connection for provider Beltelecom.
SET outputDirectory = "%CD%\results"
IF NOT EXIST outputDirectory mkdir "%CD%\results"
echo.0 TIME
time /t >> %outputDirectory%\test.txt 2>&1
echo 1. PING MODEM  WAIT...
ping 192.168.1.1 -n 5>>%outputDirectory%\test.txt 2>&1
ping 192.168.100.1 -n 5>>%outputDirectory%\test.txt 2>&1
ping 192.168.8.1 -n 5>>%outputDirectory%\test.txt 2>&1
echo 2. PING DNS  WAIT...
ping 194.158.196.245 -n 10>>%outputDirectory%\test.txt 2>&1
ping 86.57.255.149 -n 10>>%outputDirectory%\test.txt 2>&1
echo 3. PING BELTELECOM.BY  WAIT...
ping beltelecom.by -n 10>>%outputDirectory%\test.txt 2>&1
echo 4. PING GOOGLE DNS  WAIT...
ping 8.8.8.8 -n 10>>%outputDirectory%\test.txt 2>&1
echo 5. PATHPING BELTELECOM.BY WAIT...
pathping beltelecom.by>>%outputDirectory%\test.txt 2>&1
echo 6. PATHPING GOOGLE DNS WAIT...
pathping 8.8.8.8>>%outputDirectory%\test.txt 2>&1
echo 7. IPCONFIG/ALL AND FLUSHDNS WAIT...
ipconfig /all>>%outputDirectory%\test.txt 2>&1
ipconfig /flushdns
echo 8. NSLOOKUP BYFLY.BY
nslookup beltelecom.by >> %outputDirectory%\test.txt 2>&1
echo 9. CHECK NETSTAT
netstat -b >> %outputDirectory%\test.txt 2>&1
echo READY!!!
pause
exit