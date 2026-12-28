# Linux System Hardening Assessment

## 1. Objective

The objective of this assessment was to review Linux system security configurations, privileged accounts, password policies, running services, automatic updates, and kernel security parameters.

## 2. Environment

- Operating System: Ubuntu 26.04.1 LTS
- Environment: Windows 11 with WSL2
- Kernel: Linux 6.18.58.1-microsoft-standard-WSL2
- User: fahiz

## 3. Privileged Account Assessment

Commands used:
- `getent group sudo`
- `id labuser`
- `sudo -l -U labuser`

Findings:
- The `fahiz` account was listed in the sudo group.
- The `labuser` account belonged to the `securityops` group.
- The `labuser` account was not authorized to execute sudo commands.

Assessment: Least-privilege access controls were maintained for the lab user.

## 4. Password Policy Assessment

Commands used:
- `grep` on `/etc/login.defs`
- `sudo chage -l fahiz`

The following settings were observed for the fahiz account:
- Maximum password age: 99,999 days.
- Minimum password age: 0 days.
- Password expiration: Never.
- Password warning period: 7 days.

Assessment: The password expiration configuration should be reviewed. Strong unique passwords, multifactor authentication, and compromised-credential monitoring are important security practices.

## 5. SSH Server Assessment

Command used:
- `systemctl status ssh`

Finding:
- The SSH server service was not installed or registered in the environment.
- Server-side SSH security configuration could not be assessed.

Assessment: SSH server hardening requires a separate environment with an installed SSH server.

## 6. Automatic Security Updates

Commands used:
- `systemctl status unattended-upgrades`
- `cat /etc/apt/apt.conf.d/20auto-upgrades`

Findings:
- The unattended-upgrades service was enabled and active.
- Automatic package-list updates were configured.
- Automatic unattended upgrades were configured.

Assessment: Automatic update configuration was enabled. Actual successful installation of updates requires separate verification.

## 7. Running and Enabled Services

Commands used:
- `systemctl --type=service --state=running`
- `systemctl list-unit-files --type=service --state=enabled`

Findings:
- 13 running service units were observed.
- 33 enabled service unit files were listed.

Assessment: Running and enabled services should be reviewed periodically to identify unnecessary services and reduce the attack surface.

## 8. AppArmor Assessment

Commands used:
- `sudo aa-status`
- `systemctl status apparmor`

Findings:
- AppArmor kernel module was loaded.
- AppArmor filesystem was not mounted.
- AppArmor service was inactive.
- The service start condition `ConditionSecurity=apparmor` was not met.

Assessment: Active AppArmor profile enforcement could not be confirmed in the WSL2 environment. A compatible virtual machine should be used for further AppArmor testing.

## 9. Kernel Security Parameters

Commands used:
- `sysctl kernel.randomize_va_space`
- `sysctl kernel.kptr_restrict`
- `sysctl kernel.dmesg_restrict`
- `sysctl fs.suid_dumpable`

| Parameter | Observed Value | Assessment |
|---|---:|---|
| kernel.randomize_va_space | 2 | Full ASLR enabled |
| kernel.kptr_restrict | 1 | Kernel pointer exposure restricted for unprivileged users |
| kernel.dmesg_restrict | 0 | Unprivileged kernel log access permitted |
| fs.suid_dumpable | 0 | SUID process core dumps restricted |

## 10. Security Findings and Recommendations

1. Review the long password expiration period and adopt an appropriate credential policy.
2. Restrict unprivileged access to kernel messages where compatible with operational requirements.
3. Review enabled and running services regularly.
4. Verify automatic update installation through package and update logs.
5. Use a compatible Linux virtual machine to test AppArmor enforcement and SSH server hardening.
6. Continue applying least-privilege access controls.

## 11. Assessment Limitations

This assessment was performed in Ubuntu running under WSL2. WSL2 differs from a conventional Linux server or virtual machine.

Some security services and kernel features may behave differently or may not be fully available. Findings should therefore not be treated as a complete assessment of a production Linux server.

## 12. Conclusion

The assessment verified several protective configurations, including least-privilege access for the lab user, full ASLR, restricted kernel pointer exposure, and disabled SUID core dumps.

It also identified areas for further review, including password aging, kernel message access, and AppArmor availability.

The assessment demonstrates practical experience with Linux account security, service management, automatic updates, and kernel-level security configuration review.
