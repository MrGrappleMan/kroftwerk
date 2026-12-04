{ config, pkgs, ... }: {

  system.activationScripts.postUserActivation.text = ''
     # Base/Common - can be overridden
      pmset -a hibernatemode 0 # No unnecessary writes to disk if accidental sleep
      pmset -a sleep 0 # Never sleep. Keep BOINC / bandwith sharing / agents active and less WoL conplexity
      pmset -a standby 0
      pmset -a autopoweroff 0
      pmset -a powernap 0 # No abnormal sleep states
      pmset -a womp 1 # WoL fallback if accidental sleep
      pmset -a disksleep 0 # Better HDD lifespan.
      pmset -a autorestart 1 # Autostart system on power/system failure
    # UPS / Power banks (UPS -u)
      # Critical situation, save data. WoL after power is back
      pmset -u hibernatemode 3   # Keeps RAM + NIC powered for WoL while UPS has charge, writes sleepimage as backup
      pmset -u sleep 3           # Idle sleep after 3 min on UPS
      pmset -u haltlevel 25      # Force clean shutdown at 25% UPS battery (overrides active workloads)
      pmset -u haltremain 5      # Or force clean shutdown when 5 min of UPS runtime remain
  '';
}
