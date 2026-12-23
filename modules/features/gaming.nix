{ myconf, ... }: {
  flake.modules.nixos.gaming = { pkgs, ... }: {
    imports = [
      (myconf.unfree [
        "steam"
        "steam-unwrapped"
        "osu-lazer-bin"
      ])
    ];

    programs.steam = {
      enable = true;
      extraCompatPackages = with pkgs; [
        proton-cachyos-bin
        proton-ge-bin
      ];
    };

    environment.systemPackages = with pkgs; [
      # launchers
      faugus-launcher
      heroic

      # games
      prismlauncher
      osu-lazer-bin

      # emulators
      eden

      # other
      mangohud
    ];
  };
}
