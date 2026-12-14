{
  flake.modules.homeManager.git = { pkgs, ... }: {
    home.packages = with pkgs; [
      lazygit
    ];

    programs.git = {
      enable = true;

      ignores = [
        ".direnv/"
        ".envrc"
        ".vscode/"
      ];

      settings = {
        user = {
          email = "grucoliak@gmail.com";
          name = "Alejandro Guillén";
        };

        init.defaultBranch = "main";

        pull.rebase = true;
      };
    };
  };
}
