# Application-specific preferences and software update settings
_: {
  system.defaults = {
    # Use typed option for auto-install
    SoftwareUpdate.AutomaticallyInstallMacOSUpdates = true;

    # SoftwareUpdate policy — system-wide (/Library/Preferences path required
    # because CustomSystemPreferences passes the domain verbatim to `defaults write` as root)
    CustomSystemPreferences = {
      "/Library/Preferences/com.apple.SoftwareUpdate" = {
        AutomaticCheckEnabled = true;
        ScheduleFrequency = 1;
        AutomaticDownload = 1;
        CriticalUpdateInstall = 1;
      };
    };

    CustomUserPreferences = {
      "com.apple.ActivityMonitor" = {
        OpenMainWindow = true;
        IconType = 5;
        SortColumn = "CPUUsage";
        SortDirection = 0;
      };
      "com.apple.TimeMachine".DoNotOfferNewDisksForBackup = true;
      # Prevent Photos from opening automatically when devices are plugged in
      "com.apple.ImageCapture".disableHotPlug = true;
      # Turn on app auto-update
      "com.apple.commerce".AutoUpdate = true;
      "com.googlecode.iterm2".PromptOnQuit = false;
      "com.google.Chrome" = {
        AppleEnableSwipeNavigateWithScrolls = true;
        DisablePrintPreview = true;
      };
    };
  };
}
