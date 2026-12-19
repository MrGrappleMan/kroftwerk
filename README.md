# 🛠️ KroftWerk

A modern macOS and Linux developer productivity kit with in-depth system enhancements

## ⚝ Features

- Faster navigations with minimal animations
- Better visibility with greater contrast
- Pre-installed modern tools with low resource usage

## ⚠️ Requirements

- Authentic Apple Silicon device
- SIP enabled
- Latest macOS, beta acceptable
- Full machine ownership
- Single user only, root not considered in this

## 🔢 Expected setup

1. Client

Quiet workspace, portability, better battery

- Physically interactive main workstation
- Avoids Electron apps and heavy workloads
- Offloads intensive tasks over SSH/Tailscale
- Saves power as much as it can
- Good with Macbook Air, Macbook Neo
- Acceptable with Macbook Pro, performance will go unused

2. Server

Better performance, optimal airflow, no energy restrictions.
Apple designed these machines with frontend/direct usage in mind
though they work excpetionally well for home clusters and HPC.

- AC power exclusive Macs
- Runs heavy workloads
- Ethernet only
- Never sleeps unless UPS
- FileVault off, auto login optional
- Headless, dummy adapter not needed
- Optional fallbacks - WiFi, WoL, GUI screen sharing
- Good with Mac Mini, Mac Studio
- Acceptable with iMacs, screen goes unutilized

## ⚙️ Install

Save your work before running this
Run this in any terminal and follow the instructions

```zsh
zsh -c "$(curl -H "Cache-Control: no-cache, no-store, must-revalidate" -H "Pragma: no-cache" -H "Expires: 0" -sSL https://raw.githubusercontent.com/MrGrappleMan/kroftwerk/refs/heads/main/start.sh)"
```

## ⏹️ App selection

Standards for how programs/apps are chosen

- Prefer modern, native equivalents with low overhead
- Strong bias to Rust usage
- Electron avoided
- Context-specific installs for each device type
- Do not require SIP to be off
