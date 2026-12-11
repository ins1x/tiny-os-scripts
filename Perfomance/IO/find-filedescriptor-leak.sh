#!/bin/sh
# Find file descriptor leak
# A file descriptor leak occurs when a process opens files, sockets, pipes, or other resources but fails to close them after use. 
# Over time, the number of open descriptors increases until the process—or the entire system—hits its limit.
ls /proc/$PID/fd | wc -l
lsof -p $PID
cat /proc/$PID/limits | grep “open files”