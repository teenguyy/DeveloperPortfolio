#!/bin/bash
# collect_linux_info.sh
# Runs the Linux commands for Q1 and saves their output as evidence.
# Usage: bash collect_linux_info.sh   (run from inside the Linux/ folder)

OUT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROFILE="$OUT_DIR/system_profile.md"
CMDS="$OUT_DIR/command_outputs.txt"

# ---------- System profile ----------
{
  echo "# System Profile"
  echo
  echo "_Generated on $(date)_"
  echo
  echo "## Operating System"
  echo '```'
  cat /etc/os-release 2>/dev/null | grep -E '^(NAME|VERSION|PRETTY_NAME)='
  echo '```'
  echo "## Kernel"
  echo '```'
  uname -a
  echo '```'
  echo "## CPU"
  echo '```'
  lscpu 2>/dev/null | grep -E 'Model name|Architecture|^CPU\(s\)|Thread|Core'
  echo '```'
  echo "## Memory"
  echo '```'
  free -h
  echo '```'
  echo "## Disk Usage"
  echo '```'
  df -h /
  echo '```'
  echo "## User and Host"
  echo '```'
  echo "User:     $(whoami)"
  echo "Hostname: $(hostname)"
  echo "Shell:    $SHELL"
  echo "Uptime:   $(uptime -p 2>/dev/null || uptime)"
  echo '```'
} > "$PROFILE"

# ---------- Command outputs ----------
run() {
  echo "\$ $*"
  eval "$@" 2>&1
  echo
}

WORK=$(mktemp -d)
cd "$WORK" || exit 1

{
  echo "Linux Command Outputs - generated on $(date)"
  echo "=================================================="
  echo
  echo "### Navigation"
  run pwd
  run "ls -la /"
  echo "### Files and directories"
  run mkdir -p demo/notes
  run "echo 'Hello Linux' > demo/notes/hello.txt"
  run cat demo/notes/hello.txt
  run cp demo/notes/hello.txt demo/hello_copy.txt
  run mv demo/hello_copy.txt demo/renamed.txt
  run "ls -lR demo"
  echo "### Permissions"
  run "chmod 755 demo/renamed.txt"
  run "ls -l demo/renamed.txt"
  run "chmod u=rw,g=r,o= demo/renamed.txt"
  run "ls -l demo/renamed.txt"
  echo "### Searching and text"
  run "printf 'apple\nbanana\ncherry\napple pie\n' > fruits.txt"
  run "grep -n apple fruits.txt"
  run "wc -l fruits.txt"
  run "sort fruits.txt | uniq"
  run "find . -name '*.txt'"
  echo "### Processes and system"
  run "ps aux | head -5"
  run "whoami"
  run "id"
  run "date"
  run "echo \$PATH"
  run "history | tail -5"
} > "$CMDS"

cd / && rm -rf "$WORK"
echo "Saved: $PROFILE"
echo "Saved: $CMDS"
