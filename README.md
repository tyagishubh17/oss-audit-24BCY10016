# THE OPEN SOURCE AUDIT- VLC MEDIA PLAYER

**Course:** Open Source Software <br>
**Student Name:** SHUBH TYAGI    <br>
**Roll Number:** 24BCY10016  <br> 
**Chosen Software:** VLC Media Player  

---

## What This Project Is

This repository contains five shell scripts written as part of the Open Source Software course audit. The chosen software is **VLC MEDIA PLAYER** — an open-source multimedia player originally built by students at École Centrale Paris. It was originally created to stream video from a server to client computers over the student campus network. It is released under the GPL v2 / LGPL v2.1 license.

---

## Repository Structure

```
oss-audit-24BCY10016/
├── README.md
├── script1_system_identity.sh
├── script2_package_inspector.sh
├── script3_disk_permission_auditor.sh
├── script4_log_analyzer.sh
└── script5_manifesto_generator.sh
```

---

## Dependencies

All scripts run on standard Linux. Before running, make sure the following are available on your system:

| Tool | Purpose | Install (Ubuntu) |
|------|---------|------------------------|
| `bash` | Shell interpreter | Pre-installed |
| `lsb_release` | Distro name detection | `sudo apt install lsb-release` |
| `dpkg` or `rpm` | Package inspection | Pre-installed on apt/rpm systems |
| `du`, `df`, `ls` | Disk and permission info | Pre-installed (coreutils) |
| `awk`, `grep`, `cut` | Text processing | Pre-installed |
| `vlc` | Required for Script 2 & 3 | `sudo apt install vlc` |

> All scripts were written and tested on **Ubuntu 24.04 LTS**.

---

## How to Run the Scripts

**Step 1 — Clone the repository**
```bash
git clone git@github.com:tyagishubh17/oss-audit-24BCY10016.git
cd oss-audit-24BCY10016
```

**Step 2 — Make all scripts executable**
```bash
chmod +x script1_system_identity.sh
chmod +x script2_package_inspector.sh
chmod +x script3_disk_permission_auditor.sh
chmod +x script4_log_analyzer.sh
chmod +x script5_manifesto_generator.sh
```

---

## Script Descriptions

---

### Script 1 — System Identity Report
**File:** `script1_system_identity.sh`

Displays a welcome screen with key information about the Linux system — Distribution name, Kernel version, Logged-In user, Home Directory, Uptime, Current Date/Time, and the Open-source license that covers the OS (GPL v2).

**Concepts used:** variables, `echo`, command substitution `$()`, output formatting

**Run:**
```bash
bash script1_system_identity.sh
```

---

### Script 2 — FOSS Package Inspector
**File:** `script2_package_inspector.sh`

Checks whether VLC is installed on the system and prints its version, license, and maintainer details. A `case` statement then prints a short philosophy note for chosen software (VLC) and three other supported packages (VLC, Apache, Firefox, Python).

**Concepts used:** `if-then-else`, `case` statement, `dpkg`/`rpm`, pipe with `grep`

**Run:**
```bash
bash script2_package_inspector.sh
```

> The script auto-detects whether you are on an apt-based (Ubuntu) or rpm-based (Fedora) system.

---

### Script 3 — Disk and Permission Auditor
**File:** `script3_disk_permission_auditor.sh`

Loops through seven important Linux system directories (`/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`, `/usr/share`, `/var/lib`) and reports Permissions, Owner, Group, and Disk usage for each. Also separately checks VLC's user config directory at `~/.config/vlc`.

**Concepts used:** `for` loop, arrays, `ls -ld`, `du -sh`, `df -h`, `awk`, `cut`

**Run:**
```bash
bash script3_disk_permission_auditor.sh
```

---

### Script 4 — Log File Analyzer
**File:** `script4_log_analyzer.sh`

Reads a log file line by line, counts how many lines contain a given keyword, prints the last 5 matching Lines, calculates a Match Percentage, and gives a verdict. Includes a retry loop if the file is found to be empty.

**Concepts used:** `while read` loop, `if-then`, counter variables, command-line arguments `$1`/`$2`, `grep`, `tail`

**Run:**
```bash
#Basic usage — searches for "error" by default
bash script4_log_analyzer.sh /var/log/syslog

# Custom keyword "Warning"
bash script4_log_analyzer.sh /var/log/syslog WARNING

```

---

### Script 5 — Open Source Manifesto Generator
**File:** `script5_manifesto_generator.sh`

Asks the user three interactive questions about their relationship with Open-Source Software, then composes a personalised philosophy statement by combining their answers with a written template. Saves the result to `manifesto_[username].txt` and prints it to the terminal.

**Concepts used:** `read` for user input, string concatenation, writing to file with `>`, `date` command, alias concept (demonstrated via comment)

**Run:**
```bash
bash script5_manifesto_generator.sh
```

The generated manifesto is saved as `manifesto_[your-linux-username].txt` in the current directory.

---

## Points to Consider

- Scripts 1–3 and 5 run without any arguments.
- Script 4 requires a log file path as an argument. Use any readable file under `/var/log/`.
- None of the scripts require `sudo` or root access to run.
- If VLC is not installed, Scripts 2 and 3 will handle it gracefully and print install instructions.


## 👤 Author

**SHUBH TYAGI** <br>
Mail: tyagishubh.workspace@gmail.com
