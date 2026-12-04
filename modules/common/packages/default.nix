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
      enableRosetta = false; # Remove compatibility
      # Enable Homebrew analytics - https://docs.brew.sh/Analytics
      # Helps maintainers fix bugs, saves time, private with only relevant data sent
      enableAnalytics = true;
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
        "homebrew/cask-cask"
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
