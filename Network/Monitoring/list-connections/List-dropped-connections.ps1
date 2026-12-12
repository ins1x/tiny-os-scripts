# List actively experiencing connection timeouts or failed attempts system-wide
netstat -s -p tcp | Select-String -Pattern "Failed|Reset|Retransmitted"