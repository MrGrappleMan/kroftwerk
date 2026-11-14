# 🍥 Bento

A workstation/server focused macOS productivity kit with system enhancements

## ⚡ Features

## ⚠️ Requirements

- Authentic Apple Silicon device
- SIP enabled
- Latest macOS, beta preferred
- Part of sudoers/admin access
- Single user only

## 🔢 Modes for expected setup

1. Interface

- The main workstation you physically interact with
- Acts as an interface for the workstation
- Prefer a Macbook Air or Neo
- Compatible with Macbook Pros

2. Worker

- An AC only powered Mac
- Runs heavy AI/compilation/rendering workloads
- Preferably headless and Ethernet connected
- Treated as a part of your 24/7 homelab
- FileVault off, auto login on
- Have a screen sharing client for tasks that require a GUI
- Prefer a Mac Mini or Mac Studio
- Compatible with iMacs

## ⚙️ Install

Run this in any terminal, follow the instructions, then reboot after \
installation to apply changes

```zsh
zsh -c "$(curl -H "Cache-Control: no-cache, no-store, must-revalidate" -H "Pragma: no-cache" -H "Expires: 0" -sSL https://raw.githubusercontent.com/MrGrappleMan/bento/refs/heads/main/start.sh)"
```
