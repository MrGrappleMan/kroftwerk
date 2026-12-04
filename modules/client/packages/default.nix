{ config, lib, pkgs, ... }:

with lib;

{
  config = {
    homebrew = {
      brews = [
        "defaultbrowser"
        "sshuttle"
        "jjui"
        "podman-tui"
        "kubectl"
        "bitchat-tui"
      ];
      casks = [
        "onionhop"
        "glazewm"
        "zebar"
        "raycast"
        "onlyoffice"
        "gitcomet"
        "zed"
        "warp"
        "tor-browser@alpha"
        "moonlight"
        "obs"
        "localsend"
      ];
      masApps = ]
        "speedtest-by-ookla" = 1153157709;
      ];
    };
  };
}
