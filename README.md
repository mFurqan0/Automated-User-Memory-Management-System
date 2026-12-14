# Automated User & Memory Management System

A menu-driven Bash administration tool for a Linux university server. It provides basic user-account management, login and process reports, memory monitoring, system report generation, and optional scheduled reports through cron.

> **Run on a Linux system only.** User creation/deletion and cache cleanup require elevated privileges. Deleting a user also removes their home directory.

## Features

| Menu option | Function |
| --- | --- |
| 1 | List standard accounts and currently logged-in users |
| 2 | Create a user with a home directory and Bash shell, then set a password interactively |
| 3 | Delete a user and their home directory |
| 4 | Show a user's recent login records and last-login information |
| 5 | Show a user's currently running processes (not shell command history) |
| 6 | Show RAM and swap status using `free -h` |
| 7 | Estimate memory usage per user from process RSS values |
| 8 | Display the top 10 processes by memory percentage |
| 9 | If calculated RAM usage is at least 80%, request Linux to drop filesystem caches |
| 10 | Generate a timestamped report with online users, memory status, top memory-consuming processes, and root disk usage |
| 11 | Schedule report generation every 30 minutes in the current user's crontab |
| 12 | Exit |

Cache cleanup does **not** kill processes, and dropping caches is not a substitute for diagnosing memory pressure. The scheduled job generates reports only; it does not run the menu's cleanup option.

## Requirements

- Linux with Bash and `/proc`
- Common system utilities: `who`, `last`, `lastlog`, `free`, `ps`, `awk`, `column`, and `crontab`
- `sudo` access for account management and cache cleanup
- A working cron service for option 11

Some Linux distributions may not include `lastlog` or `column` by default; install the package that provides the missing command if needed.

## Getting started

Clone the repository and enter its directory:

```bash
git clone https://github.com/mFurqan0/Automated-User-Memory-Management-System.git
cd Automated-User-Memory-Management-System
```

Start the menu with:

```bash
bash manager.sh
```

The manager creates the `modules/` and `reports/` directories if they are missing. Choose an option by entering its number. Commands that need administrator privileges prompt for `sudo` credentials when required.

## Reports and scheduled monitoring

Choose **10** to create a report at `reports/system_report_YYYYMMDD_HHMMSS.txt`. Choose **11** to add a cron entry that runs report generation every 30 minutes. The cron entry belongs to the account that runs the setup; make sure cron is installed and running, and that this account can write to the project’s `reports/` directory.

To remove the scheduled job, edit that account's crontab with:

```bash
crontab -e
```

Then remove the entry that invokes `modules/final_report.sh generate`.

## Project structure

```text
.
├── manager.sh
├── modules/
│   ├── list_users.sh
│   ├── create_delete.sh
│   ├── login_report.sh
│   ├── memory_status.sh
│   ├── top_process_cleaner.sh
│   └── final_report.sh
└── reports/                 # Generated system reports
```

## Safety notes

- Review the username carefully before deleting an account: option 3 runs `userdel -r`, which removes the account's home directory.
- Account-management and cache-cleanup operations affect the host system. Use this project in a test environment or on a server you are authorized to administer.
- Login and memory figures are based on standard Linux command output and should be treated as operational summaries, not a full audit or precise per-user accounting.