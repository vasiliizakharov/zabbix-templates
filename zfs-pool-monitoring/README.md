# ZFS Pool Monitoring for Zabbix

Monitor ZFS pools health, capacity, fragmentation. LLD discovers pools dynamically.

## Metrics

| UserParameter | Description |
|---|---|
| `zpool.discover` | LLD JSON of all pools |
| `zpool.health[POOL]` | ONLINE / DEGRADED / FAULTED / OFFLINE |
| `zpool.capacity[POOL]` | Used % (0-100) |
| `zpool.frag[POOL]` | Fragmentation % |
| `zpool.size[POOL]` | Total size in bytes |
| `zpool.alloc[POOL]` | Allocated bytes |
| `zpool.free[POOL]` | Free bytes |
| `zpool.scrub_status[POOL]` | none / in_progress / completed / errors |

## Triggers (recommended)

| Name | Expression | Severity |
|---|---|---|
| ZFS pool {POOL} is not ONLINE | `last(/HOST/zpool.health[{#POOL}])<>"ONLINE"` | High |
| ZFS pool {POOL} > 85% used | `last(/HOST/zpool.capacity[{#POOL}])>85` | Warning |
| ZFS pool {POOL} > 95% used | `last(/HOST/zpool.capacity[{#POOL}])>95` | Disaster |
| ZFS pool {POOL} fragmentation > 50% | `last(/HOST/zpool.frag[{#POOL}])>50` | Information |

## Install

```bash
sudo bash install.sh
```
