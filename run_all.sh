#!/bin/bash
# run_all.sh - runs every portfolio task, pausing after each section for a screenshot.
# Usage (inside Ubuntu/WSL, from the DeveloperPortfolio folder): bash run_all.sh

cd "$(dirname "$0")" || exit 1
ROOT=$(pwd)

pause() {
    printf '\e]0;SCREENSHOT NOW: Win+PrtScn, then press Enter\a'
    echo
    read -r -p "--- press Enter to continue ---" _
    clear
}

section() {
    echo "=================================================="
    echo "  $1"
    echo "=================================================="
}

clear
# ---------- Q1 ----------
section "Q1 | Linux system profile and commands"
echo "\$ whoami";    whoami
echo "\$ hostname";  hostname
echo "\$ uname -a";  uname -a
echo "\$ grep PRETTY_NAME /etc/os-release"; grep PRETTY_NAME /etc/os-release
echo "\$ free -h";   free -h
echo "\$ df -h /";   df -h /
echo "\$ ls -l";     ls -l
echo
echo "\$ bash Linux/collect_linux_info.sh"
bash Linux/collect_linux_info.sh
pause

# ---------- Q2 ----------
section "Q2 | sysinfo.sh"
mkdir -p ShellScripts/outputs
bash ShellScripts/sysinfo.sh | tee ShellScripts/outputs/sysinfo_output.txt
pause

section "Q2 | file_organizer.sh and backup.sh"
rm -rf ~/portfolio_demo && mkdir -p ~/portfolio_demo/sample_files
touch ~/portfolio_demo/sample_files/{photo.jpg,notes.txt,report.pdf,song.mp3,script.py,archive.zip}
cd ~/portfolio_demo || exit 1
{
  echo "\$ ls sample_files"; ls sample_files; echo
  echo "\$ ./file_organizer.sh sample_files"; bash "$ROOT/ShellScripts/file_organizer.sh" sample_files; echo
  echo "\$ ./backup.sh sample_files backups"; bash "$ROOT/ShellScripts/backup.sh" sample_files backups; echo
  echo "\$ ls backups"; ls backups
} 2>&1 | tee "$ROOT/ShellScripts/outputs/organizer_backup_output.txt"
cd "$ROOT" || exit 1
pause

# ---------- Q3 ----------
section "Q3 | GitHub API (fetch_api.py)"
cd API || exit 1
python3 fetch_api.py teenguyy | tee api_output.txt
echo
echo "\$ head -15 response.json"; head -15 response.json
cd "$ROOT" || exit 1
pause

printf '\e]0;Ubuntu\a'
echo "All done. Screenshots are in your Pictures > Screenshots folder."
