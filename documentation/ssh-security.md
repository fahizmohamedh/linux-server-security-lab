# SSH Security and Authentication Lab

## Objective
Understand SSH fundamentals, generate an Ed25519 SSH key pair, and apply secure key management practices in a Linux environment.

## Environment
- OS: Ubuntu 26.04.1 LTS on WSL2
- SSH client: OpenSSH 10.2p1
- SSH server: Not installed
- Port 22: No listener detected

## SSH Fundamentals
- SSH full form: Secure Shell
- Default port: TCP 22
- Authentication methods: Password and public-key authentication

## SSH Key Pair
- Algorithm: Ed25519
- Private key: ~/.ssh/id_ed25519
- Public key: ~/.ssh/id_ed25519.pub

## File Permissions
- SSH directory: 700
- Private key: 600
- Public key: 644
- SSH client config: 600

## Security Measures
- Private key kept confidential.
- Private key protected by file permissions.
- Public key is intended for installation on remote servers for public-key authentication.
- SSH configuration file protected.

## Testing
- SSH client version: Verified
- SSH server package: Not installed
- Port 22 listening: No listener detected
- Key generation: Successful
- Key fingerprint: Verified
- Private key permissions: Verified
- Public key permissions: Verified
