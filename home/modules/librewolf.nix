{ config, ... }:

let
  # Declarative Firefox/LibreWolf toolbar layout.
  # Edit the lists below, then rebuild to apply.
  #
  # Common built-in item IDs:
  #   back-button, forward-button, stop-reload-button, home-button,
  #   urlbar-container, downloads-button, fxa-toolbar-menu-button,
  #   unified-extensions-button, sidebar-button, vertical-spacer,
  #   personal-bookmarks, tabbrowser-tabs
  #
  # Extension button IDs usually look like:
  #   "{addon-guid}-browser-action" or "name@example.com-browser-action"
  # (You can find an ID from about:debugging or the live profile's prefs.)
  uiCustomizationState = builtins.toJSON {
    # Where each toolbar item is placed.
    placements = {
      # Top navigation bar (main toolbar).
      "nav-bar" = [
        "urlbar-container"
      ];

      # Vertical tabs sidebar area (used when sidebar.verticalTabs = true).
      "vertical-tabs" = [
        "tabbrowser-tabs"
      ];

      # Hidden because this config uses vertical tabs + custom userChrome.
      "TabsToolbar" = [ ];

      # Bookmarks toolbar (visibility controlled by browser.toolbars.bookmarks.visibility).
      "PersonalToolbar" = [
        "personal-bookmarks"
      ];

      # Menu bar (File/Edit/View...) - usually hidden.
      "toolbar-menubar" = [
        "menubar-items"
      ];

      # Extensions button overflow menu.
      "unified-extensions-area" = [
        "userchrome-toggle_joolee_nl-browser-action"
        "addon_fastforward_team-browser-action"
        "enhancerforyoutube_maximerf_addons_mozilla_org-browser-action"
        "_aecec67f-0d10-4fa7-b7c7-609a2db280cf_-browser-action" # Violentmonkey
        "_7a7a4a92-a2a0-41d1-9fd7-1e92480d612d_-browser-action" # (extension)
        "addon_darkreader_org-browser-action"
        "userchromecompanion_soulhotel_net-browser-action"
        "_91aa3897-2634-4a8a-9092-279db23a7689_-browser-action" # Zen Internet
        "glance-preview_firefox-extension_local-browser-action"
        "pywalfox_frewacom_org-browser-action"
      ];

      # Customize-toolbar overflow panel.
      "widget-overflow-fixed-list" = [ ];
    };

    # Items Firefox has seen (keeps it from re-adding defaults unexpectedly).
    seen = [
      "reset-pbm-toolbar-button"
      "developer-button"
      "screenshot-button"
      "ublock0_raymondhill_net-browser-action"
      "addon_fastforward_team-browser-action"
      "enhancerforyoutube_maximerf_addons_mozilla_org-browser-action"
      "_aecec67f-0d10-4fa7-b7c7-609a2db280cf_-browser-action"
      "_7a7a4a92-a2a0-41d1-9fd7-1e92480d612d_-browser-action"
      "userchrome-toggle_joolee_nl-browser-action"
      "_3c078156-979c-498b-8990-85f7987dd929_-browser-action"
      "_57e8684d-5ae8-47d6-93c9-f870ef0e40a3_-browser-action"
      "addon_darkreader_org-browser-action"
      "userchromecompanion_soulhotel_net-browser-action"
      "firefoxcolor_mozilla_com-browser-action"
      "_91aa3897-2634-4a8a-9092-279db23a7689_-browser-action"
      "78272b6fa58f4a1abaac99321d503a20_proton_me-browser-action"
      "glance-preview_firefox-extension_local-browser-action"
      "pywalfox_frewacom_org-browser-action"
    ];

    dirtyAreaCache = [
      "nav-bar"
      "TabsToolbar"
      "vertical-tabs"
      "toolbar-menubar"
      "PersonalToolbar"
      "unified-extensions-area"
    ];

    currentVersion = 28;
    newElementCount = 15;
  };

  # Installable directly from AMO, so no NUR/flake input is needed.
  amo = slug: {
    install_url = "https://addons.mozilla.org/firefox/downloads/latest/${slug}/latest.xpi";
    installation_mode = "normal_installed";
  };

  extensionSettings = {
    "*" = {
      allowed_types = [
        "dictionary"
        "extension"
        "sitepermission"
        "theme"
      ];
      blocked_install_message = "Restart LibreWolf to finish applying the declarative extension policy.";
      installation_mode = "allowed";
    };

    "{3c078156-979c-498b-8990-85f7987dd929}" = amo "sidebery";
    "{57e8684d-5ae8-47d6-93c9-f870ef0e40a3}" = amo "volume-control-boost-volume";
    "78272b6fa58f4a1abaac99321d503a20@proton.me" = amo "proton-pass";
    "{91aa3897-2634-4a8a-9092-279db23a7689}" = amo "zen-internet";
    "addon@fastforward.team" = amo "fastforwardteam";
    "{aecec67f-0d10-4fa7-b7c7-609a2db280cf}" = amo "violentmonkey";
    "enhancerforyoutube@maximerf.addons.mozilla.org" = amo "enhancer-for-youtube";
    "glance-preview@firefox-extension.local" = amo "glance-link-preview";
    "pywalfox@frewacom.org" = amo "pywalfox";
    "uBlock0@raymondhill.net" = amo "ublock-origin" // {
      private_browsing = true;
    };
  };
