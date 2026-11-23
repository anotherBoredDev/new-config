{ self, ... }: {
  flake.modules.nixos.profiles-workstation = {
    imports = with self.modules.nixos; [
      profiles-base
      audio
      plasma
      printing
      locale-en_es
    ];
  };
}
