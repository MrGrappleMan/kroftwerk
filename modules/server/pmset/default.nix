{ config, lib, pkgs, ... }: {

  system.activationScripts.postActivation.text = lib.mkAfter ''
    # Base/Common - can be overridden
      /usr/bin/pmset -a hibernatemode 0 || true # No unnecessary writes to disk if accidental sleep
      /usr/bin/pmset -a sleep 0 || true # Never sleep. Keep BOINC / bandwidth sharing / agents active and less WoL complexity
      /usr/bin/pmset -a standby 0 || true
      /usr/bin/pmset -a autopoweroff 0 || true
      /usr/bin/pmset -a powernap 0 || true # No abnormal sleep states
      /usr/bin/pmset -a womp 1 || true # WoL fallback if accidental sleep
      /usr/bin/pmset -a disksleep 0 || true # Better HDD lifespan.
      /usr/bin/pmset -a autorestart 1 || true # Autostart system on power/system failure
    # UPS / Power banks (UPS -u)
      # Critical situation, save data. WoL after power is back
      /usr/bin/pmset -u hibernatemode 3 || true   # Keeps RAM + NIC powered for WoL while UPS has charge, writes sleepimage as backup
      /usr/bin/pmset -u sleep 3 || true           # Idle sleep after 3 min on UPS
      /usr/bin/pmset -u haltlevel 25 || true      # Force clean shutdown at 25% UPS battery (overrides active workloads)
      /usr/bin/pmset -u haltremain 5 || true      # Or force clean shutdown when 5 min of UPS runtime remain
  '';
}
