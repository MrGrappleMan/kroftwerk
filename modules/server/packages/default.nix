{ config, lib, pkgs, ... }:

with lib;

{
  config = {
    homebrew = {
      brews = [
        "speedtest-cli"
        "rust"
        "swift"
        "xcode-build-server"
        "llvm"
        "gcc"
        "clang"
        "podman"
        "podman-compose"
        "ffmpeg"
        "aria2"
      ];
      casks = [
        "utm"
        "boinc"
        "ollama"
      ];
    };
  };
}
