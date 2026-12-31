# Linux Server Security and Monitoring Lab

## Project Overview

A hands-on Linux security assessment and monitoring project developed using Ubuntu 26.04.1 LTS on Windows Subsystem for Linux 2 (WSL2).

This project demonstrates practical experience in Linux system administration, access control, SSH security, network assessment, system hardening, vulnerability assessment, security auditing, and Bash automation.

The project follows a practical security workflow:

**Inventory → Assess → Monitor → Harden → Audit → Document**

## Environment and Technologies

| Component | Technology |
|---|---|
| Host Operating System | Windows 11 |
| Linux Environment | WSL2 |
| Linux Distribution | Ubuntu 26.04.1 LTS |
| Shell | Bash |
| Security Auditing | Lynis 3.1.6 |
| Firewall Assessment | UFW / iptables |
| Version Control | Git |
| Repository Hosting | GitHub |

## Project Objectives

- Implement Linux user and group access controls.
- Understand SSH key-based authentication.
- Assess firewall configuration and network security.
- Monitor Linux authentication and system logs.
- Develop Bash automation for authentication log analysis.
- Examine network interfaces, routes, ports, and services.
- Review Linux system hardening configurations.
- Perform package and vulnerability assessments.
- Conduct security audits using Lynis.
- Document security findings and remediation activities.

## Security Assessments

| Assessment | Description |
|---|---|
| System Inventory | Collected operating system and system information. |
| Access Control | Examined users, groups, and file permissions. |
| SSH Security | Reviewed SSH keys and authentication configuration. |
| Firewall Assessment | Examined UFW and firewall configuration. |
| Log Monitoring | Reviewed authentication and system logs. |
| Automated Monitoring | Developed a Bash authentication monitoring script. |
| Network Assessment | Examined network interfaces, routes, ports, and services. |
| Advanced Monitoring | Analyzed failed SSH attempts and source IP addresses. |
| System Hardening | Reviewed password policies, services, and kernel settings. |
| Vulnerability Assessment | Audited packages, SUID/SGID files, and capabilities. |
| Lynis Security Audit | Performed security auditing, investigated warnings, and applied selected hardening improvements. |

## Security Monitoring Automation

### Authentication Monitoring Script

File: `scripts/auth-monitor.sh`

The project includes a Bash script that:

- Reads Linux authentication logs.
- Identifies failed SSH password attempts.
- Counts failed authentication entries.
- Groups failed attempts by source IP address.
- Displays a monitoring summary.

To execute the script:

```bash
sudo ./scripts/auth-monitor.sh
```

The script requires access to `/var/log/auth.log`.

## Lynis Security Audit Results

Lynis was used to assess the Linux environment and identify security configuration issues.

**Initial audit:**
- Hardening index: 66
- Tests performed: 250
- Warnings: 3

**Actions performed:**
- Investigated pending security updates.
- Applied 43 package upgrades.
- Hardened `/etc/sudoers.d` permissions from `755` to `750`.
- Repeated the Lynis security audit.

**Final audit:**
- Hardening index: 66
- Tests performed: 250
- Warnings: 2

The package-update warning was resolved. Remaining findings concerned DNS redundancy and inactive firewall rules.

See [Lynis Security Audit Report](documentation/lynis-security-audit.md) for details.

## Key Security Findings

The assessment identified the following observations:

- UFW was installed but inactive.
- An SSH server was not installed in the assessment environment.
- Unattended security updates were configured.
- The AppArmor kernel module was loaded, but its security filesystem was not mounted in the WSL2 environment.
- No discrepancies were reported by the `dpkg --verify` check.
- Pending security updates were identified and installed.
- The `/etc/sudoers.d` directory permissions were hardened.

These findings describe the tested environment and should not be interpreted as a complete production-server security assessment.

## Project Structure

```text
linux-server-security-lab/
├── access-control-lab/
│   └── security-report.txt
├── documentation/
│   ├── access-control.md
│   ├── advanced-security-monitoring.md
│   ├── architecture-diagram.md
│   ├── automated-log-monitoring.md
│   ├── firewall-security.md
│   ├── log-monitoring.md
│   ├── lynis-security-audit.md
│   ├── network-security-assessment.md
│   ├── ssh-security.md
│   ├── system-hardening-assessment.md
│   ├── system-inventory.md
│   └── vulnerability-assessment.md
├── scripts/
│   └── auth-monitor.sh
└── README.md
```

## Architecture

See [Linux Security Lab Architecture](documentation/architecture-diagram.md).

## Environment Limitations

This project was conducted using Ubuntu on WSL2 rather than a dedicated Linux server or production cloud environment.

Some security features, kernel management, DNS configuration, and firewall behaviours differ between WSL2 and conventional Linux server installations.

The results are documented with these limitations in mind. Production deployment would require further validation in a dedicated Linux server or virtual machine.

## Learning Outcomes

Through this project, I gained practical experience in:

- Linux administration and permissions management.
- User and group access control.
- SSH authentication fundamentals.
- Linux firewall and network assessment.
- Authentication log monitoring.
- Bash scripting and automation.
- Vulnerability and security package assessment.
- Linux security auditing using Lynis.
- System hardening fundamentals.
- Git version control and technical documentation.

## Conclusion

This project demonstrates a practical foundation in Linux administration, security monitoring, system hardening, and security auditing.

It provided hands-on experience in identifying security weaknesses, investigating findings, applying appropriate improvements, and documenting the results in a structured manner.
