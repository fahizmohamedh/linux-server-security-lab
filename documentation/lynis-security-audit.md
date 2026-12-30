
# Lynis Linux Security Audit

## 1. Overview

This assessment used Lynis to audit the security configuration of an Ubuntu Linux environment running under Windows Subsystem for Linux 2 (WSL2).

The objective was to identify security weaknesses, investigate audit findings, apply appropriate remediation, and document remaining limitations.

## 2. Environment

| Component | Details |
|---|---|
| Operating System | Ubuntu 26.04.1 LTS |
| Environment | Windows 11 - WSL2 |
| Audit Tool | Lynis 3.1.6 |
| User | fahiz |
| Date | 30 December 2026 |

## 3. Initial Security Audit

Command executed:

```bash
sudo lynis audit system
```

Initial results:

- Hardening index: 66
- Tests performed: 250
- Warnings: 3
- Suggestions: 38

### Initial warnings

1. PKGS-7392 - Pending security updates.
2. NETW-2705 - Fewer than two responsive DNS nameservers.
3. FIRE-4512 - iptables modules loaded without active firewall rules.

## 4. Package Security Assessment

Investigated warning PKGS-7392 using:

```bash
sudo lynis show details PKGS-7392
```

Identified pending updates affecting security-related packages, including:

- libc6
- sudo
- rsyslog
- libexpat1
- libsqlite3-0
- libcryptsetup12
- locales
- libc-bin
- libc-gconv-modules-extra
- libjxl0.11

Simulated the upgrade before applying changes.

Executed:

```bash
sudo apt upgrade
```

Results:

- 43 packages upgraded.
- 10 packages identified during security-update investigation.
- 2 additional dependency packages installed.
- 0 packages removed.
- 0 packages left unupgraded.

A subsequent package check showed no remaining available upgrades.

## 5. Sudoers Directory Hardening

Lynis identified a permissions-hardening opportunity for:

`/etc/sudoers.d`

Initial permissions:

```text
drwxr-xr-x 755 root:root
```

Inspected directory contents and confirmed that only the standard README file was present.

Applied:

```bash
sudo chmod 750 /etc/sudoers.d
```

Verified permissions:

```text
drwxr-x--- 750 root:root
```

750 restricts directory access to root and members of the root group.

The final Lynis suggestions no longer included the earlier sudoers directory permissions finding.

## 6. Final Security Audit

Executed another audit:

```bash
sudo lynis audit system
```

Final results:

- Hardening index: 66
- Tests performed: 250
- Warnings: 2
- Suggestions: 38

The package-update warning was resolved, and the sudoers directory permissions were hardened.

### Remaining warnings

**NETW-2705 - DNS redundancy**

Lynis could not find two responsive DNS nameservers.

This finding requires consideration of the WSL2 networking and DNS configuration. No arbitrary DNS server was added.

**FIRE-4512 - Firewall rules**

iptables modules were loaded, but no active rules were detected.

UFW was previously found inactive. No firewall rules were applied because this assessment was performed in WSL2, not a dedicated production Linux server.

## 7. WSL2 Environment Limitations

The assessment was conducted in WSL2 rather than a dedicated Linux server or virtual machine.

Some findings may be influenced by the environment:

- DNS configuration is integrated with Windows networking.
- Kernel management differs from a conventional Ubuntu installation.
- AppArmor support and security filesystem availability differ from a full Linux installation (limitation on WSL2 environment).
- Firewall behavior should be tested in a dedicated Linux VM before production conclusions are made.

These limitations must be considered when interpreting audit results.

## 8. Conclusion

The Lynis assessment provided practical experience in Linux security auditing, package vulnerability investigation, security updates, permissions hardening, and interpretation of security findings.

The assessment resulted in:

- Successful installation and use of Lynis.
- Identification and installation of pending security updates.
- Hardening of `/etc/sudoers.d` permissions.
- Reduction of audit warnings from three to two.
- Documentation of remaining DNS and firewall limitations.

The final hardening index remained at 66. The unchanged score does not negate the improvements made.

This exercise demonstrates a structured security assessment and remediation workflow. It does not establish that the WSL2 environment is fully secure or production-ready.
