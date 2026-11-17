#!/usr/bin/env zsh
clear
source ~/.zshrc
cd

# macOS
    if [[ "$OSTYPE" != darwin* ]]; then
        echo "Error: Only macOS is supported" >&2
        echo "Try https://github.com/MrGrappleMan/aldehyde for Linux"
        exit 1
    fi
# Standard user
    if [[ $UID -eq 0 ]]; then
        echo "Error: Do not run this script as root!" >&2
        echo "Run it as shown in the readme only. Standard user permissions are needed" >&2
        exit 1
    fi
# SIP status
    sip_status=$(csrutil status 2>&1)
    if echo "$sip_status" | grep -q "disabled"; then
        echo "Error: SIP is in abnormal state"
        echo "To fix it, follow video or this text if you continue getting this error."
        echo
        echo "Video guide: https://www.youtube.com/watch?v=Fx_1OPFzu88&t=29s"
        echo
        echo "Enter Recovery Mode: Shut down your Mac, then press and hold the power button until the text, \"Loading startup options\" appears."
        echo "Access Terminal: Select Options > Continue, log in, and then navigate to Utilities > Terminal."
        echo "Reset CSRutil: Type \"sudo csrutil reset\", press Return, type Y to confirm, and enter your administrator password."
        echo "Restart: Once the process completes, restart the machine for the changes to take effect."
        echo "Verification: Log back in and run \"csrutil status\" in Terminal again to ensure SIP is enabled."
        echo
        open https://www.youtube.com/watch?v=Fx_1OPFzu88&t=29s
        exit 1
    fi
# Dependencies
    # Get Lix OR Nix to Lix if Nix present
        if command -v nix >/dev/null 2>&1; then
            nix_ver=$(nix --version 2>&1)
            if [[ "$nix_ver" == *"Lix"* ]]; then
                echo
            else
            curl -sSf -L "https://git.lix.systems/lix-project/lix/raw/tag/2.95.3/misc/upgrade-lix.sh" | sudo --preserve-env=PATH bash -s -- 2.95.3
            fi
        else
            curl --proto '=https' --tlsv1.2 -sSf -L https://install.lix.systems/lix | sh -s -- install --no-confirm
        fi
        source ~/.zshrc
    # Brew
        NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
        source ~/.zshrc
        # Git
            brew install -y git
            source ~/.zshrc
# Apply
    # Repo
        rm -rf ~/.config/nix-darwin
        mkdir ~/.config/nix-darwin
        git clone https://github.com/MrGrappleMan/kroftwerk ~/.config/nix-darwin
        cd ~/.config/nix-darwin
    # Apply onto system
        darwin-rebuild switch \
            --flake "$repo_dir#main" \
            --option extra-experimental-features "nix-command flakes" \
            --no-write-lock-file \
            --refresh
# Reboot reminder
    echo "Reboot to apply changes"
