{ inputs, ... }: {
  flake.modules = {
    nixos.browsing = {
      programs.firefox.enable = true;
    };

    homeManager.browsing =
      { config, pkgs, ... }:
      let
        firefox-addons = inputs.firefox-addons.packages.${pkgs.stdenv.hostPlatform.system};
      in
      {
        imports = [
          inputs.zen-browser.homeModules.beta
        ];

        programs.zen-browser = {
          enable = true;
          setAsDefaultBrowser = true;

          policies = {
            DisableAppUpdate = true;
            DisableFirefoxStudies = true;
            DisableTelemetry = true;
          };

          profiles.${config.home.username}.extensions.packages = with firefox-addons; [
            bitwarden
            dictionary-spanish
            ublock-origin
          ];
        };
      };
  };
}