in
{
  programs.librewolf = {
    enable = true;

    # LibreWolf stores its profile under this XDG path on this machine.
    configPath = ".config/librewolf/librewolf";

    profiles.default = {
      id = 0;
      isDefault = true;
      path = "as0vhblp.default";

      # CSS is kept inline so the whole browser setup is reproducible.
      userChrome = ''
        #TabsToolbar { display: none !important; }
        #sidebar-panel-header { display: none !important; }
        #sidebar-box { padding-inline-start: 0px !important; }

        * { border-radius: 0px !important; }

        #back-button,
        #forward-button {
          display: none !important;
        }

        #urlbar-input {
          text-align: center !important;
        }

      '';

      #     userContent = ''
      #    '';

      # Non-default values extracted from the live profile's prefs.js.
      # Runtime state (timestamps, sync bookkeeping, extension storage UUIDs,
      # telemetry/Nimbus state, session caches) is intentionally not migrated.
      settings = {
        "browser.contentblocking.category" = "strict";
        "browser.ctrlTab.sortByRecentlyUsed" = true;
        "browser.download.lastDir" = "${config.home.homeDirectory}/Pictures";
        "browser.startup.page" = 3;
        "browser.tabs.dragDrop.createGroup.enabled" = false;
        "browser.tabs.hoverPreview.showThumbnails" = false;
        "browser.tabs.inTitlebar" = 0;
        "browser.toolbars.bookmarks.visibility" = "never";
        "browser.translations.automaticallyPopup" = false;
        "browser.uiCustomization.state" = uiCustomizationState;
        "devtools.chrome.enabled" = true;
        "dom.forms.autocomplete.formautofill" = true;

        # DRM / proprietary media explicitly enabled by the user.
        "media.eme.enabled" = true;
        "media.gmp-gmpopenh264.enabled" = true;
        "media.gmp-manager.updateEnabled" = true;
        "media.gmp-widevinecdm.enabled" = true;

        # Keep history instead of LibreWolf's default clear-on-shutdown.
        "privacy.sanitize.sanitizeOnShutdown" = false;

        "privacy.annotate_channels.strict_list.enabled" = true;
        "privacy.bounceTrackingProtection.mode" = 1;
        "privacy.fingerprintingProtection" = true;
        "privacy.query_stripping.enabled" = true;
        "privacy.query_stripping.enabled.pbmode" = true;
        "privacy.trackingprotection.emailtracking.enabled" = true;
        "privacy.trackingprotection.enabled" = true;
        "privacy.trackingprotection.socialtracking.enabled" = true;

        # Sidebery is the container-tabs provider and the sidebar's main tool.
        "privacy.userContext.extension" = "{3c078156-979c-498b-8990-85f7987dd929}";
        "sidebar.main.tools" = "history,passwords,{3c078156-979c-498b-8990-85f7987dd929}";
        "sidebar.verticalTabs" = true;
        "sidebar.visibility" = "hide-sidebar";

        "ui.systemUsesDarkTheme" = 1;
      };
    };

    policies.ExtensionSettings = extensionSettings;
  };

  # Noctalia writes the Pywalfox native-messaging manifest for Firefox to
  # ~/.mozilla. LibreWolf looks in its own app directory, so bridge the two.
  home.file.".librewolf/native-messaging-hosts/pywalfox.json".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.mozilla/native-messaging-hosts/pywalfox.json";
}
