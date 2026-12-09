# Multiple VMs

This Vagrant project creates two Ubuntu virtual machines on a private network:

| VM | Hostname | Private IP |
| --- | --- | --- |
| `web` | `web-server` | `192.168.56.10` |
| `db` | `database` | `192.168.56.11` |

## Usage

Start both machines:

```powershell
vagrant up
```

Connect to a specific machine:

```powershell
vagrant ssh web
vagrant ssh db
```

Manage the machines:

```powershell
vagrant status
vagrant halt
vagrant destroy
```
