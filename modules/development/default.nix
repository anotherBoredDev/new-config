{ self, ... }: {
  flake.modules = {
    nixos.development = {
      programs.direnv = {
        enable = true;
        nix-direnv.enable = true;
      };
    };

    homeManager.development = { pkgs, ... }: {
      imports = [
        self.modules.homeManager.editor
        self.modules.homeManager.git
      ];

      programs.nix-your-shell = {
        enable = true;
        enableFishIntegration = true;
      };
    };
  };
}
