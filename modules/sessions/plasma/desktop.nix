{
  flake.modules.nixos.plasma = {
    services.displayManager.plasma-login-manager = true;
    services.desktopManager.plasma6.enable = true;
    programs.kde-pim.enable = false;
  };
}
