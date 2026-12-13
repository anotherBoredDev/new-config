{ lib, ... }: {
  _module.args.myconf.unfree = names: { config, ... }: {
    options._myconf.unfree = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      internal = true;
    };

    config = {
      _myconf.unfree = names;
      nixpkgs.config.allowUnfreePredicate = lib.mkDefault (
        pkg: builtins.elem (lib.getName pkg) config._myconf.unfree
      );
    };
  };
}
