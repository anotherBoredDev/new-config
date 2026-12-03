{ inputs, ... }: {
  flake.modules = {
    nixos.home-manager = {
      imports = [
        inputs.home-manager.nixosModules.home-manager
      ];

      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
      };
    };

    homeManager.home-manager = {
      home.stateVersion = "25.11";
      programs.home-manager.enable = true;
    };
  };
}
