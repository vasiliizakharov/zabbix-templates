# OpenVPN Monitoring for Zabbix

Real-time monitoring of OpenVPN server: total connected clients, per-user state, traffic. Uses OpenVPN management socket (no log file parsing).

## Metrics

| UserParameter | Description | Type |
|---|---|---|
| `openvpn.connected_count` | Total active connections | Numeric (uint) |
| `openvpn.users.discovery` | LLD JSON for per-user items | Discovery |
| `openvpn.user_connected[USER]` | 1 if user is connected, else 0 | Numeric (uint) |
| `openvpn.user_bytes_rx[USER]` | Bytes received per user | Numeric (uint) |
| `openvpn.user_bytes_tx[USER]` | Bytes sent per user | Numeric (uint) |

## Prerequisites

OpenVPN server config (`/etc/openvpn/server.conf`) must have:

```
management 127.0.0.1 7505
```

If your management socket is on a different port — edit `scripts/openvpn-status.sh`.

## Install

```bash
# As root:
bash install.sh
```

Or manually:

```bash
# 1. Copy script
sudo install -m 755 -o zabbix -g zabbix scripts/openvpn-status.sh /etc/zabbix/scripts/

# 2. Copy UserParameter
sudo install -m 644 userparameter.conf /etc/zabbix/zabbix_agent2.d/openvpn.conf

# 3. Restart agent
sudo systemctl restart zabbix-agent2

# 4. Test
zabbix_agent2 -t openvpn.connected_count
zabbix_agent2 -t openvpn.users.discovery
```

## Triggers (recommended)

Add via Zabbix UI or import `template.yaml`:

| Trigger name | Expression | Severity |
|---|---|---|
| `OpenVPN: no connections > 10m` | `max(/HOST/openvpn.connected_count,10m)=0` | Warning |
| `OpenVPN: user {USER} disconnected > 30m` | `max(/HOST/openvpn.user_connected[{#OVPN_USER}],30m)=0` | Information (LLD prototype) |

## Discovery rule example

```
Name: OpenVPN users discovery
Key: openvpn.users.discovery
Update interval: 5m
Lifetime: 1d
Macro: {#OVPN_USER} → $.['{#OVPN_USER}']
```
