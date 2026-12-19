#!/usr/bin/env zsh

# 1. User-level agent (replaces launchd.user.agents."com.apple.ReportCrash")
launchctl enable gui/$(id -u)/com.apple.ReportCrash
launchctl bootstrap gui/$(id -u) /System/Library/LaunchAgents/com.apple.ReportCrash.plist

# 2. System-level daemon (replaces launchd.daemons."com.apple.ReportCrash.Root")
sudo launchctl enable system/com.apple.ReportCrash.Root
sudo launchctl bootstrap system /System/Library/LaunchDaemons/com.apple.ReportCrash.Root.plist
