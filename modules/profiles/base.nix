{ self, ... }: {
  flake.modules.nixos.profiles-base = { pkgs, ... }: {
    imports = with self.modules.nixos; [
      bootloader
      networking
      nixos-nix-settings
      nixos-system
      tailscale
      unfree
    ];

    environment.systemPackages = with pkgs; [
      fastfetch
      git

      # system monitoing
      btop
      duf
      lsof
      ncdu
      pciutils
      usbutils
      tree

      # networking
      curl
      dnsutils
      wget

      # archives
      _7zz
      ripgrep
      fd
      zip
      unzip
    ];
  };
}
