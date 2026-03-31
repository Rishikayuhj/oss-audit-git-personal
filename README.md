# OSS Audit Capstone Project

Student Name: Rishika  
Registration Number: 24BCE11237  
Chosen Software: Git (GPL v2)

This repository contains the five required shell scripts for the "Open Source Audit" capstone project.
All scripts are designed for Linux and include comments to explain each section.

## Repository Structure

- `scripts/1_system_identity_report.sh`
- `scripts/2_foss_package_inspector.sh`
- `scripts/3_disk_permission_auditor.sh`
- `scripts/4_log_file_analyzer.sh`
- `scripts/5_manifesto_generator.sh`
- `scripts/run_all_checks.sh` (bonus helper script)

## Prerequisites

- Linux system (Ubuntu, Fedora, Debian, etc.)
- Bash shell
- Standard utilities: `uname`, `whoami`, `uptime`, `date`, `ls`, `du`, `df`, `awk`, `grep`, `tail`
- Package query tool (`dpkg` on Debian/Ubuntu OR `rpm` on Fedora/RHEL)

## How to Run

Move to the project folder:

```bash
cd "rishika 24bce11237"
```

Make scripts executable:

```bash
chmod +x scripts/*.sh
```

### Script 1: System Identity Report

```bash
./scripts/1_system_identity_report.sh
```

What it does:
- Prints distro, kernel, user, home directory, uptime, date/time
- Displays OS license note and software choice (Git)

### Script 2: FOSS Package Inspector

```bash
./scripts/2_foss_package_inspector.sh git
```

What it does:
- Checks if package is installed (auto-detects `rpm`/`dpkg`)
- Prints version, license, and summary info
- Uses a `case` statement to print philosophy notes

### Script 3: Disk and Permission Auditor

```bash
./scripts/3_disk_permission_auditor.sh
```

What it does:
- Loops through key Linux directories
- Prints permissions, owner/group, and used size
- Checks Git config directory permissions (`/etc/gitconfig` and `~/.gitconfig`)

### Script 4: Log File Analyzer

```bash
./scripts/4_log_file_analyzer.sh /var/log/syslog error
```

What it does:
- Reads a log file line by line
- Counts keyword matches with `while read` + `if`
- Retries if file is empty
- Prints last 5 matching lines

### Script 5: Open Source Manifesto Generator

```bash
./scripts/5_manifesto_generator.sh
```

What it does:
- Asks 3 interactive questions
- Builds a personalized open-source manifesto paragraph
- Saves output to a timestamped `.txt` file

### Bonus Script: Run All Basic Checks

```bash
./scripts/run_all_checks.sh
```

What it does:
- Runs script 1, script 2 (for `git`), and script 3 in sequence
- Useful for quick demo/testing before screenshots

## Suggested Git Commands

Initialize and publish your project:

```bash
git init
git add .
git commit -m "Add OSS audit scripts and README for Git software analysis"
git branch -M main
git remote add origin <your-public-github-repo-url>
git push -u origin main
```

Recommended repository name format:
- `oss-audit-24bce11237`

