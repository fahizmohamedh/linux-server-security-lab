# Advanced Linux Security Monitoring

## 1. Objective

Improve Linux authentication monitoring by identifying failed SSH
password attempts, extracting source IP addresses, and counting
repeated attempts.

## 2. Tools Used

- Bash
- grep
- awk
- sort
- uniq
- Linux authentication logs

## 3. Authentication Log Analysis

Reviewed `/var/log/auth.log` to identify authentication-related
events.

Filtered search results to exclude sudo audit records generated
by the grep commands themselves.

No matching failed SSH password records were found in the
final filtered check.

## 4. Log Extraction

Used awk to extract source IP addresses and port numbers from
sample SSH authentication messages.

Examples:

- `$8` extracts the source IP address.
- `$10` extracts the port number.

Field positions depend on the exact log message format.

## 5. Repeated IP Analysis

Used sort and uniq to count repeated source IP addresses.

Synthetic test results:

| Source IP | Failed Attempts |
|---|---:|
| 192.168.1.50 | 3 |
| 192.168.1.60 | 2 |

These records were created only for testing and do not represent
real attack activity.

## 6. Automated Monitoring Script

Updated `scripts/auth-monitor.sh` to:

- Check authentication log readability.
- Identify failed SSH password records.
- Count matching entries.
- Extract source IP addresses.
- Count repeated attempts by IP.
- Display a structured monitoring report.

## 7. Testing

Tested the script against synthetic authentication records.

Expected failed SSH attempts: 5

Actual failed SSH attempts: 5

IP aggregation results matched the expected counts.

The script was also restored to use the real
`/var/log/auth.log` file and executed successfully.

## 8. Findings

- No matching failed SSH password entries were found in the
  real authentication log during the final check.
- Synthetic test records were successfully detected and grouped.
- Repeated attempts from the same IP can indicate suspicious
  authentication activity, but do not independently prove an attack.

## 9. Limitations

- The monitoring script currently focuses on failed SSH password
  messages.
- It does not detect every authentication failure type.
- It does not validate extracted IP addresses.
- The WSL2 environment does not currently have an SSH server
  installed.
- Synthetic records were used to validate the monitoring logic.

## 10. Conclusion

This exercise improved Linux authentication monitoring through
Bash automation, log filtering, field extraction, and repeated
source IP analysis.

It demonstrates foundational security monitoring and log
analysis skills.
