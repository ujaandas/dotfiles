{
  config,
  username ? "ooj",
  ...
}:
{
  # TouchID for sudo
  security.pam.services.sudo_local.touchIdAuth = true;

  system = {
    primaryUser = username;
    configurationRevision = config.rev or config.dirtyRev or null;

    startup.chime = true; # fun!

    defaults = {
      NSGlobalDomain = {
        AppleICUForce24HourTime = false; # use 12hr time :)
        AppleInterfaceStyleSwitchesAutomatically = true; # auto set light/dark mode
        AppleShowScrollBars = "WhenScrolling"; # when to show scroll bars
        "com.apple.sound.beep.feedback" = 0; # sound feedback when changing volume
        "com.apple.mouse.tapBehavior" = 1; # enable tap to click
      };

      ".GlobalPreferences" = {
        "com.apple.mouse.scaling" = -1.0; # disable mouse acceleration
      };

      controlcenter = {
        BatteryShowPercentage = true; # show battery % in menu bar
        AirDrop = true; # show icon in menu bar
        FocusModes = false; # hide icon in menu bar
        Bluetooth = false;
        Display = false;
        NowPlaying = false;
        Sound = false;
      };

      dock = {
        autohide = true; # autohide the dock
        magnification = true; # magnify on hover
        showhidden = true; # show hidden apps
        minimize-to-application = true; # dont minimize to separate logo
        tilesize = 40; # dock icon size (default is 48)
        largesize = 64; # dock icon size on hover (default is 16)
        mouse-over-hilite-stack = true; # highlight window grid on hover
      };

      finder = {
        AppleShowAllExtensions = true; # show file ext
        AppleShowAllFiles = true; # show hidden files
        CreateDesktop = false; # hide desktop icons
        ShowPathbar = true; # show path breadcrumbs
        ShowStatusBar = true; # show status bar with item/disk stats
        _FXShowPosixPathInTitle = true; # show full POSIX fp
        _FXSortFoldersFirst = true; # keep folders on top while sorting by name
      };

      loginwindow = {
        DisableConsoleAccess = true; # disable ability to enter '>console' in login window
        GuestEnabled = false; # disable guest account creation ability
      };

      trackpad = {
        Clicking = true;
        Dragging = false;
        TrackpadRightClick = true;
        TrackpadThreeFingerDrag = false;

        ActuationStrength = 1; # 1 = default, 0 = silent clicking
        FirstClickThreshold = 1;
        SecondClickThreshold = 1;
        ActuateDetents = true;
        DragLock = false;
        ForceSuppressed = false;
        TrackpadCornerSecondaryClick = 0;

        TrackpadThreeFingerTapGesture = 2;
        TrackpadTwoFingerDoubleTapGesture = true;
        TrackpadTwoFingerFromRightEdgeSwipeGesture = 0;

        # Swipe between full-screen apps/spaces with three fingers
        TrackpadThreeFingerHorizSwipeGesture = 2;
        TrackpadThreeFingerVertSwipeGesture = 2;

        # Disable four-finger gestures
        TrackpadFourFingerHorizSwipeGesture = 0;
        TrackpadFourFingerPinchGesture = 0;
        TrackpadFourFingerVertSwipeGesture = 0;

        TrackpadMomentumScroll = true;
        TrackpadPinch = true;
        TrackpadRotate = true;
      };

      CustomUserPreferences = {
        "com.apple.desktopservices" = {
          # dont create dsstore on network/usb drives
          DSDontWriteNetworkStores = true;
          DSDontWriteUSBStores = true;
        };

        "com.apple.screensaver" = {
          # ask for passwd right after sleep/screensaver
          askForPassword = 1;
          askForPasswordDelay = 0;
        };

        "com.apple.screencapture" = {
          # screenshots default to desktop as png
          location = "~/Desktop";
          type = "png";
        };

        "com.apple.print.PrintingPrefs" = {
          # autoquit printer when done
          "Quit When Finished" = true;
        };

        "com.apple.symbolichotkeys" = {
          # disable Spotlight search (cmd + spc)
          "64" = {
            enabled = false;
            # copied from `defaults read`
            value = {
              parameters = [
                32
                49
                1048576
              ];
              type = "standard";
            };
          };

          # disable spotlight window (ctrl + cmd + spc)
          "65" = {
            enabled = false;
            # copied from `defaults read`
            value = {
              parameters = [
                32
                49
                1572864
              ];
              type = "standard";
            };
          };
        };
      };
    };

    # install rosetta 2
    activationScripts.extraActivation.text = ''
      softwareupdate --install-rosetta --agree-to-license
    '';
  };
}
