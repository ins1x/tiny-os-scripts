#!/bin/sh
# journalctl - searching for SAN errors
sudo journalctl -k | grep -Ei ‘multipath|scsi|I/O error|timeout|abort’