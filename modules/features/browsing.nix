{ inputs, ... }: {
  flake.modules = {
    nixos.browsing = {
      programs.firefox.enable = true;
    };

    homeManager.browsing = {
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
      };
    };
  };
}
