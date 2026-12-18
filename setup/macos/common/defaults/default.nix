{ config, pkgs, ... }: {

  system.activationScripts.postActivation.text = ''
    PRIMARY_USER="${config.system.primaryUser}" /bin/zsh -euo pipefail <<'ZSH'
    # Setup
        echo "⚙️ Applying macOS defaults..."
        PRIMARY_UID="$(/usr/bin/id -u -- "$PRIMARY_USER" 2>/dev/null || true)"
        USER_HOME="/Users/$PRIMARY_USER"
        BYHOST_CC="$USER_HOME/Library/Preferences/ByHost/com.apple.controlcenter"

    # Helpers
        # Write user-scoped preference via user's cfprefsd session with sudo fallback
        user_default() {
            local domain="$1" key="$2" type="$3" value="$4"
            if [[ -n "$PRIMARY_UID" ]] && /bin/launchctl asuser "$PRIMARY_UID" /usr/bin/sudo --user="$PRIMARY_USER" -- /usr/bin/defaults write "$domain" "$key" "$type" "$value" 2>/dev/null; then
                return 0
            fi
            /usr/bin/sudo --user="$PRIMARY_USER" -- /usr/bin/defaults write "$domain" "$key" "$type" "$value" || true
        }

        # Write system-scoped preference under /Library/Preferences
        sys_default() {
            local domain="$1" key="$2" type="$3" value="$4"
            /usr/bin/defaults write "$domain" "$key" "$type" "$value" || true
        }

        # Apply (key type value) triples for a given writer and domain
        apply_defaults() {
            local writer="$1" domain="$2"
            shift 2
            local key type value
            for key type value in "$@"; do
                "$writer" "$domain" "$key" "$type" "$value"
            done
        }

        # Refresh affected user processes without failing on headless hosts
        restart_apps() {
            local app
            for app in "$@"; do
                /usr/bin/killall -u "$PRIMARY_USER" "$app" 2>/dev/null || true
            done
        }

    # User defaults
        # Menu bar clock
        apply_defaults user_default "com.apple.menuextra.clock" \
            IsAnalog -bool false \
            ShowAMPM -bool true \
            ShowDayOfMonth -bool true \
            ShowDayOfWeek -bool true \
            ShowSeconds -bool false # enabling may drain battery faster

        # Dock preferences
        apply_defaults user_default "com.apple.dock" \
            autohide-delay -float 0 \
            autohide-time-modifier -float 0.4 \
            mineffect -string "scale" \
            launchanim -bool false \
            expose-animation-duration -float 0.0 \
            enable-spring-load-actions-on-all-items -bool true \
            minimize-to-application -bool true \
            mru-spaces -bool true \
            orientation -string "bottom" \
            scroll-to-open -bool true \
            show-process-indicators -bool true \
            show-recents -bool false \
            slow-motion-allowed -bool false \
            static-only -bool false \
            springboard-show-duration -float 0 \
            springboard-hide-duration -float 0

        # Global domain
        # user_default "-g" AppleFontSmoothing -int 3
        apply_defaults user_default "-g" \
            NSAutomaticWindowAnimationsEnabled -bool false \
            NSWindowResizeTime -float 0.001 \
            PMPrintingExpandedStateForPrint -bool true \
            PMPrintingExpandedStateForPrint2 -bool true \
            CGFontRenderingFontSmoothingDisabled -bool false

        # Finder preferences
        apply_defaults user_default "com.apple.finder" \
            FXLaunchAlerts -bool true \
            ShowStatusBar -bool true \
            ShowPathbar -bool true \
            FXRemoveOldTrashItems -bool true \
            AppleShowAllExtensions -bool true \
            CreateDesktop -bool true \
            QuitMenuItem -bool false \
            ShowExternalHardDrivesOnDesktop -bool true \
            ShowHardDrivesOnDesktop -bool true \
            ShowMountedServersOnDesktop -bool true \
            ShowRemovableMediaOnDesktop -bool true \
            _FXShowPosixPathInTitle -bool true \
            FXEnableExtensionChangeWarning -bool false
            # FXRemoveOldTrashItems: Auto clear after 30 days
            # CreateDesktop: Allows for quick access to app shortcuts and folders
            # QuitMenuItem: Quitting makes desktop icons disappear
            # ShowHardDrivesOnDesktop: Allows fast access to system root (/)
            # _FXShowPosixPathInTitle: Show full path, easy for Linux users to understand

        # LaunchServices
        apply_defaults user_default "com.apple.LaunchServices" \
            LSQuarantine -bool true

        # Screencapture
        apply_defaults user_default "com.apple.screencapture" \
            type -string "png" \
            disable-shadow -bool true \
            include-date -bool true \
            save-selections -bool true \
            show-thumbnail -bool true

        # Control Center (ByHost)
        apply_defaults user_default "$BYHOST_CC" \
            BatteryShowPercentage -bool true \
            Sound -int 18 \
            Bluetooth -int 18 \
            AirDrop -int 18 \
            Display -int 18 \
            FocusModes -int 18 \
            NowPlaying -int 18

        # Universal Access
        apply_defaults user_default "com.apple.universalaccess" \
            reduceMotion -bool true \
            reduceTransparency -bool true

        # Window Manager (GlazeWM is in use, disabled to prevent conflicts)
        apply_defaults user_default "com.apple.WindowManager" \
            GloballyEnabled -bool false

        # Safari
        apply_defaults user_default "com.apple.Safari" \
            HomePage -string "https://scidsg.github.io/relaylove/" \
            WarnAboutFraudulentWebsites -bool true

        # Desktop Services
        apply_defaults user_default "com.apple.desktopservices" \
            DSDontWriteNetworkStores -bool false \
            DSDontWriteUSBStores -bool false

        # Disk Images
        apply_defaults user_default "com.apple.frameworks.diskimages" \
            skip-verify -bool false \
            skip-verify-locked -bool false \
            skip-verify-remote -bool false

        # TextEdit
        apply_defaults user_default "com.apple.TextEdit" \
            RichText -int 1

        # Feedback Assistant
        apply_defaults user_default "com.apple.appleseed.FeedbackAssistant" \
            Autogather -bool true

    # System defaults
        # Software Update
        apply_defaults sys_default "/Library/Preferences/com.apple.SoftwareUpdate" \
            AutomaticallyInstallMacOSUpdates -bool true

        # Login Window (SHOWFULLNAME=false avoids hassle when switching users frequently)
        apply_defaults sys_default "/Library/Preferences/com.apple.loginwindow" \
            SHOWFULLNAME -bool false \
            GuestEnabled -bool true \
            ShutDownDisabled -bool true \
            RestartDisabled -bool false \
            SleepDisabled -bool false \
            ShutDownDisabledWhileLoggedIn -bool true \
            PowerOffDisabledWhileLoggedIn -bool true \
            RestartDisabledWhileLoggedIn -bool false \
            DisableConsoleAccess -bool false

        # Ambient Light Sensor
        apply_defaults sys_default "/Library/Preferences/com.apple.iokit.AmbientLightSensor" \
            "Automatic Display Enabled" -bool true

        # Bluetooth Audio
        apply_defaults sys_default "/Library/Preferences/bluetoothaudiod" \
            "Enable AAC codec" -bool true \
            "Enable AptX codec" -bool true

        # Application Firewall
        apply_defaults sys_default "/Library/Preferences/com.apple.alf" \
            globalstate -int 1 \
            stealthenabled -int 1 \
            allowsignedenabled -int 1

        # mDNSResponder
        apply_defaults sys_default "/Library/Preferences/com.apple.mDNSResponder" \
            NoMulticastAdvertisements -bool false

        # Time Machine
        apply_defaults sys_default "/Library/Preferences/com.apple.TimeMachine" \
            DoNotOfferNewDisksForBackup -bool true

        # Window Server
        apply_defaults sys_default "/Library/Preferences/com.apple.windowserver" \
            DisplayResolutionEnabled -bool true

    # Apply changes
        restart_apps cfprefsd Dock Finder SystemUIServer ControlCenter
    ZSH
  '';
}
