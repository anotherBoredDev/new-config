{
  flake.modules.nixos.gaming = { pkgs, ... }: {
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
    ];
  };
}
