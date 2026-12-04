{ config, pkgs, ... }: {

  system.activationScripts.postUserActivation.text = ''
    # Base/Common - can be overridden
      sudo pmset -a displaysleep 4
    # Battery Power (BAT -b)
      pmset -b hibernatemode 3
    # UPS (UPS -u)
      # Behave just like on battery
  '';
}
