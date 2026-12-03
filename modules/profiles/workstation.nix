{ self, ... }: {
  flake.modules.nixos.profiles-workstation = {
    imports = with self.modules.nixos; [
      profiles-base
      audio
      home-manager
      plasma
      printing
      locale-en_es
    ];
  };
}
