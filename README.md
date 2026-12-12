# Linux Security Toolkit

A Bash-based Linux security auditing toolkit that provides useful system information and basic security checks through a simple interactive menu.

## Features

The toolkit includes seven modules:

1. **System Information** – Displays system details, hostname, OS, uptime, IP addresses, and routing information.
2. **User and Group Audit** – Displays user accounts, groups, IDs, and logged-in users.
3. **Network Audit** – Checks network interfaces, IP addresses, listening ports, routing tables, and connectivity.
4. **Log Analyzer** – Examines available system and authentication logs for relevant security events.
5. **Permission Auditor** – Reviews home directory permissions, world-writable directories, and SUID/SGID files.
6. **Report Generator** – Generates a text report containing system and security audit information.
7. **Main Menu** – Provides an interactive menu to access all modules.

## Requirements

- Linux operating system
- Bash
- Standard Linux utilities
- `ip`, `ss`, and `ping` for the relevant network checks
- `journalctl` for journal-based log analysis

Some checks may require `sudo` privileges.

## Installation

Clone the repository:

```bash
git clone https://github.com/isaac-netsec/linux-security-toolkit.git
```

Enter the project directory:

```bash
cd linux-security-toolkit
```

Run the toolkit:

```bash
bash main.sh
```

## Project Structure

```text
linux-security-toolkit/
├── main.sh
├── security_toolkit.sh
├── user_audit.sh
├── network_audit.sh
├── log_analyzer.sh
├── permission_auditor.sh
├── report_generator.sh
└── .gitignore
```

## Security and Privacy

This toolkit performs local, defensive system auditing.

Generated reports may contain usernames, IP addresses, group memberships, and system log information. Review reports before sharing them publicly.

The `reports/` directory is excluded from Git through `.gitignore`.

## Version

**v1.0**

## Author

GitHub: [isaac-netsec](https://github.com/isaac-netsec)