# DevTools HW1 - Bash Scripting Team Submission

This repository contains the team Bash scripting homework submission for Nir, Elad, and Ori.

## Team Members

- Nir - file and directory operations
- Elad - system, time, and user utilities
- Ori - text analysis, cleanup, and comparison utilities

## Folder Layout

```text
26b-10142-bash-nir_elad_ori/
├── README.md
└── scripts/
```

All scripts are located in `scripts/`. Every script has:

- `#!/bin/bash`
- An author comment
- A usage section
- Input validation
- Clear terminal output

## Setup

From this folder, run:

```bash
chmod +x scripts/*.sh
```

Run syntax checks only:

```bash
bash -n scripts/*.sh
```

## Script List

| # | Script | Owner | Purpose |
|---|---|---|---|
| 1 | `backup_directory.sh` | Nir | Create a `.tar.gz` archive from a directory. |
| 2 | `internet_connectivity_log.sh` | Nir | Test connectivity and write a timestamped log line. |
| 3 | `prefix_txt_files.sh` | Nir | Add a prefix to `.txt` files in a directory. Dry-run by default. |
| 4 | `count_file_stats.sh` | Nir | Count lines, words, and characters per file. |
| 5 | `delete_old_files.sh` | Nir | Delete files older than X days. Dry-run by default. |
| 6 | `disk_usage_by_directory.sh` | Elad | Show disk usage for subdirectories. |
| 7 | `random_password.sh` | Elad | Generate a strong random password. |
| 8 | `countdown_timer.sh` | Elad | Run a countdown from `HH:MM:SS`. |
| 9 | `uptime_report.sh` | Elad | Show system uptime and session details. |
| 10 | `directory_inventory.sh` | Elad | Count files, directories, symlinks, and size. |
| 11 | `user_info.sh` | Ori | Show current user details. |
| 12 | `path_permissions_check.sh` | Ori | Check read/write/execute permissions for paths. |
| 13 | `word_frequency.sh` | Ori | Count word frequency in a text file. |
| 14 | `cleanup_temp_project_files.sh` | Ori | Clean generated files such as `.class`, `.pyc`, and `node_modules`. Dry-run by default. |
| 15 | `sort_file_lines.sh` | Ori | Sort lines alphabetically into an output file. |

## Example Commands

```bash
./scripts/backup_directory.sh ~/Documents
./scripts/internet_connectivity_log.sh 8.8.8.8 connectivity.log
./scripts/prefix_txt_files.sh ~/Documents/txt-files HW1_ --execute
./scripts/count_file_stats.sh README.md
./scripts/delete_old_files.sh ~/Downloads 30
./scripts/disk_usage_by_directory.sh ~
./scripts/random_password.sh
./scripts/countdown_timer.sh 00:00:05
./scripts/uptime_report.sh
./scripts/directory_inventory.sh .
./scripts/user_info.sh
./scripts/path_permissions_check.sh README.md scripts
./scripts/word_frequency.sh README.md 10
./scripts/cleanup_temp_project_files.sh .
./scripts/sort_file_lines.sh README.md README.sorted.txt
```

## Safety Notes

The scripts that can rename or delete data are safe by default:

- `prefix_txt_files.sh` only previews renames unless `--execute` is passed.
- `delete_old_files.sh` only previews deletions unless `--execute` is passed.
- `cleanup_temp_project_files.sh` only previews cleanup unless `--execute` is passed.

No script stores secrets, tokens, passwords, or personal data.
