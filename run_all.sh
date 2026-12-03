#!/bin/bash
# run_all.sh - regenerates every output file for the capstone on this machine.
# Author: Tanishk Choudhary
# Usage (inside Ubuntu/WSL, from the DeveloperPortfolio folder): bash run_all.sh
# It pauses after each step so you can take a screenshot.

cd "$(dirname "$0")" || exit 1

pause() { echo; read -r -p "--- take a screenshot if needed, then press Enter ---" _; clear; }
section() { echo "=================================================="; echo "  $1"; echo "=================================================="; }

chmod +x ShellScripts/*.sh Linux/*.sh

clear
# ---------- Q1 ----------
section "Q1 | system info + commands_output.txt"
lscpu | grep -E "Model name|^CPU\(s\)|Core\(s\) per socket|Thread\(s\) per core"
free -h
lsblk -d -o NAME,SIZE,ROTA,TYPE
uname -a
echo
./Linux/collect_linux_info.sh
pause

# ---------- Q2 ----------
section "Q2 | sysinfo.sh"
./ShellScripts/sysinfo.sh | tee ShellScripts/sysinfo_output.txt
pause

section "Q2 | backup.sh  (screenshot this -> Screenshots/backup_demo.png)"
echo "\$ ./ShellScripts/backup.sh"
./ShellScripts/backup.sh
echo
echo "\$ ./ShellScripts/backup.sh $(pwd)"
./ShellScripts/backup.sh "$(pwd)"
echo
echo "\$ tail -3 ~/DeveloperPortfolio_Backups/backup.log"
tail -3 ~/DeveloperPortfolio_Backups/backup.log
pause

# ---------- Q3 ----------
section "Q3 | GitHub API + jq"
command -v jq >/dev/null || { echo "jq missing: run  sudo apt install curl jq -y"; exit 1; }
curl -s https://api.github.com/users/teenguyy > API/github_profile.json
echo "\$ cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'"
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' | tee API/github_profile_fields.txt
echo
curl -s https://jsonplaceholder.typicode.com/posts > API/sample_posts.json
echo "\$ cat API/sample_posts.json | jq length"
cat API/sample_posts.json | jq length
echo
echo "Status codes:"
echo "  github user        -> $(curl -s -o /dev/null -w '%{http_code}' https://api.github.com/users/teenguyy)"
echo "  non-existent user  -> $(curl -s -o /dev/null -w '%{http_code}' https://api.github.com/users/this-user-does-not-exist-xyz-123)"
pause

section "Q3 | git log --oneline"
git log --oneline
echo
echo "All outputs regenerated."
