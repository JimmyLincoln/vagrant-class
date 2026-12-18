# Automated Server Update & Web Server Installation Script

A modular Bash automation script (`deploy_servers.sh`) that connects to remote Ubuntu servers over SSH using key-based authentication, performs system updates, and installs both **Nginx** and **Apache2** consistently—with built-in error handling, logging, and port conflict resolution.

---

## Project Overview

As part of routine server maintenance and DevOps automation, this script eliminates manual, error-prone setup across multiple servers by automating:

1. **SSH connectivity validation** before running any changes.
2. **Non-interactive system updates** (`apt-get update && apt-get upgrade`).
3. **Dual web server deployment** of both **Nginx** and **Apache2**.
4. **Automatic port conflict resolution** so both services run simultaneously without crashing.
5. **Timestamped logging and summary reporting** for clear troubleshooting.

### Critical Thinking: Resolving the Port 80 Conflict
By default, both **Nginx** and **Apache2** attempt to bind to **port 80**. Installing and starting both without reconfiguration causes the second service to fail.

This script solves the conflict automatically:
- **Nginx** remains on default **port 80**.
- **Apache2** is reconfigured in `/etc/apache2/ports.conf` and `/etc/apache2/sites-available/000-default.conf` to listen on **port 8080**.
- Both services are then enabled, started, and verified with `systemctl is-active`.

---

## Prerequisites

- **Control Machine:** Linux, macOS, or Windows with **Git Bash** / WSL.
- **Target Servers:** Ubuntu servers (e.g., Ubuntu 22.04 Jammy via Vagrant/VirtualBox or cloud VMs).
- **SSH Key Authentication:** Configured on all target servers for passwordless login.
- **Passwordless `sudo`:** Required for the remote SSH user (enabled by default for `vagrant` and cloud `ubuntu` users).

---
