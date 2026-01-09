# 🧹 Advanced Session Cleaner

![Bash](https://img.shields.io/badge/Language-Bash-4EAA25?style=for-the-badge&logo=gnu-bash&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-Linux%20%7C%20macOS-important?style=for-the-badge)
![42](https://img.shields.io/badge/42-Student-000000?style=for-the-badge)

A powerful, intelligent shell script designed to reclaim storage space on restricted environments (like 42 School workstations) or personal Linux setups. It uses smart pattern matching to find cache directories rather than relying on hardcoded lists.

```text
        ██████  █    ██  ██▓███  ▓█████  ██▀███  
      ▒██    ▒  ██  ▓██▒▓██░  ██▒▓█   ▀ ▓██ ▒ ██▒
      ░ ▓██▄   ▓██  ▒██░▓██░ ██▓▒▒███   ▓██ ░▄█ ▒
        ▒   ██▒▓▓█  ░██░▒██▄█▓▒ ▒▒▓█  ▄ ▒██▀▀█▄  
      ▒██████▒▒▒▒█████▓ ▒██▒ ░  ░░▒████▒░██▓ ▒██▒
      ▒ ▒▓▒ ▒ ░░▒▓▒ ▒ ▒ ▒▓▒░ ░  ░░░ ▒░ ░░ ▒▓ ░▒▓░
      ░ ░▒  ░ ░░░▒░ ░ ░ ░▒ ░      ░ ░  ░  ░▒ ░ ▒░
      ░  ░  ░   ░░░ ░ ░ ░░          ░     ░░   ░ 
            ░     ░                 ░  ░   ░     
                                                            
 ▄████▄   ██▓    ▓█████ ▄▄▄       ███▄    █ ▓█████  ██▀███  
▒██▀ ▀█  ▓██▒    ▓█   ▀▒████▄     ██ ▀█   █ ▓█   ▀ ▓██ ▒ ██▒
▒▓█    ▄ ▒██░    ▒███  ▒██  ▀█▄  ▓██  ▀█ ██▒▒███   ▓██ ░▄█ ▒
▒▓▓▄ ▄██▒▒██░    ▒▓█  ▄░██▄▄▄▄██ ▓██▒  ▐▌██▒▒▓█  ▄ ▒██▀▀█▄  
▒ ▓███▀ ░░██████▒░▒████▒▓█   ▓██▒▒██░   ▓██░░▒████▒░██▓ ▒██▒
░ ░▒ ▒  ░░ ▒░▓  ░░░ ▒░ ░▒▒   ▓▒█░░ ▒░   ▒ ▒ ░░ ▒░ ░░ ▒▓ ░▒▓░
  ░  ▒   ░ ░ ▒  ░ ░ ░  ░ ▒   ▒▒ ░░ ░░   ░ ▒░ ░ ░  ░  ░▒ ░ ▒░
░          ░ ░      ░    ░   ▒      ░   ░ ░    ░     ░░   ░ 
░ ░          ░  ░   ░  ░     ░  ░         ░    ░  ░   ░     
░   
                                      				by und3rr00t
```
---
## Features

* **Safety First:** Includes a `--dry-run` mode to preview what will be deleted without touching your files.
* **mart Discovery Engine:** Instead of deleting specific folders for every app, it scans your `~/.config and` `~/.var/app` directories for common cache patterns (e.g., `Cache`, `Code Cache`, `Crashpad`, `Service Worker`).
* **Docker Integration:** Safely prunes unused Docker objects (stopped containers, dangling images) using native Docker commands.
* **Dev-Tool Focused:** Specifically targets package manager caches (NPM, Yarn, Cargo, Pip, Gradle, Gem).
* **42 School Optimized:** Removes specific temporary files associated with the 42 environment (Piscine videos, .42_cache).

---
## Installation

 **Clone the repository && install**
```Bash
git clone https://github.com/und3rr00t/Super_Cleaner.git ; cd Super_Cleaner ; chmod +x install.sh ; ./install.sh
```
```Bash
#zsh
source ~/.zshrc
#bash
source ~/.bashrc
```

---
## Usage

* **Standard Clean**
Run the script to clean your session immediately:
```Bash
clean
```
* **Dry Run (Safe Mode)**
See exactly what files would be deleted *without* actually deleting them:
```Bash
clean --dry-run
#OR
clean -d
```
**Verbose Mode**
See every single file being deleted in real-time:
```Bash
clean --verbose
#OR
clean -v
```
#### Advanced Options

| Flag | Description |
| :--- | :--- |
| `-d`, `--dry-run` | **Safe Mode:** Scans and lists files to be deleted without actually removing them. |
| `-v`, `--verbose` | **Loud Mode:** Prints every single file as it gets deleted. |
| `-h`, `--help` | Shows the help menu. |

#### What Gets Cleaned?

| Category | Targets |
| :--- | :--- |
| **System** | `~/.cache/*`, `~/.local/share/Trash/*`, `.DS_Store`, Thumbnails |
| **Browsers** | Chrome, Firefox, Brave, Chromium (Cache & Service Workers) |
| **Development** | VSCode (`workspaceStorage`, `CachedData`), Discord, Slack |
| **Package Managers** | NPM, Yarn, Cargo (Rust), Pip (Python), Gem (Ruby), Gradle |
| **Docker** | `docker system prune -f` (Stopped containers & unused networks) |
| **42 Specific** | `.42_cache`, `.42_cache_bak`, Piscine mp4s |

---
## Disclaimer

While this script is designed to be safe (it targets caches, not configuration files), **always run a Dry Run (`-d`) first** to ensure it won't delete something you need. I am not responsible for any lost data.

## Author & Ownership

This project is created and maintained by **[und3rr00t](https://github.com/und3rr00t)**.

* **Developer:** und3rr00t
* **GitHub:** [github.com/und3rr00t](https://github.com/und3rr00t)
* **Copyright:** © 2026 und3rr00t. All rights reserved.

<div align="center">
  <a href="https://github.com/und3rr00t">
    <img src="https://img.shields.io/badge/GitHub-und3rr00t-181717?style=for-the-badge&logo=github" alt="GitHub">
  </a>
</div>
