
# Linux Log Monitoring and Authentication Review

## 1. Environment
- Operating System: Ubuntu 26.04.1 LTS
- Environment: Windows 11 with Ubuntu on WSL2
- Kernel: 6.18.58.1-microsoft-standard-WSL2
- Assessment: Linux system logs and authentication events

## 2. Log Inspection

Commands used:
- `journalctl -n 20`
- `journalctl -b`
- `journalctl -p err -b`

Observations:
- Recent journal entries included WSL service messages, snapd events, chrony time synchronization messages and WSL networking errors.
- Current boot logs confirmed the WSL2 kernel and Microsoft Hyper-V virtualization environment.
- Error-priority logs included PCI, DXG graphics interface, chrony and WSL networking messages.
- These messages were recorded for investigation but were not identified as confirmed security incidents.

## 3. Authentication Log Review

File inspected:
`/var/log/auth.log`

Observed permissions:
- Owner: syslog
- Group: adm
- Permissions: 640

The log contained:
- sudo authentication activity
- PAM authentication records
- CRON session records
- User session events

Authentication search:
`sudo grep -a -iE 'failed|failure|invalid user' /var/log/auth.log`

Findings:
- One failed password check for the local user account was recorded.
- A corresponding PAM authentication failure was present.
- These entries were consistent with an unsuccessful sudo password attempt.
- No invalid-user entries were found in the displayed search results.
- Subsequent sudo commands were also recorded in the log.

## 4. SSH Log Review

Command:
`journalctl -u ssh`

Result:
No entries were found.

The OpenSSH server was not installed in this WSL2 environment during the earlier assessment, and no TCP port 22 listener was detected.

## 5. System Service Health

Command:
`systemctl --failed`

Result:
0 loaded units listed.

No failed systemd service units were reported during this check.

## 6. Security Findings

1. Authentication events are recorded and available for investigation.
2. The authentication log has restricted file permissions.
3. One unsuccessful sudo authentication attempt was observed.
4. No SSH service journal entries were available.
5. No failed systemd services were reported.
6. WSL2-specific error messages require environment-aware interpretation.

## 7. Recommendations

- Review authentication logs regularly.
- Investigate repeated or unexplained authentication failures.
- Protect log files against unauthorized access and modification.
- Monitor system time synchronization because accurate timestamps are important during incident investigation.
- Investigate recurring system errors rather than automatically classifying them as attacks.
- Use an isolated Linux virtual machine for more realistic SSH server and security monitoring exercises.

## 8. Assessment Limitations

This assessment was conducted in Ubuntu running under WSL2, not on a dedicated production Linux server.

Some service, networking and hardware-related log entries are specific to the virtualized environment. The findings do not represent a complete security audit of the Windows host or a production server.
