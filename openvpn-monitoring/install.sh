#!/bin/bash
# Install openvpn-monitoring for Zabbix Agent 2
set -euo pipefail

DIR="$(cd "$(dirname "$0")" && pwd)"
SCRIPTS_DIR=/etc/zabbix/scripts
AGENT_CONF_DIR=/etc/zabbix/zabbix_agent2.d

# Detect agent variant (1 or 2)
if [ ! -d "$AGENT_CONF_DIR" ] && [ -d /etc/zabbix/zabbix_agentd.d ]; then
    AGENT_CONF_DIR=/etc/zabbix/zabbix_agentd.d
    AGENT_SVC=zabbix-agent
else
    AGENT_SVC=zabbix-agent2
fi

mkdir -p "$SCRIPTS_DIR"
install -m 755 -o zabbix -g zabbix "$DIR/scripts/openvpn-status.sh" \
    "$SCRIPTS_DIR/openvpn-status.sh"
install -m 644 "$DIR/userparameter.conf" \
    "$AGENT_CONF_DIR/openvpn.conf"

echo "Installed:"
echo "  $SCRIPTS_DIR/openvpn-status.sh"
echo "  $AGENT_CONF_DIR/openvpn.conf"
echo
echo "Restarting $AGENT_SVC..."
systemctl restart "$AGENT_SVC"

echo
echo "Self-test:"
zabbix_agent2 -t openvpn.connected_count 2>/dev/null \
    || zabbix_agentd -t openvpn.connected_count 2>/dev/null \
    || echo "  (run 'zabbix_agent2 -t openvpn.connected_count' manually)"

echo
echo "Done."
