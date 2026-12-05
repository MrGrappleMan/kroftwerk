{ config, lib, pkgs, ... }:

with lib;

{
  imports = [

  ];

  # Allow modular installation of package group
  options.bento.profiles = {
    creative.enable = mkEnableOption "Creativity tools";
    cybersec.enable = mkEnableOption "Cybersecurity tools";
  };

  config = {
    nix-homebrew = {
      enable = true;
      user = config.system.primaryUser;
      enableRosetta = false; # Remove compatibility
      autoMigrate = true; # Adopt existing Homebrew installation if present
    };
    # Global homebrew config and packages
    homebrew = {
        enable = true;
        onActivation = {
          autoUpdate = true;
          upgrade = true;
          cleanup = "none";
      };

      # Repos / Taps - get all for fast access
      taps = [
        "pol-rivero/tap"
        "glzr-io/tap"
        "domt4/autoupdate"
        "center2055/onionhop"
        "vaibhav-mattoo/bitchat-tui"
        "teamookla/speedtest"
      ];
      brews = [
        "tailscale"
        "wireguard"
        "mosh"
        "tor"
        "snowflake"
        "git"
        "git-lfs"
        "jj"
        "python"
        "fish"
        "zoxide"
        "fzf"
        "mas"
    ];
    casks = [
      "macfuse"
      "maintenance"
    ];
    };
  };
}
