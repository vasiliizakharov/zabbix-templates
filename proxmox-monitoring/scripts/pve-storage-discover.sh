#!/bin/bash
# PVE storage LLD for Zabbix
set -u
storages=$(/usr/sbin/pvesm status -content rootdir 2>/dev/null | tail -n +2 | awk '{print $1}')
echo -n '{"data":['
first=1
for s in $storages; do
    [ $first -eq 1 ] && first=0 || echo -n ","
    echo -n "{\"{#STORAGE}\":\"$s\"}"
done
echo "]}"
