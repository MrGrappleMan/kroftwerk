# 🛠️ KroftW3rk

A workstation/server focused macOS productivity kit with system enhancements

## ⚠️ Requirements

- Authentic Apple Silicon device
- SIP enabled
- Latest macOS, beta preferred
- Part of sudoers/admin access
- Single user only

## 🔢 Expected setup

1. Client

Quiet workspace, portability, better battery

- Physically interactive main workstation
- Avoids Electron apps and heavy workloads
- Offloads intensive tasks over SSH/Tailscale
- Saves power as much as it can
- Expects Macbook Air, Macbook Neo
- Compatible with Macbook Pro

2. Server

Better performance, optimal airflow, no battery drain

- AC power exclusive Macs
- Runs heavy workloads
- Ethernet only
- Never sleeps
- FileVault off, auto login on
- Headless - get a dummy display adapter
- Optional fallbacks - WiFi, WoL, GUI screen sharing
- Prefer a Mac Mini or Mac Studio
- Compatible with iMacs

For standard x86/arm PCs, use a distro with no DE
in depth development is yet to be done.

## ⚙️ Install

Save any important work prior execution
Run this in any terminal and follow the instructions

```zsh
zsh -c "$(curl -H "Cache-Control: no-cache, no-store, must-revalidate" -H "Pragma: no-cache" -H "Expires: 0" -sSL https://raw.githubusercontent.com/MrGrappleMan/kroftwerk/refs/heads/main/start.sh)"
```
