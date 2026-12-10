{ config, pkgs, pkgs_unstable, inputs, ... }:
{
  imports = [
    inputs.authentik.nixosModules.default
    inputs.disko.nixosModules.default

    ../base/configuration.nix
    ./hardware-configuration.nix
    ./disk-config.nix
  ];

  networking.hostName = "moon";

  # networking = {
  #   hostName = "moon";
  #   dhcpd.enable = true;
  #
  #   vlans = {
  #     lab = { id = 20; interface = "enp4s0"; };
  #     mgmt = { id = 99; interface = "enp4s0"; };
  #
  #     defaultGateway = "10.0.20.1";
  #     nameServers = [ "1.1.1.1" "8.8.8.8"];
  #   };
  # };

  age.secrets = {
    authentik_env.file = ./secrets/authentik_env.age;
    caddy_env.file = ./secrets/caddy_env.age;
    cf_api_token.file = ./secrets/cf_api_token.age;
    forgejo_smtp_passwd.file = ./secrets/forgejo_smtp_passwd.age;
    immich_authentik_client_secret.file = ./secrets/immich_authentik_client_secret.age;

    davfs2_secrets = {
      file = ./secrets/davfs2_secrets.age;
      path = "/etc/davfs2/secrets";
      mode = "600";
    };
  };

  services = {
    ddclient = {
      enable = true;
      interval = "5min";
      protocol = "cloudflare";
      username = "token";
      passwordFile = config.age.secrets.cf_api_token.path;
      domains = [ "*.lupine.computer" ];
      zone = "lupine.computer";
      ssl = true;
    };

    avahi = {
      enable = true;
      settings.publish.publish-addresses = true;
    };

    caddy = {
      enable = true;
      openFirewall = true;
      package = pkgs.caddy.withPlugins {
        plugins = [ "github.com/caddy-dns/cloudflare@v0.2.4" ];
        hash = "sha256-rpvV/CHi6aqTqJbMtoSDuOUIENkhOdXwbOiXtOkJEmw=";
      };
      environmentFile = config.age.secrets.caddy_env.path;
      virtualHosts = {
        "*.lupine.computer" = {
          # listenAddresses = [ "10.0.20.0/24" ];
          extraConfig = ''
            tls {
              dns cloudflare {env.CF_API_TOKEN}
              resolvers 1.1.1.1
            }

            @home host home.lupine.computer
            @auth host auth.lupine.computer
            @git host git.lupine.computer
            @photos host photos.lupine.computer

            reverse_proxy @home http://10.0.20.23
            reverse_proxy @auth http://127.0.0.1:9000
            reverse_proxy @git http://127.0.0.1:3000 {
              header_up X-Real-IP {remote_host}
            }
            reverse_proxy @photos http://127.0.0.1:2283
          '';
        };
      };
    };

    authentik = {
      enable = true;
      environmentFile = config.age.secrets.authentik_env.path;
      settings = {
        email = {
          host = "smtp.protonmail.ch";
          port = 587;
          username = "auth@lupine.computer";
          use_tls = true;
          use_ssl = false;
          from = "auth@lupine.computer";
        };
        disable_startup_analytics = true;
        avatars = "initials";
      };
    };

    openssh.settings.AllowUsers = [ "forgejo" ];
    # openssh.settings.AllowUsers = [ "forgejo" ];
    forgejo = {
      enable = true;
      database.type = "postgres";
      # Enable support for Git Large File Storage
      lfs.enable = true;
      settings = {
        server = {
          DOMAIN = "git.lupine.computer";
          ROOT_URL = "https://git.lupine.computer/";
          HTTP_PORT = 3000;
        };

        oauth2_client = {
          ENABLE_AUTO_REGISTRATION = true;
        };

        mailer = {
          ENABLED = true;
          FROM = "git@lupine.computer";
          PROTOCOL = "smtp";
          SMTP_ADDR = "smtp.protonmail.ch";
          SMTP_PORT = 587;
          USER = "git@lupine.computer";
        };

        # You can temporarily allow registration to create an admin user.
        service.DISABLE_REGISTRATION = true;
        # Add support for actions, based on act: https://github.com/nektos/act
        actions = {
          ENABLED = true;
          DEFAULT_ACTIONS_URL = "github";
        };
      };
    };

    # headscale = {
    #   enable = true;
    #   port = 4000;
    #   settings = {
    #     server_url = "https://vpn.lupine.computer";
    #   };
    # };

    davfs2.enable = true;

    immich = {
      enable = true;
      package = pkgs_unstable.immich;
      host = "127.0.0.1";
      port = 2283;
      mediaLocation = "/mnt/sos/immich";
      accelerationDevices = null;

      settings = {
        server.externalDomain = "https://photos.lupine.computer";
        passwordLogin.enabled = false;
        oauth = {
          enabled = true;
          autoLaunch = true;
          autoRegister = true;
          buttonText = "Login with Authentik";
          issuerUrl = "https://auth.lupine.computer/application/o/immich/";
          accountManagementUrl = "https://auth.lupine.computer/if/user/#/settings";
          clientId = "xDqXZCCP0ZC38n1NjaAfb79P3VsYxYWwFDOLbPk0";
          clientSecret._secret = config.age.secrets.immich_authentik_client_secret.path;
        };
      };
    };
  };

  users = {
    users."immich" = {
      uid = 2283;
      extraGroups = [ "davfs2" ];
    };
    groups."immich".gid = 2283;
  };

  # systemd.mounts = [
  #   {
  #     enable = true;
  #     # description = "Webdav mount point";
  #     # after = [ "network-online.target" ];
  #     # wants = [ "network-online.target" ];
  #
  #     what = "https://u660853.your-storagebox.de";
  #     where = "/mnt/sos";
  #     options = "uid=2283,gid=2283,file_mode=0660,dir_mode=0770";
  #     type = "davfs";
  #     mountConfig.TimeoutSec = 15;
  #   }
  # ];

  fileSystems."/mnt/sos" = {
    device = "https://u660853.your-storagebox.de";
    fsType = "davfs";
    options = [
      "uid=2283"
      "gid=2283"
      "x-systemd.automount"
    ];
  };

  # DO NOT EDIT !!!
  system.stateVersion = "26.05";
}
