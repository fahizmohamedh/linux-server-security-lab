
# Linux Server Security Lab – Architecture

## 1. Environment

- Host OS: Windows 11
- Linux Environment: WSL2
- Distribution: Ubuntu 26.04.1 LTS
- Kernel: Linux 6.18.58.1-microsoft-standard-WSL2

## 2. Architecture Diagram

```mermaid
flowchart TB
    A["Windows 11 Host"] --> B["WSL2 – Ubuntu 26.04.1"]

    B --> C["Access Control"]
    B --> D["SSH Security"]
    B --> E["Firewall Assessment"]
    B --> F["Log Monitoring"]
    B --> G["Network Assessment"]
    B --> H["System Hardening"]
    B --> I["Vulnerability Assessment"]

    F --> J["auth-monitor.sh"]

    C --> K["Security Documentation and Reports"]
    D --> K
    E --> K
    F --> K
    G --> K
    H --> K
    I --> K
    J --> K

    K --> L["Local Git Repository"]
```

## 3. Security Components

| Component | Purpose |
|---|---|
| Access Control | User, group and permission management |
| SSH Security | SSH keys and authentication assessment |
| Firewall Assessment | UFW configuration and firewall review |
| Log Monitoring | Authentication log analysis |
| Network Assessment | IP addresses, ports, routes and services |
| System Hardening | Security configuration review |
| Vulnerability Assessment | Package, SUID/SGID and capability auditing |
| Automation | Bash-based authentication monitoring |

## 4. Environment Limitations

This project was conducted in WSL2, not on a dedicated production Linux server.

- SSH server was not installed.
- UFW was inactive during the assessment.
- AppArmor filesystem support was unavailable.
- WSL2 networking may differ from a dedicated Linux server or virtual machine.

The architecture represents the environment and security assessments actually performed.

