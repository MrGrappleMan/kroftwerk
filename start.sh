#!/usr/bin/env zsh
set -eo pipefail

clear || true
cd ~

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
sip_status=$(csrutil status 2>&1 || true)
if echo "$sip_status" | grep -qi "disabled"; then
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
    open "https://www.youtube.com/watch?v=Fx_1OPFzu88&t=29s"
    exit 1
fi

# Mode selection (client / server)
mode=""
while [[ $# -gt 0 ]]; do
    case "$1" in
        client|server)
            mode="$1"
            shift
            ;;
        --mode)
            if [[ $# -lt 2 ]] || [[ "$2" != "client" && "$2" != "server" ]]; then
                echo "Error: --mode requires 'client' or 'server'" >&2
                exit 1
            fi
            mode="$2"
            shift 2
            ;;
        -h|--help)
            echo "Usage: start.sh [client|server | --mode client|server]"
            exit 0
            ;;
        *)
            echo "Error: Unknown argument '$1'" >&2
            echo "Usage: start.sh [client|server | --mode client|server]" >&2
            exit 1
            ;;
    esac
done

while [[ "$mode" != "client" && "$mode" != "server" ]]; do
    echo "Select setup mode:"
    echo "  1) client - Workstation / laptop (power saving, GUI apps)"
    echo "  2) server - Always-on Mac mini / Studio (performance, no sleep, headless tools)"
    printf "Enter choice [1/2 or client/server]: "
    if ! read -r choice </dev/tty; then
        echo >&2
        echo "Error: No mode selected" >&2
        exit 1
    fi
    case "${choice:l}" in
        1|client|c) mode="client" ;;
        2|server|s) mode="server" ;;
        *) echo "Invalid selection. Please enter 1 (client) or 2 (server)." ;;
    esac
done
echo "Selected mode: $mode"

# Dependencies
    # Load existing Nix environment if already installed
    if [[ -f /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh ]]; then
        source /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
    fi

    # Get Lix OR upgrade Nix to Lix if upstream Nix is present
    if command -v nix >/dev/null 2>&1; then
        nix_ver=$(nix --version 2>&1 || true)
        if [[ "$nix_ver" != *"Lix"* ]]; then
            curl -sSf -L "https://git.lix.systems/lix-project/lix/raw/tag/2.95.3/misc/upgrade-lix.sh" | sudo --preserve-env=PATH bash -s -- 2.95.3
        fi
    else
        curl --proto '=https' --tlsv1.2 -sSf -L https://install.lix.systems/lix | sh -s -- install --no-confirm
    fi
    if [[ -f /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh ]]; then
        source /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
    fi

    # Brew
    if [[ ! -x /opt/homebrew/bin/brew ]] && [[ ! -x /usr/local/bin/brew ]] && ! command -v brew >/dev/null 2>&1; then
        NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    fi
    if [[ -x /opt/homebrew/bin/brew ]]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
    elif [[ -x /usr/local/bin/brew ]]; then
        eval "$(/usr/local/bin/brew shellenv)"
    fi

    # Git
    if ! git --version >/dev/null 2>&1; then
        brew install git
    fi

# Apply
    # Repo
    repo_dir="$HOME/.config/nix-darwin"
    rm -rf "$repo_dir"
    mkdir -p "${repo_dir:h}"
    git clone https://github.com/MrGrappleMan/kroftwerk "$repo_dir"
    cd "$repo_dir"

    # Apply onto system
    target_user="$(id -un)"
    nix_bin="$(command -v nix)"
    if command -v darwin-rebuild >/dev/null 2>&1; then
        darwin_rebuild_bin="$(command -v darwin-rebuild)"
        sudo env KROFTWERK_USER="$target_user" PATH="$PATH" "$darwin_rebuild_bin" switch \
            --flake "$repo_dir#$mode" \
            --impure \
            --option extra-experimental-features "nix-command flakes" \
            --no-write-lock-file \
            --refresh
    else
        sudo env KROFTWERK_USER="$target_user" PATH="$PATH" "$nix_bin" \
            --extra-experimental-features "nix-command flakes" \
            run github:nix-darwin/nix-darwin#darwin-rebuild -- switch \
            --flake "$repo_dir#$mode" \
            --impure \
            --no-write-lock-file \
            --refresh
    fi

# Reboot reminder
echo "Reboot to apply changes"
