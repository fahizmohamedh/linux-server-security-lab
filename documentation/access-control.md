- labuser read access: Successful
- labuser write access: Successful
- Unauthorized user read access: Pending verification# Linux User and Access Control Lab

## Objective
Implement Linux user, group and file access controls.

## Users
- Main user: fahiz
- Test user: labuser

## Group
- Group name: securityops

## Workspace
- Directory: access-control-lab
- File: security-report.txt

## Ownership
- Owner: fahiz
- Group: securityops

## Permissions
- Directory: 2770
- File: 660

## Access Testing
- labuser read access: Successful
- labuser write access: Successful
- Unauthorized user (nobody) read access: Denied

## Security Principle
Least privilege: users should receive only the permissions
necessary to perform their assigned tasks.

## Findings
- Dedicated securityops group created.
- Standard labuser account created.
- labuser added to securityops.
- Directory permissions configured as 2770.
- File permissions configured as 660.
- Authorized group access successfully verified.
- Unauthorized access successfully blocked.
- Least-privilege access verified through authorized and unauthorized user testing.
