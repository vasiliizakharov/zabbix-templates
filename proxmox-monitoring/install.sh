#!/bin/bash
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"
SCRIPTS_DIR=/etc/zabbix/scripts
AGENT_CONF_DIR=/etc/zabbix/zabbix_agent2.d
[ ! -d "$AGENT_CONF_DIR" ] && AGENT_CONF_DIR=/etc/zabbix/zabbix_agentd.d
AGENT_SVC=$([ -d /etc/zabbix/zabbix_agent2.d ] && echo zabbix-agent2 || echo zabbix-agent)

[ -x /usr/bin/pveversion ] || { echo "ERROR: not a Proxmox VE host"; exit 1; }

mkdir -p "$SCRIPTS_DIR"
install -m 755 -o zabbix -g zabbix "$DIR/scripts/pve-storage-discover.sh" "$SCRIPTS_DIR/"
install -m 644 "$DIR/userparameter.conf" "$AGENT_CONF_DIR/proxmox.conf"
systemctl restart "$AGENT_SVC"
echo "Done. Test: zabbix_agent2 -t pve.version"
