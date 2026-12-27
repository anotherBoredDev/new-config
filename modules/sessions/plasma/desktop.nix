{
  flake.modules.nixos.plasma = { pkgs, ... }: {
    services.displayManager.plasma-login-manager.enable = true;
    services.desktopManager.plasma6.enable = true;
    programs.kde-pim.enable = false;

    enviromment.systemPackages = with pkgs; [
      kdePackages.kcalc
      kdePackages.kclock
    ];
  };
}
