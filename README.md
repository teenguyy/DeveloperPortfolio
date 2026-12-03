# DeveloperPortfolio

**Tanishk Choudhary** · B.Tech CSE (AI-ML), Semester 1 · K.R. Mangalam University

[GitHub Profile](https://github.com/teenguyy) · [LinkedIn](https://www.linkedin.com/in/tanishk-choudhary-275720430) · [Live Portfolio Website](https://teenguyy.github.io/DeveloperPortfolio)

This repository is my first-semester capstone. It shows the core developer toolchain I learned this semester: working in Linux, automating tasks with Bash, using Git, GitHub and REST APIs, and presenting myself professionally online.

---

## Repository Structure

```
DeveloperPortfolio/
├── Linux/          Q1: system profile, binary conversion, command outputs
├── ShellScripts/   Q2: sysinfo.sh and backup.sh automation scripts
├── API/            Q3: GitHub and JSONPlaceholder API data, API summary
├── Portfolio/      Q4: resume and learning roadmap
├── Screenshots/    Proof screenshots for every section
├── index.html      GitHub Pages portfolio website
└── README.md       This file
```

---

## 1. Linux Commands & System Documentation (CO1)

| File | Contents |
|------|----------|
| [`Linux/system_profile.md`](Linux/system_profile.md) | Hardware/OS table (CPU, RAM, storage, kernel) and manual binary conversions (75 → 1001011, 110101 → 53) |
| [`Linux/commands_output.txt`](Linux/commands_output.txt) | Output of `ls -la ~`, `ps aux \| head -10`, `df -h`, `free -h` |
| [`Linux/collect_linux_info.sh`](Linux/collect_linux_info.sh) | Script that regenerates `commands_output.txt` |

![Linux commands](Screenshots/q1_linux_commands.png)

## 2. Shell Scripting & Automation (CO2)

| Script | Purpose |
|--------|---------|
| [`ShellScripts/sysinfo.sh`](ShellScripts/sysinfo.sh) | Report with my name, roll number, date, CPU, memory and top 3 processes by CPU |
| [`ShellScripts/backup.sh`](ShellScripts/backup.sh) | Creates `~/DeveloperPortfolio_Backups/backup_YYYY-MM-DD_HH-MM-SS.tar.gz` and logs each run |

```bash
chmod +x ShellScripts/*.sh
./ShellScripts/sysinfo.sh > ShellScripts/sysinfo_output.txt
./ShellScripts/backup.sh ~/DeveloperPortfolio
```

![sysinfo.sh output](Screenshots/q2_sysinfo.png)
![backup.sh demo](Screenshots/backup_demo.png)

## 3. GitHub Repository & API Interaction (CO3)

| File | Contents |
|------|----------|
| [`API/github_profile.json`](API/github_profile.json) | My GitHub profile from `api.github.com`, saved with curl |
| [`API/sample_posts.json`](API/sample_posts.json) | 100 posts from JSONPlaceholder |
| [`API/api_summary.md`](API/api_summary.md) | What a REST API is, status codes 200 and 404, and my jq filter explained |

```bash
curl https://api.github.com/users/teenguyy > API/github_profile.json
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

![Git log](Screenshots/q3_git_log.png)
![API output](Screenshots/q3_api_output.png)

## 4. Developer Portfolio & Career Roadmap (CO4)

| File | Contents |
|------|----------|
| [`Portfolio/resume.pdf`](Portfolio/resume.pdf) | One-page technical resume |
| [`Portfolio/learning_roadmap.md`](Portfolio/learning_roadmap.md) | Semester-wise roadmap (Full-Stack track) |
| [`index.html`](index.html) | Portfolio website, live at **https://teenguyy.github.io/DeveloperPortfolio** |

![GitHub profile](Screenshots/github_profile.png)
![LinkedIn profile](Screenshots/linkedin_profile.png)

---

## Tools Used

Ubuntu (WSL2) · Bash · Git · GitHub · GitHub Pages · curl · jq · Python 3 · HTML/CSS · Markdown
