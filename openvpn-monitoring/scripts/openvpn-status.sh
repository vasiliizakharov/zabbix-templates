#!/bin/bash
# OpenVPN monitoring helper for Zabbix UserParameter
# Reads state from OpenVPN management socket.
#
# Usage:
#   openvpn-status.sh count                    — total connected
#   openvpn-status.sh users                    — LLD JSON for Zabbix
#   openvpn-status.sh user_connected <name>    — 1 if connected, else 0
#   openvpn-status.sh bytes_received <name>    — bytes RX
#   openvpn-status.sh bytes_sent <name>        — bytes TX

set -u

SOCKET_HOST="${OPENVPN_MGMT_HOST:-127.0.0.1}"
SOCKET_PORT="${OPENVPN_MGMT_PORT:-7505}"
TIMEOUT="${OPENVPN_TIMEOUT:-2}"

cmd="${1:-}"

get_status() {
    (echo "status"; sleep 0.3; echo "quit") \
        | nc -w "$TIMEOUT" "$SOCKET_HOST" "$SOCKET_PORT" 2>/dev/null
}

case "$cmd" in
    count)
        get_status | awk -F, '/^CLIENT_LIST,/ {n++} END {print n+0}'
        ;;
    users)
        # LLD JSON for Zabbix
        users=$(get_status | awk -F, '/^CLIENT_LIST,/ {print $2}')
        echo -n '{"data":['
        first=1
        for u in $users; do
            [ $first -eq 1 ] && first=0 || echo -n ","
            echo -n "{\"{#OVPN_USER}\":\"$u\"}"
        done
        echo "]}"
        ;;
    user_connected)
        name="${2:-}"
        get_status | awk -F, -v n="$name" \
            'BEGIN{c=0} /^CLIENT_LIST,/ && $2==n {c=1} END{print c}'
        ;;
    bytes_received)
        name="${2:-}"
        get_status | awk -F, -v n="$name" \
            '/^CLIENT_LIST,/ && $2==n {print $6+0}'
        ;;
    bytes_sent)
        name="${2:-}"
        get_status | awk -F, -v n="$name" \
            '/^CLIENT_LIST,/ && $2==n {print $7+0}'
        ;;
    *)
        cat <<EOF >&2
Usage: $0 {count|users|user_connected <name>|bytes_received <name>|bytes_sent <name>}

Env vars:
  OPENVPN_MGMT_HOST  (default: 127.0.0.1)
  OPENVPN_MGMT_PORT  (default: 7505)
  OPENVPN_TIMEOUT    (default: 2 seconds)
EOF
        exit 1
        ;;
esac
