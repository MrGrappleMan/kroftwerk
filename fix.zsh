#!/usr/bin/env zsh
set -euo pipefail

# Safe fixes
    # Reset ATS font database
        # Fix corrupted glyphs
        sudo atsutil databases -remove
    # User and system caches
        # Minor slowdowns expected
        rm -rf ~/Library/Caches/*
        sudo rm -rf /Library/Caches/*
    # DNS cache
        # Flush old entries
        sudo dscacheutil -flushcache
        # Kill the resolver
        sudo killall -HUP mDNSResponder
    # Ambient display sensors
        # Reset to fix if significant environment change
        sudo pmset resetdisplayambientparams
# Unsafe fixes
    # .DS_Store wipe in home
        # User side changes may be reverted
        echo "Reset custom icon positions, window sizes, custom backgrounds and sort orders?"
        echo "Wiping DS_Store files wont cause system harm, but is a potential fix"
        echo -n "Continue? : "
        if [[ "$reply" == "y" || "$reply" == "Y" ]]; then
            find ~ -name '.DS_Store' -delete;
        fi
# Done
    echo "Fix attempt complete! Restart suggested"
