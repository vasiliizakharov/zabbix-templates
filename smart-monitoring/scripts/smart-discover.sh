#!/bin/bash
# SMART disk LLD discovery for Zabbix
# Outputs JSON with /dev/sda, /dev/nvme0n1, etc.
set -u

# Find SATA + NVMe disks (skip partitions, loop, zram)
disks=$(lsblk -dno NAME,TYPE 2>/dev/null \
    | awk '$2=="disk" && $1 !~ /^(loop|zram|sr)/ {print $1}')

echo -n '{"data":['
first=1
for d in $disks; do
    [ $first -eq 1 ] && first=0 || echo -n ","
    echo -n "{\"{#DISK}\":\"$d\"}"
done
echo "]}"
