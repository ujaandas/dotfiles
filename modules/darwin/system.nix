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
        AppleEnableSwipeNavigateWithScrolls = false;
        AppleICUForce24HourTime = false; # use 12hr time :)
        AppleInterfaceStyle = "Dark";
        AppleInterfaceStyleSwitchesAutomatically = true; # auto set light/dark mode
        AppleShowScrollBars = "WhenScrolling"; # when to show scroll bars
        "com.apple.keyboard.fnState" = true; # use F1, F2, etc. as standard function keys
        "com.apple.mouse.tapBehavior" = 1; # enable tap to click
        "com.apple.sound.beep.feedback" = 0; # sound feedback when changing volume
        "com.apple.springing.delay" = 0.5;
        "com.apple.springing.enabled" = true;
        "com.apple.trackpad.forceClick" = true;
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
        enable-spring-load-actions-on-all-items = true;
        magnification = true; # magnify on hover
        showhidden = true; # show hidden apps
        minimize-to-application = true; # dont minimize to separate logo
        mouse-over-hilite-stack = true; # highlight window grid on hover
        showAppExposeGestureEnabled = false;
        tilesize = 40; # dock icon size (default is 48)
        largesize = 64; # dock icon size on hover (default is 16)
        wvous-br-corner = 1; # disabled
      };

      finder = {
        AppleShowAllExtensions = true; # show file ext
        AppleShowAllFiles = true; # show hidden files
        CreateDesktop = false; # hide desktop icons
        FXPreferredViewStyle = "Nlsv"; # list view
        NewWindowTarget = "Recents";
        ShowPathbar = true; # show path breadcrumbs
        ShowStatusBar = true; # show status bar with item/disk stats
        _FXShowPosixPathInTitle = true; # show full POSIX fp
        _FXSortFoldersFirst = true; # keep folders on top while sorting by name
      };

      loginwindow = {
        DisableConsoleAccess = true; # disable ability to enter '>console' in login window
        GuestEnabled = false; # disable guest account creation ability
      };

      menuExtraClock = {
        ShowAMPM = true;
        ShowDate = 0;
        ShowDayOfWeek = true;
      };

      WindowManager = {
        AppWindowGroupingBehavior = true;
        AutoHide = true;
        EnableTopTilingByEdgeDrag = false;
        GloballyEnabled = false;
        HideDesktop = true;
        StageManagerHideWidgets = false;
        StandardHideDesktopIcons = true;
        StandardHideWidgets = false;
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

      desktopservices = {
        DSDontWriteNetworkStores = true;
        DSDontWriteUSBStores = true;
      };

      screensaver = {
        askForPassword = true;
        askForPasswordDelay = 0;
      };

      screencapture = {
        location = "~/Desktop";
        type = "png";
      };

      CustomUserPreferences = {
        "com.apple.screencapture" = {
          style = "display";
          video = true;
        };

        "com.apple.print.PrintingPrefs" = {
          # autoquit printer when done
          "Quit When Finished" = true;
        };

        "com.apple.symbolichotkeys".AppleSymbolicHotKeys = {
          "15" = {
            enabled = false;
          };
          "16" = {
            enabled = false;
          };
          "17" = {
            enabled = false;
          };
          "18" = {
            enabled = false;
          };
          "19" = {
            enabled = false;
          };
          "20" = {
            enabled = false;
          };
          "21" = {
            enabled = false;
          };
          "22" = {
            enabled = false;
          };
          "23" = {
            enabled = false;
          };
          "24" = {
            enabled = false;
          };
          "25" = {
            enabled = false;
          };
          "26" = {
            enabled = false;
          };

          "60" = {
            enabled = false;
            value = {
              parameters = [
                32
                49
                262144
              ];
              type = "standard";
            };
          };

          "61" = {
            enabled = false;
            value = {
              parameters = [
                32
                49
                786432
              ];
              type = "standard";
            };
          };

          # disable Spotlight search (cmd + spc)
          "64" = {
            enabled = false;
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
            value = {
              parameters = [
                32
                49
                1572864
              ];
              type = "standard";
            };
          };

          "79" = {
            enabled = true;
          };
          "80" = {
            enabled = true;
          };
          "81" = {
            enabled = true;
          };
          "82" = {
            enabled = true;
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
