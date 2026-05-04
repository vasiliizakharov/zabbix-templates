#!/bin/bash
# ZFS pool LLD discovery for Zabbix
set -u
ZPOOL="${ZPOOL_BIN:-/sbin/zpool}"

pools=$("$ZPOOL" list -H -o name 2>/dev/null)
echo -n '{"data":['
first=1
for p in $pools; do
    [ $first -eq 1 ] && first=0 || echo -n ","
    echo -n "{\"{#POOL}\":\"$p\"}"
done
echo "]}"
