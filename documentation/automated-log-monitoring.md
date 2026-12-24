
# Linux Security Monitoring and Automated Log Analysis

## 1. Objective

The objective of this exercise was to analyse Linux authentication logs using command-line tools and create a basic Bash monitoring script.

## 2. Tools Used

- grep: Filter log records.
- awk: Extract selected fields.
- sort: Arrange records.
- uniq: Identify or count repeated entries.
- wc: Count lines.
- Bash: Automate log analysis.

## 3. Authentication Log Analysis

Log file:
`/var/log/auth.log`

Commands used:

```bash
sudo grep -aic "authentication failure" /var/log/auth.log

sudo grep -aicE 'failed|failure|invalid user' /var/log/auth.log

sudo grep -ainE 'failed|failure|invalid user' /var/log/auth.log
```

Observations:

- Search results included sudo command audit records.
- These records matched the search terms because the commands themselves contained failure-related words.
- Search-command records were excluded using grep -v.
- No matching failure-related records remained after filtering during the final inspection.

## 4. Text Processing Exercises

### AWK

Used awk to extract individual fields from text.

Example:

```bash
echo "Failed login detected for fahiz" | awk '{print $5}'
```

### SORT and UNIQ

Used the following pipeline:

```bash
printf "ssh\nsudo\nssh\ncron\nsudo\nssh\n" | sort | uniq -c
```

Output:

```text
1 cron
3 ssh
2 sudo
```

This demonstrated how repeated events can be counted.

## 5. Bash Authentication Monitoring Script

Script location:
`scripts/auth-monitor.sh`

The script:

1. Reads the authentication log.
2. Checks whether the log file is readable.
3. Searches for failure-related terms.
4. Excludes matching grep command audit records.
5. Counts the remaining matching lines.
6. Displays a summary.

## 6. Script Testing

Normal execution:

```text
Linux Authentication Monitor
Failure-related log entries: 0
Monitoring completed
```

Error handling test:

A temporary nonexistent log-file path was configured.

Result:

```text
ERROR: Cannot read authentication log.
```

The original log-file path was restored after testing.

## 7. File Permissions

Script permissions:

`-rwxr-xr-x`

Permission value: 755

The script was successfully executed.

## 8. Security Findings

- Authentication logs can provide useful evidence of account activity.
- Search results require validation to avoid false positives.
- Text-processing tools can help analyse large log files.
- Bash scripts can automate basic monitoring tasks.
- Error handling prevents scripts from silently continuing when required files are unavailable.

## 9. Limitations

This is a beginner-level log-analysis script, not a complete intrusion detection system.

It counts matching log lines rather than verifying attacks. Its filtering rule is specific to this lab and does not identify all possible false positives or suspicious activity.

The assessment was conducted in Ubuntu under WSL2 and does not represent a complete security assessment of the Windows host or a production server.

## 10. Future Improvements

- Monitor multiple authentication event types.
- Analyse SSH login attempts in a dedicated Linux VM.
- Identify repeated failures by account and source IP.
- Add timestamped monitoring reports.
- Integrate monitoring with a centralised logging or SIEM platform.
