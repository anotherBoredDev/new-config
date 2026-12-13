{
  flake.modules.nixos.containers = {
    virtualisation.oci-containers.backend = "podman";
    virtualisation.podman = {
      enable = true;
      dockerCompat = true; # creates a 'docker' alias for podman commands
      defaultNetwork.settings.dns_enabled = true;

      autoPrune = {
        enable = true;
        dates = "weekly";
        flags = [ "--all" ];
      };
    };

    systemd.timers.podman-auto-update.wantedBy = [ "timers.target" ];
  };
}
