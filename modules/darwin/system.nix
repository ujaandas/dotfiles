{
  self ? { },
  username ? "ooj",
  ...
}:
{
  # TouchID for sudo
  security.pam.services.sudo_local.touchIdAuth = true;

  system = {
    primaryUser = username;
    configurationRevision = self.rev or self.dirtyRev or null;

    startup.chime = true; # fun!

    defaults = {
      NSGlobalDomain = {
        AppleEnableSwipeNavigateWithScrolls = true; # required for horizontal space/full-screen swipe
        AppleICUForce24HourTime = false; # use 12hr time :)
        AppleInterfaceStyle = "Dark"; # dark mode
        AppleInterfaceStyleSwitchesAutomatically = true; # auto set light/dark mode
        AppleShowScrollBars = "WhenScrolling"; # when to show scroll bars
        "com.apple.keyboard.fnState" = true; # use F1, F2, etc. as standard function keys
        "com.apple.mouse.tapBehavior" = 1; # enable tap to click
        "com.apple.sound.beep.feedback" = 0; # sound feedback when changing volume
        "com.apple.springing.delay" = 0.5; # spring-loaded folders delay
        "com.apple.springing.enabled" = true; # enable spring-loaded folders
        "com.apple.trackpad.forceClick" = true; # enable Force Click and haptic feedback
      };

      ".GlobalPreferences" = {
        "com.apple.mouse.scaling" = -1.0; # disable mouse acceleration
      };

      # Menu bar / control center icons
      controlcenter = {
        BatteryShowPercentage = true; # show battery % in menu bar
        AirDrop = true; # show icon in menu bar
        FocusModes = false; # hide icon in menu bar
        Bluetooth = false; # hide icon in menu bar
        Display = false; # hide icon in menu bar
        NowPlaying = false; # hide icon in menu bar
        Sound = false; # hide icon in menu bar
      };

      dock = {
        autohide = true; # autohide the dock
        enable-spring-load-actions-on-all-items = true; # spring-load every dock item
        magnification = true; # magnify on hover
        showhidden = true; # show hidden apps
        minimize-to-application = true; # dont minimize to separate logo
        mouse-over-hilite-stack = true; # highlight window grid on hover
        showAppExposeGestureEnabled = false; # disable App Exposé trackpad gesture
        tilesize = 40; # dock icon size (default is 48)
        largesize = 64; # dock icon size on hover (default is 16)
        wvous-br-corner = 1; # disable bottom-right hot corner
      };

      finder = {
        AppleShowAllExtensions = true; # show file ext
        AppleShowAllFiles = true; # show hidden files
        CreateDesktop = false; # hide desktop icons
        FXPreferredViewStyle = "Nlsv"; # list view
        NewWindowTarget = "Recents"; # open new windows in Recents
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
        ShowAMPM = true; # show AM/PM label
        ShowDate = 0; # 0 = when space allows
        ShowDayOfWeek = true; # show day of week
      };

      WindowManager = {
        AppWindowGroupingBehavior = true; # group app windows all at once
        AutoHide = true; # auto-hide Stage Manager strip
        EnableTopTilingByEdgeDrag = false; # disable drag-to-top tiling
        GloballyEnabled = false; # Stage Manager off
        HideDesktop = true; # hide desktop items in Stage Manager
        StageManagerHideWidgets = false; # show widgets in Stage Manager
        StandardHideDesktopIcons = true; # hide desktop icons
        StandardHideWidgets = false; # show widgets on desktop
      };

      trackpad = {
        Clicking = true; # enable tap to click
        Dragging = false; # disable tap to drag
        TrackpadRightClick = true; # enable trackpad right click (vs using control)
        TrackpadThreeFingerDrag = false; # disable three-finger drag

        ActuationStrength = 1; # 1 = default, 0 = silent clicking
        FirstClickThreshold = 1; # medium click
        SecondClickThreshold = 1; # medium force click
        ActuateDetents = true; # haptic feedback
        DragLock = false; # disable drag lock
        ForceSuppressed = false; # keep Force Click enabled
        TrackpadCornerSecondaryClick = 0; # no corner secondary click

        TrackpadThreeFingerTapGesture = 2; # look up word
        TrackpadTwoFingerDoubleTapGesture = true; # smart zoom
        TrackpadTwoFingerFromRightEdgeSwipeGesture = 0; # disable right-edge swipe

        # Swipe between full-screen apps/spaces
        TrackpadThreeFingerHorizSwipeGesture = 2;
        TrackpadFourFingerHorizSwipeGesture = 2; # macOS also enables four-finger horizontal
        TrackpadThreeFingerVertSwipeGesture = 2; # swipe up for mission ctrl

        # disable other four-finger gestures
        TrackpadFourFingerPinchGesture = 0;
        TrackpadFourFingerVertSwipeGesture = 0;

        TrackpadMomentumScroll = true; # inertia when scrolling
        TrackpadPinch = true; # pinch to zoom
        TrackpadRotate = true; # two-finger rotation
      };

      desktopservices = {
        # dont create dsstore on network/usb drives
        DSDontWriteNetworkStores = true;
        DSDontWriteUSBStores = true;
      };

      screensaver = {
        # ask for passwd right after sleep/screensaver
        askForPassword = true;
        askForPasswordDelay = 0;
      };

      CustomUserPreferences = {
        # nix-darwin has no typed options for all screencapture keys
        "com.apple.screencapture" = {
          location = "~/Desktop"; # screenshots default to desktop
          type = "png";
          style = "display";
          video = true;
        };

        "com.apple.print.PrintingPrefs" = {
          # autoquit printer when done
          "Quit When Finished" = true;
        };

        "com.apple.symbolichotkeys".AppleSymbolicHotKeys = {
          # disabled system shortcuts (matches live defaults)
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

          # space-switching shortcuts remain enabled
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
