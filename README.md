
# Linux Server Security and Monitoring Lab

## 1. Project Overview

This project demonstrates practical Linux system administration, security assessment, monitoring, and hardening activities using Ubuntu in a WSL2 environment.

The objective is to understand Linux security fundamentals through hands-on exercises, configuration reviews, vulnerability assessments, and Bash automation.

## 2. Environment and Technologies

- Host OS: Windows 11
- Linux Environment: WSL2
- Distribution: Ubuntu 26.04.1 LTS
- Shell: Bash
- Version Control: Git
- Repository Hosting Target: GitHub

## 3. Project Objectives

- Implement Linux user and group access controls.
- Understand SSH key-based authentication.
- Assess firewall configuration.
- Monitor Linux authentication logs.
- Automate authentication log analysis using Bash.
- Assess network interfaces, routes, ports, and services.
- Review Linux system hardening configurations.
- Perform basic vulnerability and package security assessments.

## 4. Architecture

See [Architecture Diagram](documentation/architecture-diagram.md).

## 5. Security Assessments

| Assessment | Description |
|---|---|
| System Inventory | Collected operating system and system information |
| Access Control | Configured users, groups, and file permissions |
| SSH Security | Reviewed SSH keys and authentication |
| Firewall Assessment | Examined UFW and firewall configuration |
| Log Monitoring | Reviewed authentication and system logs |
| Automated Monitoring | Developed a Bash authentication monitoring script |
| Network Assessment | Examined network interfaces, routes, ports, and services |
| Advanced Monitoring | Analyzed failed SSH attempts and source IP addresses |
| System Hardening | Reviewed password policies, services, and kernel settings |
| Vulnerability Assessment | Audited packages, SUID/SGID files, and capabilities |

## 6. Automation

The project includes:

`scripts/auth-monitor.sh`

This Bash script:
- Reads Linux authentication logs.
- Identifies failed SSH password attempts.
- Counts failure-related entries.
- Groups attempts by source IP address.

## 7. Key Findings

The assessment identified several configuration and environment observations, including:

- UFW was inactive during the assessment.
- The SSH server was not installed.
- Unattended security updates were configured.
- The AppArmor kernel module was loaded, but its filesystem was not mounted; the AppArmor service start was skipped in WSL2.
- No discrepancies were reported by the `dpkg --verify` check.

These observations describe the tested WSL2 environment and should not be interpreted as a complete production-server security assessment.

## 8. Project Structure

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
│   ├── network-security-assessment.md
│   ├── ssh-security.md
│   ├── system-hardening-assessment.md
│   ├── system-inventory.md
│   └── vulnerability-assessment.md
├── reports/
├── screenshots/
├── scripts/
│   └── auth-monitor.sh
└── README.md
```


## 9. Environment Limitations

This project was conducted using Ubuntu on WSL2 rather than a dedicated Linux server or production cloud environment.

Some security features and network behaviours differ between WSL2 and a conventional Linux server. Findings are documented with these limitations in mind.

## 10. Learning Outcomes

- Linux administration and permissions.
- Basic Linux security auditing.
- Authentication log monitoring.
- Bash scripting and automation.
- Network and service assessment.
- System hardening fundamentals.
- Git-based project documentation.
