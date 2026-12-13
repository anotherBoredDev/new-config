{ myconf, ... }: {
  flake.modules.homeManager.music = { pkgs, ... }: {
    imports = [
      (myconf.unfree [ "spotify" ])
    ];

    home.packages = with pkgs; [
      spotify
    ];
  };
}
