# Shell Scripts (Q2, CO2)

| Script | What it does | Example |
|--------|--------------|---------|
| `sysinfo.sh` | Report with name, roll number, date, CPU model and cores, RAM, top 3 processes by CPU | `./ShellScripts/sysinfo.sh` |
| `backup.sh` | Compressed `.tar.gz` backup to `~/DeveloperPortfolio_Backups/` with a log file | `./ShellScripts/backup.sh ~/DeveloperPortfolio` |
| `file_organizer.sh` | Extra: moves files into folders by type | `./ShellScripts/file_organizer.sh ~/Downloads` |

Make them executable first:

```bash
chmod +x ShellScripts/*.sh
```

`sysinfo_output.txt` holds a saved run of `sysinfo.sh`. The backup demo screenshot is `Screenshots/backup_demo.png`.
