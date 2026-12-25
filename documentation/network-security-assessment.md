# Network Security and Service Exposure Assessment

## 1. Objective

The objective of this assessment was to identify listening network services, examine network interfaces and routing, review running system services, and evaluate potential network exposure in an Ubuntu WSL2 environment.

## 2. Environment

- Operating System: Ubuntu 26.04.1 LTS
- Environment: Windows 11 with WSL2
- Linux Kernel: 6.18.58.1-microsoft-standard-WSL2
- Network Interface: eth0
- IP Address: 172.23.44.187/20
- Default Gateway: 172.23.32.1

## 3. Network Socket Assessment

Command:

`sudo ss -tulnp`

Observations:

- DNS resolver sockets were identified on ports 53.
- Chrony UDP sockets were identified on port 323.
- DNS listeners were associated with loopback addresses.
- No SSH listener on port 22 was observed.
- No HTTP or HTTPS listeners on ports 80 and 443 were observed.

## 4. Network Interface and Routing Assessment

Commands:

- `ip addr`
- `ip route`
- `ip route get 10.255.255.254`

Findings:

- Loopback interface: 127.0.0.1
- Additional loopback address: 10.255.255.254
- WSL Ethernet interface: eth0
- WSL IP address: 172.23.44.187/20
- Default gateway: 172.23.32.1

The routing lookup confirmed that 10.255.255.254 is a local address associated with the loopback interface.

Therefore, the DNS listener on this address is not evidence of exposure through the WSL Ethernet interface.

## 5. TCP and UDP Assessment

Commands:

- `sudo ss -lntp`
- `sudo ss -lunp`

Findings:

- TCP DNS listeners were bound to local addresses.
- UDP DNS listeners were bound to local addresses.
- Chrony UDP sockets were bound to IPv4 and IPv6 loopback addresses.
- No TCP or UDP listeners bound to the WSL Ethernet address were observed in these command outputs.

## 6. Running Services Assessment

Command:

`systemctl --type=service --state=running`

A total of 12 running services were observed.

Important services included:

- chrony.service
- cron.service
- rsyslog.service
- systemd-journald.service
- systemd-resolved.service
- unattended-upgrades.service

These services support time synchronization, scheduled tasks, logging, DNS resolution, and automatic updates.

## 7. Service Health Verification

Commands:

- `systemctl --failed`
- `systemctl is-active chrony rsyslog systemd-journald systemd-resolved unattended-upgrades`

Results:

- No failed systemd units were reported.
- All five selected services returned an active state.

## 8. Security Findings

1. DNS resolver sockets were observed on loopback addresses.
2. Chrony UDP sockets were observed on loopback addresses.
3. No TCP listener was observed on the WSL Ethernet address.
4. No UDP listener was observed on the WSL Ethernet address.
5. No SSH, HTTP, or HTTPS listener was observed during the assessment.
6. No failed systemd units were reported.
7. Important logging and update-related services were active.

## 9. Security Recommendations

- Follow the principle of least functionality by running only required services.
- Review service configurations before disabling unnecessary services.
- Restrict network services to trusted interfaces whenever appropriate.
- Maintain security updates.
- Monitor listening ports and unexpected service changes.
- Review authentication and system logs regularly.
- Perform external reachability testing in an appropriately isolated Linux VM or test environment.

## 10. Limitations

This assessment was conducted inside Ubuntu on WSL2.

WSL2 has a virtualized networking environment. Therefore, Linux socket bindings alone cannot establish whether services are reachable from Windows, other devices, or external networks.

The assessment did not include external penetration testing, packet capture, or firewall rule validation from another device.

The findings describe the observed system state at the time of testing.

## 11. Conclusion

The assessment identified DNS and time synchronization sockets bound to local addresses, reviewed the WSL2 network interface and routing configuration, and examined running system services.

No TCP or UDP listeners bound to the WSL Ethernet interface were observed in the collected socket outputs.

The system reported no failed systemd units, and the selected security-related services were active.

This exercise provided practical experience in Linux network inspection, service inventory, socket analysis, and basic network security assessment.
