# Zabbix UserParameter Templates

Battle-tested Zabbix 6.0+ / 7.0 templates with custom UserParameters for production infrastructure monitoring.

## What's included

| Template | What it monitors | Discovery |
|---|---|---|
| **[openvpn-monitoring](./openvpn-monitoring/)** | OpenVPN server: connected clients, per-user state, traffic, service health | LLD (auto-discovery of users) |
| **[zfs-pool-monitoring](./zfs-pool-monitoring/)** | ZFS pools: health, capacity, fragmentation, scrub status | LLD (per pool) |
| **[smart-monitoring](./smart-monitoring/)** | SMART health: SATA + NVMe disks, temperature, wear-out, errors | LLD (auto-discovery of disks) |
| **[proxmox-monitoring](./proxmox-monitoring/)** | Proxmox VE host: cluster status, VM/CT counts, storage, ZFS-on-PVE | LLD (per VM/CT/storage) |

## Why these templates

- **No agent rebuild required** — pure UserParameter (works on Zabbix Agent 1 / Agent 2)
- **Minimal sudo footprint** — explicit `/etc/sudoers.d/` rules with NOPASSWD only for read-only commands
- **LLD (Low-Level Discovery)** — auto-pickup new resources without template changes
- **Tested in production** — used in multi-region infrastructure with 24/7 SLA

## Quick start

```bash
# 1. Clone on your Zabbix-monitored host
git clone https://github.com/vasiliizakharov/zabbix-templates.git
cd zabbix-templates

# 2. Install module of choice
sudo bash openvpn-monitoring/install.sh

# 3. Restart agent
sudo systemctl restart zabbix-agent2

# 4. Test from agent CLI
zabbix_agent2 -t openvpn.connected_count

# 5. Import template into Zabbix UI
#    Configuration → Templates → Import
#    File: openvpn-monitoring/template.yaml
```

## Requirements

- Zabbix Agent 2 (recommended) or Zabbix Agent 1 (also works)
- Zabbix Server 6.0 / 6.4 / 7.0
- Linux (Debian / Ubuntu / RHEL / AlmaLinux / CentOS)
- `bash`, `awk`, `jq` (for JSON output)
- For SMART module: `smartmontools`
- For ZFS module: `zfsutils-linux` or `zfs` package
- For Proxmox: `pveversion`, `pct`, `qm` available

## Architecture

Each template follows the same pattern:

```
template-name/
├── README.md              # what it monitors + setup
├── scripts/               # bash/python scripts (deployed to /etc/zabbix/scripts/)
├── userparameter.conf     # → /etc/zabbix/zabbix_agent2.d/<name>.conf
├── sudoers.d.example      # if sudo required (smartctl, etc)
├── template.yaml          # importable Zabbix 7.0 template (host prototype)
└── install.sh             # one-shot installer (idempotent)
```

## License

MIT — see [LICENSE](./LICENSE)

## Contributing

PRs welcome. Please:
1. Test on Zabbix Agent 2 7.0+
2. Use `set -euo pipefail` in bash scripts
3. Add `--help` to any new script
4. Update README with new metrics

## Author

Vasilii Zakharov — Senior Infrastructure Engineer
