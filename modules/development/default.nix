{ self, ... }: {
  flake.modules = {
    nixos.development = {
      programs.direnv = {
        enable = true;
        nix-direnv.enable = true;
      };
    };

    homeManager.development = {
      imports = [
        self.modules.homeManager.editor
        self.modules.homeManager.git
      ];
    };
  };
}
