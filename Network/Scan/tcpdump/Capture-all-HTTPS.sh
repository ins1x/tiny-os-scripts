#!/bin/sh
# Captures and displays in real time all network traffic passing through port 443
# across all network interfaces, without resolving IP addresses into domain names.
tcpdump -ni any port 443
