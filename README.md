# Beginner Developer Ecosystem Portfolio

**Name:** Tanishk Choudhary
**Program:** B.Tech CSE (AI-ML), 1st Semester · K.R. Mangalam University
**GitHub:** [teenguyy](https://github.com/teenguyy) | **LinkedIn:** [LinkedIn Profile](https://www.linkedin.com/in/tanishk-choudhary-275720430)

This repository is my capstone portfolio. It gathers evidence from all four semester labs: working on Linux, automating tasks with Bash, using Git and a web API, and building a professional developer profile.

---

## Repository Structure

```
DeveloperPortfolio/
├── Linux/          Q1 (CO1): system profile and Linux command outputs
├── ShellScripts/   Q2 (CO2): Bash automation scripts
├── API/            Q3 (CO3): Python API script and JSON response
├── Portfolio/      Q4 (CO4): resume, learning roadmap, LinkedIn screenshot
├── Screenshots/    Supporting screenshots for every section
└── README.md       This overview
```

---

## Q1: Linux (CO1)

| File | What it contains |
|------|------------------|
| `collect_linux_info.sh` | Script that runs the commands and saves their output |
| `system_profile.md` | OS, kernel, CPU, memory, disk and user details |
| `command_outputs.txt` | Output of basic file, permission, process and search commands |

All commands were run on Ubuntu (WSL2) on my laptop. `run_all.sh` in the project root runs every task in order.

Commands used include `uname`, `cat /etc/os-release`, `lscpu`, `free -h`, `df -h`, `whoami`, `ls -l`, `chmod`, `ps`, `grep`, `find` and `wc`.

## Q2: Shell Scripts (CO2)

| Script | Purpose |
|--------|---------|
| `sysinfo.sh` | Prints a quick system health report |
| `backup.sh` | Creates a timestamped `.tar.gz` backup of a folder |
| `file_organizer.sh` | Sorts files into folders by file type |

Run any script with:

```bash
chmod +x ShellScripts/*.sh
./ShellScripts/sysinfo.sh
```

## Q3: API (CO3)

`fetch_api.py` calls the public **GitHub REST API** (`https://api.github.com/users/<username>`), prints a short summary and saves the full reply to `response.json`. It uses only the Python standard library.

```bash
python3 API/fetch_api.py teenguyy
```

Version control: this project was built with Git, using small, meaningful commits (see the commit history).

## Q4: Professional Portfolio (CO4)

| File | Description |
|------|-------------|
| `Resume.pdf` | One-page professional resume |
| `Roadmap.md` | Structured 12-month learning roadmap |
| `linkedin_profile.png` | Screenshot of my LinkedIn profile |

## Screenshots

The `Screenshots/` folder holds proof of each step: terminal output, scripts running, the API result and my GitHub and LinkedIn profiles.

---

## Tools and Technologies

Linux · Bash · Git · GitHub · Python 3 · REST APIs · JSON · Markdown

## What I Learned

- Navigating and managing a Linux system from the command line
- Automating repetitive tasks with shell scripts
- Tracking work with Git and publishing it on GitHub
- Calling a web API and handling JSON data in Python
- Documenting projects in Markdown and presenting myself professionally
