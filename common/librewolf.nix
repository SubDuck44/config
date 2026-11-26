{ lib, ... }: {
  environment.sessionVariables = {
    "MOZ_DISABLE_RDD_SANDBOX" = "1";
  };

  home-manager.sharedModules = [{
    aquaris.firefox = {
      enable = true;

      prefs = {
        "privacy.resistFingerprinting" = false;

        # can't connect to livekit calls when DTLS v1.3 (772) is enabled
        # https://bugzilla.mozilla.org/show_bug.cgi?id=2033783
        # "media.peerconnection.dtls.version.max" = 771;

        "identity.fxaccounts.enabled" = true;
        "identity.sync.tokenserver.uri" = "https://firefox-sync.bunny/1.0/sync/1.5";
        "services.sync.engine.passwords" = false;

        "services.sync.extension-storage.skipPercentageChance" = 0;
        "services.sync.scheduler.activeInterval" = 10;
        "services.sync.scheduler.fxa.singleDeviceInterval" = 10;
        "services.sync.scheduler.idleInterval" = 10;
        "services.sync.scheduler.idleTime" = 10;
        "services.sync.scheduler.immediateInterval" = 10;

        # recognize special TLDs
        "browser.fixup.domainsuffixwhitelist.vpn" = true;
        "browser.fixup.domainsuffixwhitelist.bunny" = true;
        "browser.fixup.domainsuffixwhitelist.laniakea" = true;

        # disable preview of active tab on mouse over
        "browser.tabs.hoverPreview.showThumbnails" = false;

        # cut down on gaps in the tab bar
        "browser.uidensity" = 1;

        # vertical tabs
        "sidebar.verticalTabs" = true;
        "sidebar.verticalTabs.dragToPinPromo.dismissed" = true;
        "sidebar.animation.expand-on-hover.delay-duration-ms" = 10;
        "sidebar.animation.expand-on-hover.duration-ms" = 10;
      };

      policies = {
        DisableFirefoxAccounts = lib.mkForce false;

        PictureInPicture = {
          Enabled = lib.mkForce true;
          Locked = lib.mkForce false;
        };
      };
    };
  }];
}
