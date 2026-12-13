{
  flake.modules.nixos.game-panel = { config, ... }: {
    sops.secrets.calagopus_db_env = { };
    sops.secrets.calagopus_web_env = { };

    systemd.tmpfiles.rules = [
      # --- calagopus panel
      "d /var/lib/calagopus/data 0755 root root -"
      "d /var/lib/calagopus/logs 0755 root root -"
      # --- calagopus wings
      "d /etc/calagopus-wings 0755 root root -"
      "f /etc/calagopus-wings/wings-config.yml 0644 root root -"
      "d /var/lib/calagopus-wings 0755 root root -"
      "d /var/log/calagopus-wings 0755 root root -"
    ];

    virtualisation.oci-containers.containers = {
      calagopus-web = {
        image = "docker.io/calagopus/panel:aio";
        labels = {
          "io.containers.autoupdate" = "registry";
        };
        ports = [
          "8000:8000"
          "2022:2022"
        ];
        environment = {
          TZ = "Europe/Madrid";
          REDIS_URL = "redis://calagopus-cache";
          DATABASE_MIGRATE = "true";
          PORT = "8000";
          AIO_BASE_WINGS_CONFIGURATION = "/wings-config.yml";
          APP_DEBUG = "false";
          APP_LOG_DIRECTORY = "/var/log/calagopus";
          APP_PRIMARY = "true"; # sets whether this panel instance is responsible for running background tasks (e.g. cleanup)
          APP_ENABLE_WINGS_PROXY = "true"; # enables the wings proxy feature, allowing the panel to proxy user requests to wings nodes, simplifies home network setups, not recommended for many nodes or high traffic setups
          APP_USE_DECRYPTION_CACHE = "true"; # caches decrypted values in memory and redis to improve performance, can be considered less secure
          APP_USE_INTERNAL_CACHE = "true"; # caches short-lived values in app memory and redis instead of just redis, improves performance at the cost of higher memory usage
          CALAGOPUS_DOCKER_CONTAINER_APPLY_SECCOMP = "false"; # apply a modified seccomp profile with additional syscalls toggled from the panel, this can break on podman.
          CALAGOPUS_DOCKER_LOG_CONFIG_TYPE = "json-file";
        };
        environmentFiles = [ config.sops.secrets.calagopus_web_env.path ];
        volumes = [
          # --- panel
          "/var/lib/calagopus/data:/var/lib/calagopus"
          "/var/lib/calagopus/logs:/var/log/calagopus"
          # --- wings
          "/etc/calagopus-wings/wings-config.yml:/wings-config.yml"
          "/run/podman/podman.sock:/var/run/docker.sock"
          "/var/lib/containers/storage/overlay-containers/:/var/lib/docker/containers/"
          # this is exclusively for the main wings configuration file, called config.yml
          "/etc/calagopus-wings/:/etc/calagopus-wings/"
          "/var/lib/calagopus-wings/:/var/lib/calagopus-wings/"
          "/var/log/calagopus-wings/:/var/log/calagopus-wings/"
        ];
        extraOptions = [
          "--dns=1.1.1.1"
          "--dns=8.8.8.8"
          "--dns=9.9.9.9"
        ];
        dependsOn = [
          "calagopus-db"
          "calagopus-cache"
        ];
        autoStart = true;
      };

      calagopus-db = {
        image = "docker.io/calagopus/pgautoupgrade:18-alpine";
        labels = {
          "io.containers.autoupdate" = "registry";
        };
        environment = {
          TZ = "Europe/Madrid";
          POSTGRES_USER = "panel";
          POSTGRES_DB = "panel";
          PGDATA = "/data";
        };
        environmentFiles = [ config.sops.secrets.calagopus_db_env.path ];
        volumes = [
          "calagopus_pgdata:/data"
        ];
        autoStart = true;

      };

      calagopus-cache = {
        image = "docker.io/calagopus/valkey:latest";
        labels = {
          "io.containers.autoupdate" = "registry";
        };
        cmd = [
          "--protected-mode"
          "no"
          "--save"
          "60"
          "1"
        ];
        environment = {
          TZ = "Europe/Madrid";
        };
        volumes = [
          "calagopus_cache:/data"
        ];
        autoStart = true;
      };
    };
  };
}
