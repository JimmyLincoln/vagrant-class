## Task 1: Choosing an OS for DevOps Automation
For most DevOps automation, Linux is the default choice over Windows Server—especially for cloud workloads, CI/CD runners, and containers.

Scripting abilities: Linux leans heavily on POSIX-compatible shells (bash, sh) plus standard text utilities (awk, sed, grep, cron), making headless automation predictable across distributions. Windows offers PowerShell (very capable for Windows/Active Directory administration), but cross-OS parity is historically weaker.

Package management: Apt (apt-get), DNF, and APK support non-interactive installs, pinned versions, and reproducible Docker layers out of the box. Windows has winget and Chocolatey, though enterprise server automation still often involves installers or MSI/DSC workflows.

Container compatibility: Linux containers share the host kernel via namespaces and cgroups, making them lightweight and fast. Windows containers require matching Windows kernel builds and carry larger image footprints.

One-page summary outline:

Thesis: Linux better supports end-to-end DevOps automation due to native containerization and lightweight CLI tooling.

Comparison points: Scripting, package management, container runtime overhead.

Caveat: Choose Windows when an app strictly requires .NET Framework, MSSQL, or Windows-specific services.

## Task 2: Configuring the OS with Bash Scripts
Create a Bash script to:

Update OS packages
Install essential tools (if necessary)
Enable firewall
![Enable-Firewall](./images/enable-firewall.png)


## Task 3 Monitoring Logs
# Install htop
![Htop-Install](./images/htop-install.png)

## View the Logs
![Logs](./images/logs.png)
