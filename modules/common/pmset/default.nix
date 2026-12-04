{ config, pkgs, ... }: {

  system.activationScripts.postUserActivation.text = ''
    sudo pmset -a powermode 0
      # Set to auto for all power sources, intelligent regulation.
    sudo pmset -a standby 1
      # ... > Sleep > [ Standby, proceed to trigger hibernation if 1 ] > Write to disk > ...
      # Works on HB25/HB3, not HB0. Entering standby stops power nap functionality.
  '';
}
