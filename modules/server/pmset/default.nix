{ config, pkgs, ... }: {

  system.activationScripts.postUserActivation.text = ''
    # Wall power (charger also applicable to this, yet irrelevant)
      # For high uptime, better disk lifespan
      # Avoid on client to prevent power bank as charger confusion by system.
      # Sleep is not needed to save power, as well as keeping another Tailscale device to WoL this device.
      pmset -c hibernatemode 0 # No unnecessary writes to disk.
      pmset -c sleep 0 # Never sleep. Keep some bandwith sharing service active.
      pmset -c standby 0
      pmset -c autopoweroff 0
      pmset -c womp 1 # WoL fallback
      pmset -c disksleep 60 # Better HDD lifespan.
      pmset -c autorestart 1 # Autostart system on power/system failure
    # UPS / Power banks (UPS -u)
        # For a server, it is a critical situation, permit sleep with grace period
        # Sometimes power can fluctuate, but not go out entirely
        # 5 minutes till assuming something is wrong is acceptable
        pmset -c hibernatemode 0 # Hibernate immediately on sleep, standby value is ignored
        pmset -c sleep 5 # Trigger sleep after 5 min
  '';
}
