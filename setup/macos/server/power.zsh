#!/usr/bin/env zsh

# Common
  /usr/bin/pmset -a hibernatemode 0 # No unnecessary writes to disk if accidental sleep
  /usr/bin/pmset -a sleep 0 # Never sleep. Keep BOINC / bandwidth sharing / agents active and less WoL complexity
  /usr/bin/pmset -a standby 0
  /usr/bin/pmset -a autopoweroff 0
  /usr/bin/pmset -a powernap 0 # No abnormal sleep states
  /usr/bin/pmset -a womp 1 # WoL fallback if accidental sleep
  /usr/bin/pmset -a disksleep 0 # Better HDD lifespan.
  /usr/bin/pmset -a autorestart 1 # Autostart system on power/system failure
# UPS / Power banks (UPS -u)
  # Critical situation, save data. WoL after power is back
  /usr/bin/pmset -u hibernatemode 3   # Keeps RAM + NIC powered for WoL while UPS has charge, writes sleepimage as backup
  /usr/bin/pmset -u sleep 3           # Idle sleep after 3 min on UPS
  /usr/bin/pmset -u haltlevel 25      # Force clean shutdown at 25% UPS battery (overrides active workloads)
  /usr/bin/pmset -u haltremain 5      # Or force clean shutdown when 5 min of UPS runtime remain
