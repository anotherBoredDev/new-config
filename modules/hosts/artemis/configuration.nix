{ self, inputs, ... }: {

  flake.nixosConfigurations.artemis = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";
    modules = [
      self.modules.nixos.artemis
    ];
  };

  flake.modules.nixos.artemis =
    { pkgs, ... }:
    let
      nixosModules = with self.modules.nixos; [
        #core
        profiles-workstation
        gruco

        # modules
        development
        gaming
      ];

      homeManagerModules = with self.modules.homeManager; [
        browsing
        development
        music
      ];
    in
    {
      imports = nixosModules;

      boot.kernelPackages = pkgs.linuxPackages_latest;
      hardware.facter.reportPath = ./facter.json;
      networking.hostName = "artemis"; # Define your hostname.

      features.gruco.hostType = "workstation";
      features.gruco.homeModules = homeManagerModules;

      programs.nh.enable = true;
      programs.virt-manager.enable = true; # if you use libvirtd on a desktop environment
      virtualisation.libvirtd = {
        enable = true;
        qemu = {
          package = pkgs.qemu_kvm;
          swtpm.enable = true;
        };
      };

      zramSwap.enable = true;
    };
}
