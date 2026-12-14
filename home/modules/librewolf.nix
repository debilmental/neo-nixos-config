{ config, ... }:

let
  # `browser.uiCustomization.state` copied from the live profile. It preserves
  # the vertical-tab / hidden-tabstrip toolbar layout together with the
  # extension buttons for the add-ons installed below.
  uiCustomizationState = ''{"placements":{"widget-overflow-fixed-list":[],"unified-extensions-area":["userchrome-toggle_joolee_nl-browser-action","addon_fastforward_team-browser-action","enhancerforyoutube_maximerf_addons_mozilla_org-browser-action","_aecec67f-0d10-4fa7-b7c7-609a2db280cf_-browser-action","_7a7a4a92-a2a0-41d1-9fd7-1e92480d612d_-browser-action","addon_darkreader_org-browser-action","userchromecompanion_soulhotel_net-browser-action","firefoxcolor_mozilla_com-browser-action","_91aa3897-2634-4a8a-9092-279db23a7689_-browser-action","glance-preview_firefox-extension_local-browser-action","pywalfox_frewacom_org-browser-action"],"nav-bar":["_3c078156-979c-498b-8990-85f7987dd929_-browser-action","ublock0_raymondhill_net-browser-action","_57e8684d-5ae8-47d6-93c9-f870ef0e40a3_-browser-action","back-button","forward-button","vertical-spacer","urlbar-container","fxa-toolbar-menu-button","reset-pbm-toolbar-button","unified-extensions-button","smartwindow-group-tabs-button","ai-window-toggle","78272b6fa58f4a1abaac99321d503a20_proton_me-browser-action"],"toolbar-menubar":["menubar-items"],"TabsToolbar":[],"vertical-tabs":["tabbrowser-tabs"],"PersonalToolbar":["personal-bookmarks"]},"seen":["reset-pbm-toolbar-button","developer-button","screenshot-button","ublock0_raymondhill_net-browser-action","addon_fastforward_team-browser-action","enhancerforyoutube_maximerf_addons_mozilla_org-browser-action","_aecec67f-0d10-4fa7-b7c7-609a2db280cf_-browser-action","_7a7a4a92-a2a0-41d1-9fd7-1e92480d612d_-browser-action","userchrome-toggle_joolee_nl-browser-action","_3c078156-979c-498b-8990-85f7987dd929_-browser-action","_57e8684d-5ae8-47d6-93c9-f870ef0e40a3_-browser-action","addon_darkreader_org-browser-action","userchromecompanion_soulhotel_net-browser-action","firefoxcolor_mozilla_com-browser-action","_91aa3897-2634-4a8a-9092-279db23a7689_-browser-action","78272b6fa58f4a1abaac99321d503a20_proton_me-browser-action","glance-preview_firefox-extension_local-browser-action","pywalfox_frewacom_org-browser-action"],"dirtyAreaCache":["nav-bar","TabsToolbar","vertical-tabs","toolbar-menubar","PersonalToolbar","unified-extensions-area"],"currentVersion":28,"newElementCount":15}'';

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
    "FirefoxColor@mozilla.com" = amo "firefox-color";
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
      '';

      # tema do dacctal
 #     userContent = ''
 #       @-moz-document url-prefix("about:") {
 #         body {
 #           background-color: #0f0f0f !important;
 #           color: #f4decd !important;
 #         }
#
 #         * {
 #           border-radius: 0px !important;
 #         }
#
 #         button:hover, .button:hover {
 #           background-color: #ef934d !important;
 #           color: #0f0f0f !important;
 #         }
#
 #         * {
 #           --text-color:							#f4decd !important;
 #           --color-accent-primary:					light-dark(#ef934d55, #ef934d) !important;
 #           --color-accent-secondary:				light-dark(#f4b58555, #f4b585) !important;
 #         }
