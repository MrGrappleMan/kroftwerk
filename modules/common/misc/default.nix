{ config, pkgs, ... }: {

  system.activationScripts.postActivation.text = ''
    echo "⚙️ Running miscellaneous system tweaks..."
    # Enable Firewall
    /usr/libexec/ApplicationFirewall/socketfilterfw --setglobalstate on || true

    # Time Machine
      #tmutil enable
        # Performs automatic backups to an external drive
        # Internal NAND wear: Zero
        # External drive wear: High
      /usr/bin/tmutil enablelocal || true
        # Performs local APFS backups, not needing an external drive
        # Internal NAND wear: Negligible, only records metadata

    # Set Safari as the default browser (installed in client profile)
    if [ -x /opt/homebrew/bin/defaultbrowser ]; then
      sudo -u "${config.system.primaryUser}" /opt/homebrew/bin/defaultbrowser safari || true
    fi
  '';
}
