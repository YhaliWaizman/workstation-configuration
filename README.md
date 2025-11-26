# Workstation Configuration Repository

This repository contains my personal configuration files for a Linux-based development workstation, currently running Arch Linux.

Feel free to use!!

## Files Overview

### `.zshrc`
**Location:** `.zshrc`

**Utility:** Configuration file for the Zsh shell that sets up the user's terminal environment.

**Cool Customized Stuff:**
- automatically attaches to or creates a tmux session on shell start (skips in VS Code)
- `fzf` for fuzzy finding and `zoxide` for smart directory navigation

---

### `.tmux.conf`
**Location:** `.tmux.conf`

**Utility:** Configuration file for tmux (terminal multiplexer) that enhances terminal workflow.

**important** - `Ctrl+A` instead of default `Ctrl+B`

**Cool Customized Stuff:**
- Vim-style navigation - with Alt+hjkl for moving between panes
- Intuitive splitting (`|` for vertical and `-` for horizontal)

---

### `.vscode.json`
**Location:** Typically copied to `~/.config/Code/User/settings.json`

**Utility:** VS Code user settings that customize the editor experience.

---

### `update.service` & `update.timer`
**Location:** `/etc/systemd/system/`

**Utility:** Systemd service and timer units that automate weekly system updates on Arch Linux.

**Cool Features:**
- **Automated maintenance** - runs `pacman -Syu --noconfirm` weekly without user intervention
- **Persistent timer** ensures updates run even if the system was off during scheduled time
- **Oneshot service** for reliable execution without lingering processes

---
