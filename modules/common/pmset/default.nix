{ config, pkgs, ... }: {

  system.activationScripts.postActivation.text = ''
    /usr/bin/pmset -a powermode 0 || true
      # Set to auto for all power sources, intelligent regulation.
    /usr/bin/pmset -a standby 1 || true
      # ... > Sleep > [ Standby, proceed to trigger hibernation if 1 ] > Write to disk > ...
      # Works on HB25/HB3, not HB0. Entering standby stops power nap functionality.
  '';
}
