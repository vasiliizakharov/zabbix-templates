# Proxmox VE Monitoring for Zabbix

Monitoring metrics for Proxmox VE hosts: cluster status, VM/CT counts, storage usage, ZFS-on-PVE.

## Metrics

| UserParameter | Description |
|---|---|
| `pve.version` | Proxmox version string |
| `pve.cluster.status` | quorum/nodes count |
| `pve.vm.running_count` | Running KVM VMs |
| `pve.vm.total_count` | Total KVM VMs |
| `pve.ct.running_count` | Running LXC containers |
| `pve.ct.total_count` | Total LXC containers |
| `pve.storage.discover` | LLD JSON of storage |
| `pve.storage.used_pct[NAME]` | Storage used % |

## Install

```bash
sudo bash install.sh
```

Combine with [zfs-pool-monitoring](../zfs-pool-monitoring/) for full ZFS-on-PVE coverage.
