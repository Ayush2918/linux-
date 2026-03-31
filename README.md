# oss-audit-24BCY10192

**Student Name:** Ayush Srivastava  
**Registration Number:** 24BCY10192  
**Course:** Open Source Software  
**Software Chosen:** Git  
**Environment:** Kali Linux  

---

## Scripts Overview

| Script | Purpose | Key Concepts |
|--------|---------|--------------|
| `script1.sh` | System Identity Report — shows distro, kernel, user, uptime, date | Variables, command substitution `$()`, `echo`, formatting |
| `script2.sh` | FOSS Package Inspector — checks if Git is installed and shows version | `if/else`, `dpkg -l`, `grep`, `case` statement |
| `script3.sh` | Disk & Permission Auditor — audits key system directories | Arrays, `for` loop, `ls -ld`, `du -sh`, `awk` |
| `script4.sh` | Log File Analyzer — reads log line by line, counts keyword matches | `while IFS= read -r` loop, `if/then`, counter variable, `$1` `$2` arguments |
| `script5.sh` | Manifesto Generator — takes user input and saves to a `.txt` file | `read -p`, string interpolation, `>` and `>>` redirection |

---

## How to Run

### Requirements
- Kali Linux / Ubuntu / Debian
- Bash shell
- Git installed: `sudo apt install git`

### Steps

```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/oss-audit-24BCY10192.git
cd oss-audit-24BCY10192/scripts

# Make all scripts executable
chmod +x *.sh

# Run each script
./script1.sh
./script2.sh
./script3.sh
./script4.sh                              # auto-detects log file, keyword defaults to 'error'
./script4.sh /var/log/dpkg.log installed  # custom log file and keyword
./script5.sh
```

### Script 4 — examples
```bash
./script4.sh /var/log/dpkg.log installed
./script4.sh /var/log/auth.log failure
./script4.sh /var/log/kern.log warning
```

---

## Repository Structure

```
oss-audit-24BCY10192/
├── README.md
├── scripts/
│   ├── script1.sh
│   ├── script2.sh
│   ├── script3.sh
│   ├── script4.sh
│   └── script5.sh
└── report/
    └── report.pdf
```
