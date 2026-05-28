#!/bin/bash
########author:tejak
##########version :1.0
echo "=============System Report==============="
echo "Date: $(date)"
echo "------------------------------------------"

echo "CPU Usage:"
top

echo "Memory Usage:"
free -m

echo "Disk Usage:"
df -h

echo "Active Connections:"
ss -s

echo "apache Status:"
systemctl status apache2 | grep Active
