{
  flake.modules = {
    nixos.editor = { pkgs, ... }: {
      environment.systemPackages = with pkgs; [
        vscodium
      ];
    };

    homeManager.editor =
      {
        pkgs,
        config,
        osConfig,
        ...
      }:
      let
        hostName = osConfig.networking.hostName;
        flakePath = "${config.home.homeDirectory}/nixos-config";
      in
      {
        home.packages = with pkgs; [
          nixd
          nixfmt
        ];

        programs.vscodium = {
          enable = true;

          profiles.default = {
            enableUpdateCheck = false;
            enableExtensionUpdateCheck = false;

            extensions = with pkgs.vscode-extensions; [
              jnoortheen.nix-ide
              mkhl.direnv
            ];

            userSettings = {
              "editor.formatOnSave" = true;
              "files.trimTrailingWhitespace" = true;
              "files.insertFinalNewline" = true;
              "telemetry.telemetryLevel" = "off";

              "nix.enableLanguageServer" = true;
              "nix.serverPath" = "nixd";
              "nix.formatterPath" = "nixfmt";
              "[nix]" = {
                "editor.defaultFormatter" = "jnoortheen.nix-ide";
                "editor.tabSize" = 2;
              };

              "nix.serverSettings" = {
                "nixd" = {
                  "formatting" = {
                    "command" = [ "nixfmt" ];
                  };
                  "options" = {
                    "nixos" = {
                      "expr" = "(builtins.getFlake \"${flakePath}\").nixosConfigurations.${hostName}.options";
                    };
                    "home-manager" = {
                      "expr" =
                        "(builtins.getFlake \"${flakePath}\").nixosConfigurations.${hostName}.options.home-manager.users.type.getSubOptions []";
                    };
                  };
                };
              };
            };
          };
        };
      };
  };
}
