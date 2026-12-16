{ inputs, self, ... }: {
  flake.modules.nixos.gruco =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.features.gruco;
    in
    {
      imports = [
        inputs.home-manager.nixosModules.home-manager
      ];

      # Options definitions
      options.features.gruco = {
        enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Enable gruco user";
        };

        hostType = lib.mkOption {
          type = lib.types.enum [
            "workstation"
            "server"
          ];
          default = "server";
          description = "Host profile type to determine system group assignments";
        };

        extraGroups = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [ ];
          description = "Additional host-specific groups to append";
        };

        homeModules = lib.mkOption {
          type = lib.types.listOf lib.types.deferredModule;
          default = [ ];
          description = "Home Manager modules to import";
        };
      };

      # Implementation of options
      config = lib.mkIf cfg.enable (
        lib.mkMerge [
          {
            users.users.gruco = {
              isNormalUser = true;
              description = "gruco";
              shell = pkgs.fish;

              # Base groups granted on ALL systems
              extraGroups = [
                "wheel"
              ]
              # Appended groups for Workstations
              ++ lib.optionals (cfg.hostType == "workstation") [
                "networkmanager" # Manage network connections
              ]
              # Appended groups for Servers
              ++ lib.optionals (cfg.hostType == "server") [
                "systemd-journal" # Read system logs without full root
              ]
              # Custom groups passed explicitly by individual hosts
              ++ cfg.extraGroups;
            };

            programs.fish.enable = true;
          }

          (lib.mkIf (cfg.hostType == "workstation") {
            home-manager.users.gruco.imports = [
              self.modules.homeManager.home-manager
            ]
            ++ cfg.homeModules;
          })
        ]
      );
    };
}
