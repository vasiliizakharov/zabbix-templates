#!/bin/bash
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"
SCRIPTS_DIR=/etc/zabbix/scripts
AGENT_CONF_DIR=/etc/zabbix/zabbix_agent2.d
[ ! -d "$AGENT_CONF_DIR" ] && AGENT_CONF_DIR=/etc/zabbix/zabbix_agentd.d
AGENT_SVC=$([ -d /etc/zabbix/zabbix_agent2.d ] && echo zabbix-agent2 || echo zabbix-agent)

# Ensure smartmontools installed
command -v smartctl >/dev/null || { echo "Installing smartmontools..."; apt-get install -y smartmontools 2>/dev/null || dnf install -y smartmontools; }

mkdir -p "$SCRIPTS_DIR"
install -m 755 -o zabbix -g zabbix "$DIR/scripts/smart-discover.sh" "$SCRIPTS_DIR/"
install -m 644 "$DIR/userparameter.conf" "$AGENT_CONF_DIR/smart.conf"

# Sudoers (NOPASSWD only for smartctl)
visudo -cf "$DIR/sudoers.d.example" >/dev/null && \
    install -m 440 -o root -g root "$DIR/sudoers.d.example" /etc/sudoers.d/zabbix-smartctl

systemctl restart "$AGENT_SVC"
echo "Done. Test: zabbix_agent2 -t smart.disks"