#
 #         * {
 #           --color-blue-0:  #71b4d6 !important;
 #           --color-blue-10: #71b4d6 !important;
 #           --color-blue-20: #71b4d6 !important;
 #           --color-blue-30: #71b4d6 !important;
 #           --color-blue-40: #71b4d6 !important;
 #           --color-blue-50: #71b4d6 !important;
 #           --color-blue-60: #71b4d6 !important;
 #           --color-blue-70: #71b4d6 !important;
 #           --color-blue-80: #71b4d6 !important;
 #           --color-blue-90: #71b4d6 !important;
 #           --color-cyan-0:  #7ec9a3 !important;
 #           --color-cyan-10: #7ec9a3 !important;
 #           --color-cyan-20: #7ec9a3 !important;
 #           --color-cyan-30: #7ec9a3 !important;
 #           --color-cyan-40: #7ec9a3 !important;
 #           --color-cyan-50: #7ec9a3 !important;
 #           --color-cyan-60: #7ec9a3 !important;
 #           --color-cyan-70: #7ec9a3 !important;
 #           --color-cyan-80: #7ec9a3 !important;
 #           --color-cyan-90: #7ec9a3 !important;
 #           --color-gray-0:  #fcfbff !important;
 #           --color-gray-05: #f7f6fb !important;
 #           --color-gray-10: #efedf2 !important;
 #           --color-gray-15: #e3e2e7 !important;
 #           --color-gray-20: #d6d5da !important;
 #           --color-gray-25: #c7c6cb !important;
 #           --color-gray-30: #b7b6ba !important;
 #           --color-gray-35: #a6a4a9 !important;
 #           --color-gray-40: #949297 !important;
 #           --color-gray-45: #817f84 !important;
 #           --color-gray-50: #67666a !important;
 #           --color-gray-55: #515054 !important;
 #           --color-gray-60: #3f3e42 !important;
 #           --color-gray-65: #312f33 !important;
 #           --color-gray-70: #252428 !important;
 #           --color-gray-75: #1d1b1f !important;
 #           --color-gray-80: #171519 !important;
 #           --color-gray-85: #131215 !important;
 #           --color-gray-90: #121114 !important;
 #           --color-green-0:  #7ec97e !important;
 #           --color-green-10: #7ec97e !important;
 #           --color-green-20: #7ec97e !important;
 #           --color-green-30: #7ec97e !important;
 #           --color-green-40: #7ec97e !important;
 #           --color-green-50: #7ec97e !important;
 #           --color-green-60: #7ec97e !important;
 #           --color-green-70: #7ec97e !important;
 #           --color-green-80: #7ec97e !important;
 #           --color-green-90: #7ec97e !important;
 #           --color-orange-0:  #ef934d !important;
 #           --color-orange-10: #ef934d !important;
 #           --color-orange-20: #ef934d !important;
 #           --color-orange-30: #ef934d !important;
 #           --color-orange-40: #ef934d !important;
 #           --color-orange-50: #ef934d !important;
 #           --color-orange-60: #ef934d !important;
 #           --color-orange-70: #ef934d !important;
 #           --color-orange-80: #ef934d !important;
 #           --color-orange-90: #ef934d !important;
 #           --color-pink-0:  #ef934d !important;
 #           --color-pink-10: #ef934d !important;
 #           --color-pink-20: #ef934d !important;
 #           --color-pink-30: #ef934d !important;
 #           --color-pink-40: #ef934d !important;
 #           --color-pink-50: #ef934d !important;
 #           --color-pink-60: #ef934d !important;
 #           --color-pink-70: #ef934d !important;
 #           --color-pink-80: #ef934d !important;
 #           --color-pink-90: #ef934d !important;
 #           --color-purple-0:  #ef934d !important;
 #           --color-purple-10: #ef934d !important;
 #           --color-purple-20: #ef934d !important;
 #           --color-purple-30: #ef934d !important;
 #           --color-purple-40: #ef934d !important;
 #           --color-purple-50: #ef934d !important;
 #           --color-purple-60: #ef934d !important;
 #           --color-purple-70: #ef934d !important;
 #           --color-purple-80: #ef934d !important;
 #           --color-purple-90: #ef934d !important;
 #           --color-red-0:  #f16e65 !important;
 #           --color-red-10: #f16e65 !important;
 #           --color-red-20: #f16e65 !important;
 #           --color-red-30: #f16e65 !important;
 #           --color-red-40: #f16e65 !important;
 #           --color-red-50: #f16e65 !important;
 #           --color-red-60: #f16e65 !important;
 #           --color-red-70: #f16e65 !important;
 #           --color-red-80: #f16e65 !important;
 #           --color-red-90: #f16e65 !important;
 #           --color-violet-0:  #ef934d !important;
 #           --color-violet-10: #ef934d !important;
 #           --color-violet-20: #ef934d !important;
 #           --color-violet-30: #ef934d !important;
 #           --color-violet-40: #ef934d !important;
 #           --color-violet-50: #ef934d !important;
 #           --color-violet-60: #ef934d !important;
 #           --color-violet-70: #ef934d !important;
 #           --color-violet-80: #ef934d !important;
 #           --color-violet-90: #ef934d !important;
 #           --color-violet-desaturated-0:  #ef934d !important;
 #           --color-violet-desaturated-10: #ef934d !important;
 #           --color-violet-desaturated-20: #ef934d !important;
 #           --color-violet-desaturated-30: #ef934d !important;
 #           --color-violet-desaturated-40: #ef934d !important;
 #           --color-violet-desaturated-50: #ef934d !important;
 #           --color-violet-desaturated-60: #ef934d !important;
 #           --color-violet-desaturated-70: #ef934d !important;
 #           --color-violet-desaturated-80: #ef934d !important;
 #           --color-violet-desaturated-90: #ef934d !important;
 #           --color-yellow-0:  #efbf71 !important;
 #           --color-yellow-10: #efbf71 !important;
 #           --color-yellow-20: #efbf71 !important;
 #           --color-yellow-30: #efbf71 !important;
 #           --color-yellow-40: #efbf71 !important;
 #           --color-yellow-50: #efbf71 !important;
 #           --color-yellow-60: #efbf71 !important;
 #           --color-yellow-70: #efbf71 !important;
 #           --color-yellow-80: #efbf71 !important;
 #           --color-yellow-90: #efbf71 !important;
 #         }
#
 #         * {
 #           --background-color-box:					#1e1f1e !important;
 #           --background-color-box-info:			#1e1f1e !important;
 #           --background-color-information:		    #272a28 !important;
 #           --background-color-canvas:				#0f0f0f !important;
 #           --border-color:							#3b403c !important;
 #           --border-color-deemphasized:			#3b403c !important;
 #           --button-background-color-muted:		#272a28 !important;
 #           --button-text-color-ghost-disabled:		#888e7b !important;
 #           --button-border:						2px solid var(--border-color) !important;
 #           --table-row-background-color-alternate:	#1e1f1e !important;
 #           --text-color-accent-primary-selected:	var(--text-color) !important;
 #         }
#
 #         * {
 #           --table-background-color:			var(--background-color-box) !important;
 #           --table-border-color:				var(--border-color) !important;
 #           --table-header-background-color:	var(--color-accent-primary) !important;
 #           --table-row-background-color:		var(--background-color-canvas) !important;
 #         }
 #       }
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
