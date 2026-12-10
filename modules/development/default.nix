{ self, ... }: {
  flake.modules.homeManager.development = {
    imports = [
      self.modules.homeManager.editor
      self.modules.homeManager.git
    ];

    programs.direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
  };
}
