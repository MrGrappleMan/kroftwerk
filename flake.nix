{
  description = "A modern macOS productivity kit with system enhancements";
  inputs = {
    lix-module = {
      url = "https://git.lix.systems/lix-project/nixos-module/archive/main.tar.gz";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixai.url = "github:olafkfreund/nix-ai-help";
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-homebrew.url = "github:zhaofengli/nix-homebrew";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
  };
  outputs = { self, nixpkgs, lix-module, nix-darwin, nix-homebrew, home-manager, flake-parts, ... }@inputs:
    let
      commonModules = [
        lix-module.darwinModules.lixFromNixpkgs
        nix-homebrew.darwinModules.nix-homebrew
        home-manager.darwinModules.home-manager
        {
          nixpkgs.hostPlatform = "aarch64-darwin";
          system.stateVersion = 6;
        }
        ./modules/common/defaults
        ./modules/common/home-manager
        ./modules/common/launchctl
        ./modules/common/misc
        ./modules/common/pkg-brew
        ./modules/common/pmset
      ];
    in
    {
      darwinConfigurations = {
        "client" = nix-darwin.lib.darwinSystem {
          modules = commonModules ++ [
            ./modules/client/pkg-brew
            ./modules/client/pmset
          ];
        };
        "server" = nix-darwin.lib.darwinSystem {
          modules = commonModules ++ [
            ./modules/server/pkg-brew
            ./modules/server/pmset
          ];
        };
      };
    };
}
