{ self, inputs, ... }: {

  flake.nixosConfigurations.artemis = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    modules = [
      { nixpkgs.config.allowUnfree = true; }
      self.modules.nixos.artemis
    ];
  };

  flake.modules.nixos.artemis = { pkgs, ... }: {
    imports = with self.modules.nixos; [
      #core
      profiles-workstation
      gruco

      # modules
      gaming
    ];

    boot.kernelPackages = pkgs.linuxPackages_latest;
    hardware.facter.reportPath = ./facter.json;
    networking.hostName = "artemis"; # Define your hostname.

    features.gruco.hostType = "workstation";
    features.gruco.homeModules = with self.modules.homeManager; [

    ];
  };
}
