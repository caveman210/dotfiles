{inputs, ...}: let
  mkExtensionSettings = builtins.mapAttrs (_: pluginId: {
    install_url = "https://addons.mozilla.org/firefox/downloads/latest/${pluginId}/latest.xpi";
    installation_mode = "force_installed";
  });
in {
  imports = [
    inputs.zen-browser.homeModules.default
  ];

  programs.zen-browser = {
    enable = true;
    setAsDefaultBrowser = true;

    # Betterfox for Zen (yokoffing/Betterfox zen/user.js, aka BetterZen):
    # privacy/telemetry/performance prefs applied as mkDefault settings —
    # any profile `settings` entry wins.
    profiles.default.presets.betterfox.enable = true;

    # arkenfox for Zen (arkenfox/user.js)
    profiles.default.presets.arkenfox.enable = true;

    policies = {
      ExtensionSettings = mkExtensionSettings {
        "wappalyzer@crunchlabz.com" = "wappalyzer";
        "{85860b32-02a8-431a-b2b1-40fbd64c9c69}" = "github-file-icons";
      };

      # Per-extension configuration through browser.storage.managed.
      "3rdparty".Extensions."uBlock0@raymondhill.net".toOverwrite = {
        filterLists = [
          "user-filters"
          "ublock-filters"
          "ublock-badware"
          "ublock-privacy"
          "ublock-unbreak"
          "adguard-spyware-url"
        ];

        # filters = ["||ads.example.org^"];
        # trustedSiteDirectives = ["example.org"];
      };

      AutofillAddressEnabled = false;
      AutofillCreditCardEnabled = false;
      ClearOnShutdown = {
        CookiesAndStorage = true;
        Exceptions = [
          "https://web.stremio.com"
          "https://github.com"
          "https://web.whatsapp.com"
          "https://google.com"
          "https://chatgpt.com"
          "https://claude.ai"
          "https://claude.com"
          "https://youtube.com"
          "https://music.youtube.com"
        ];
      };
      DisableAppUpdate = false;
      DisableFeedbackCommands = true;
      DisableFirefoxStudies = true;
      DisablePocket = true;
      DisableTelemetry = true;
      DontCheckDefaultBrowser = false;
      ExtensionUpdate = true;
      NoDefaultBookmarks = true;
      OfferToSaveLogins = false;

      EnableTrackingProtection = {
        Value = true;
        Locked = true;
        Cryptomining = true;
        Fingerprinting = true;
      };
    };
  };
}
