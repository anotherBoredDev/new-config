{ lib, ... }: {
  _module.args.myconf.unfree = names: {
    options._myconf.unfree = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      internal = true;
    };

    config._myconf.unfree = names;
  };

  flake.modules.nixos.unfree =
    { config, ... }:
    let
      hmUsers = lib.attrValues (config.home-manager.users or { });
      hmUnfree = lib.concatMap (userCfg: userCfg._myconf.unfree or [ ]) hmUsers;
      allUnfree = config._myconf.unfree ++ hmUnfree;
    in
    {
      config.nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) allUnfree;
    };
}
