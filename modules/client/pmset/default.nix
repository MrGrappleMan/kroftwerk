{ config, pkgs, ... }: {

  system.activationScripts.postUserActivation.text = ''
    # General
      sudo pmset -a displaysleep 4
    # Battery Power (BAT -b)
      # Standard behavior
      pmset -b hibernatemode 3
    # UPS / Power banks (UPS -u)
      # Behave just like on battery, sustain performance
      # It is usually not critical when the user plugs this on a laptop

  '';
}
