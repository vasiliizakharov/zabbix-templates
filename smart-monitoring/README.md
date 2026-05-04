# SMART Disk Monitoring for Zabbix

Health monitoring of SATA HDD/SSD and NVMe drives via `smartctl`. LLD discovers all attached drives.

## Metrics

| UserParameter | Description |
|---|---|
| `smart.disks` | LLD JSON of all disks |
| `smart.health[DEV]` | PASSED / FAILED |
| `smart.temp[DEV]` | Temperature in °C |
| `smart.power_on_hours[DEV]` | Power-on hours |
| `smart.reallocated_sectors[DEV]` | Reallocated sectors count (HDD/SATA SSD) |
| `smart.nvme.percentage_used[DEV]` | NVMe wear % (0=new, 100=EOL) |
| `smart.nvme.available_spare[DEV]` | NVMe spare capacity % |
| `smart.nvme.critical_warning[DEV]` | NVMe critical bitmap (0=ok) |

## Triggers (recommended)

| Name | Expression | Severity |
|---|---|---|
| SMART {DEV}: health FAILED | `last(/HOST/smart.health[{#DISK}])<>"PASSED"` | Disaster |
| SMART {DEV}: temp > 60°C | `last(/HOST/smart.temp[{#DISK}])>60` | Warning |
| SMART {DEV}: reallocated sectors > 0 | `last(/HOST/smart.reallocated_sectors[{#DISK}])>0` | High |
| SMART {DEV} NVMe: wear > 80% | `last(/HOST/smart.nvme.percentage_used[{#DISK}])>80` | High |
| SMART {DEV} NVMe: critical warning | `last(/HOST/smart.nvme.critical_warning[{#DISK}])>0` | Disaster |

## Prerequisites

- `smartmontools` package
- sudoers rule (zabbix can run smartctl without password)

## Install

```bash
sudo bash install.sh
```

The installer copies `sudoers.d.example` to `/etc/sudoers.d/zabbix-smartctl` (NOPASSWD only for smartctl).
