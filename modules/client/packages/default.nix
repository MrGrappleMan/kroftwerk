{ config, lib, pkgs, ... }:

with lib;

{
  config = {
    homebrew = {
      brews = [

      ];
      casks = [

      ];
      masApps = [
        "speedtest-by-ookla" = 1153157709;
      ];
    };
  };
}
