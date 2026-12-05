{ config, pkgs, lib, ... }:

let
  # Dynamically fetch the username executing nix-darwin / darwin-rebuild
  # Fallback to "admin" if env vars are empty during pure evaluations
  targetUser =
    let
      kroftwerkUser = builtins.getEnv "KROFTWERK_USER";
      sudoUser = builtins.getEnv "SUDO_USER";
      envUser = builtins.getEnv "USER";
    in
    if kroftwerkUser != "" then kroftwerkUser
    else if sudoUser != "" then sudoUser
    else if envUser != "" && envUser != "root" then envUser
    else "admin";
in
{
  # 1. Enable nix-darwin's primary user and user management dynamically for targetUser
  system.primaryUser = targetUser;

  users.users.${targetUser} = {
    name = targetUser;
    home = "/Users/${targetUser}";
  };

  # 2. Configure Home Manager dynamically
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;

    # Pass targetUser and targetHome down to Home Manager submodules
    extraSpecialArgs = {
      inherit targetUser;
      targetHome = "/Users/${targetUser}";
    };

    # Dynamically bind the configuration to targetUser
    users.${targetUser} = { pkgs, ... }: {
      # Matches home-manager state version
      home.stateVersion = "24.05";

      # Recursively map all dotfiles/contents from home-contents/ (if present) to ~/
      # Setting 'force = true' ensures pre-existing unmanaged files are overwritten
      home.file = lib.optionalAttrs (builtins.pathExists ../../home-contents) {
        "." = {
          source = ../../home-contents;
          recursive = true;
          force = true; # Force overwrite if target file exists
        };
      };
    };
  };
}