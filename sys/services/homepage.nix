{ config, vars, ... }:

{
  services.homepage-dashboard = {
    enable = true;
    environmentFiles = [
      config.age.secrets.homepage.path
    ];
    allowedHosts = "${vars.traefik.domain}";
    widgets = [
      {
        resources = {
          cpu = true;
          disk = "/";
          memory = true;
        };
      }
      {
        datetime = {
          text_size = "sm";
          locale = "fr";
          format = {
            dateStyle = "long";
            timeStyle = "short";
          };
        };
      }
    ];
    services = [
      {
        Streaming = [
          {
            Jellyfin = {
              icon = "jellyfin.png";
              href = "https://jellyfin.${vars.traefik.domain}";
              description = "The Free Software Media System";
              widget = {
                type = "jellyfin";
                url = "http://127.0.0.1:${toString vars.jellyfin.port}";
                key = "{{HOMEPAGE_VAR_JELLYFIN_KEY}}";
                enableBlocks = true;
                enableNowPlaying = true;
                enableUser = true;
                showEpisodeNumber = true;
                expandOneStreamToTwoRows = false;
              };
            };
          }
          {
            Seerr = {
              icon = "seerr.png";
              href = "https://seerr.${vars.traefik.domain}";
              description = "Open-source media request and discovery manager for Jellyfin, Plex, and Emby";
              widget = {
                type = "seerr";
                url = "http://127.0.0.1:${toString config.services.seerr.port}";
                key = "{{HOMEPAGE_VAR_SEERR_KEY}}";
              };
            };
          }
          {
            Immich = {
              icon = "immich.png";
              href = "https://immich.${vars.traefik.domain}";
              description = "Self-hosted photo and video management solution";
              widget = {
                type = "immich";
                url = "http://127.0.0.1:${toString config.services.immich.port}";
                key = "{{HOMEPAGE_VAR_IMMICH_KEY}}";
                version = 2;
              };
            };
          }
          {
            Aurral = {
              icon = "aurral.png";
              description = "Aurral — self-hosted personal dashboard (OIDC via Authentik)";
              href = "https://aurral.${vars.traefik.domain}";
            };
          }
        ];
      }
      {
        "Request Utilities" = [
          {
            Radarr = {
              icon = "radarr.png";
              description = "Movie organizer/manager for usenet and torrent users";
              href = "https://radarr.${vars.traefik.domain}";
              widget = {
                type = "radarr";
                url = "http://127.0.0.1:${toString config.services.radarr.settings.server.port}";
                key = "{{HOMEPAGE_VAR_RADARR}}";
                enableQueue = true;
              };
            };
          }
          {
            Sonarr = {
              icon = "sonarr.png";
              description = "Smart PVR for newsgroup and bittorrent users";
              href = "https://sonarr.${vars.traefik.domain}";
              widget = {
                type = "sonarr";
                url = "http://127.0.0.1:${toString config.services.sonarr.settings.server.port}";
                key = "{{HOMEPAGE_VAR_SONARR}}";
                enableQueue = true;
              };
            };
          }
          {
            Lidarr = {
              icon = "lidarr.png";
              description = "Looks and smells like Sonarr but made for music.";
              href = "https://lidarr.${vars.traefik.domain}";
              widget = {
                type = "lidarr";
                url = "http://127.0.0.1:${toString vars.lidarr.port}";
                key = "{{HOMEPAGE_VAR_LIDARR}}";
                enableQueue = true;
              };
            };
          }
          {
            Prowlarr = {
              icon = "prowlarr.png";
              description = "indexer manager/proxy built on the popular *arr stack";
              href = "https://prowlarr.${vars.traefik.domain}";
              widget = {
                type = "prowlarr";
                url = "http://127.0.0.1:${toString config.services.prowlarr.settings.server.port}";
                key = "{{HOMEPAGE_VAR_PROWLARR}}";
              };
            };
          }
          {
            Transmission = {
              icon = "transmission.png";
              description = "BitTorrent client";
              href = "https://transmission.${vars.traefik.domain}";
              widget = {
                type = "transmission";
                url = "http://127.0.0.1:${toString config.services.transmission.settings.rpc-port}";
                username = "{{HOMEPAGE_VAR_TRANSMISSION_USERNAME}}";
                password = "{{HOMEPAGE_VAR_TRANSMISSION_PASSWORD}}";
                rpcUrl = "/transmission/";
              };
            };
          }
          {
            OpenBooks = {
              icon = "bookstack.png";
              description = "Search and Download eBooks.";
              href = "https://openbooks.${vars.traefik.domain}";
            };
          }
          {
            Slskd = {
              icon = "slskd.png";
              description = "Slskd — soulseek music streaming";
              href = "https://slskd.${vars.traefik.domain}";
            };
          }
        ];
      }
      {
        Useful = [
          {
            Authentik = {
              icon = "authentik.png";
              href = "https://authentik.${vars.traefik.domain}";
              description = "Take control of your identity needs with a secure, flexible solution.";
              widget = {
                type = "authentik";
                url = "http://127.0.0.1:${toString vars.authentik.port}";
                key = "{{HOMEPAGE_VAR_AUTHENTIK_TOKEN}}";
                version = "2";
              };
            };
          }
          {
            Matrix = {
              icon = "matrix.png";
              href = "https://matrix.${vars.traefik.domain}";
              description = "An open network for secure, decentralised communication";
            };
          }
          {
            Vaultwarden = {
              icon = "bitwarden.png";
              href = "https://vaultwarden.${vars.traefik.domain}";
              description = "Unofficial Bitwarden compatible server written in Rust, formerly known as bitwarden_rs";
            };
          }
          {
            Nextcloud = {
              icon = "nextcloud.png";
              href = "https://nextcloud.${vars.traefik.domain}";
              description = "A safe home for all you data";
            };
          }
          {
            Blog = {
              href = "https://blog.${vars.traefik.domain}";
              description = "My personal blog mainly about my server !";
            };
          }
          {
            ActualBudget = {
              icon = "actualbudget.png";
              description = "Actual Budget — open-source personal finance";
              href = "https://actualbudget.${vars.traefik.domain}";
            };
          }
          {
            OpenGym = {
              icon = "opengym.png";
              description = "OpenGym — self-hosted workout platform with passkeys";
              href = "https://opengym.${vars.traefik.domain}";
            };
          }
        ];
      }
      {
        Widgets = [
          {
            Calendar = {
              widget = {
                type = "calendar";
                firstDayInWeek = "monday";
                view = "monthly";
                maxEvents = 5;
                showTime = true;
                timezone = "Europe/Paris";
                integrations = [
                  {
                    type = "sonarr";
                    service_group = "Request Utilities";
                    service_name = "Sonarr";
                    color = "cyan";
                  }
                  {
                    type = "radarr";
                    service_group = "Request Utilities";
                    service_name = "Radarr";
                    color = "amber";
                  }
                ];
              };
            };
          }
        ];
      }
      {
        "Admin Tools" = [
          {
            Netbird = {
              icon = "netbird.png";
              description = "Open Source Zero Trust Networking";
              href = "https://netbird.io";
            };
          }
          {
            Grafana = {
              icon = "grafana.png";
              description = "The open and composable observability platform";
              href = "https://grafana.${vars.traefik.domain}";
            };
          }
          {
            Traefik = {
              icon = "traefik.png";
              href = "https://traefik.${vars.traefik.domain}";
              description = "The Cloud Native Application Proxy";
            };
          }
          {
            Maintainerr = {
              icon = "maintainerr.png";
              description = "The Perfect Media Janitor";
              href = "https://maintainerr.${vars.traefik.domain}";
            };
          }
          {
            n8n = {
              icon = "n8n.png";
              description = "AI Workflow Automation Platform";
              href = "https://n8n.${vars.traefik.domain}";
            };
          }
          {
            HermesDashboard = {
              icon = "hermes.png";
              description = "The Hermes Agent web dashboard (Odin) — status, chat, sessions, config";
              href = "https://hermes-dashboard.${vars.traefik.domain}";
            };
          }
          {
            Prometheus = {
              icon = "prometheus.png";
              description = "Monitoring system and time series database";
              href = "https://prometheus.${vars.traefik.domain}";
              widget = {
                type = "prometheus";
                url = "http://127.0.0.1:9090";
              };
            };
          }
          {
            Alertmanager = {
              icon = "alertmanager.png";
              description = "Alerting for Prometheus";
              href = "https://alertmanager.${vars.traefik.domain}";
              widget = {
                type = "alertmanager";
                url = "http://127.0.0.1:9093";
              };
            };
          }
          {
            Loki = {
              icon = "loki.png";
              description = "Log aggregation system";
              href = "https://loki.${vars.traefik.domain}";
              widget = {
                type = "loki";
                url = "http://127.0.0.1:3100";
              };
            };
          }
          {
            Alloy = {
              icon = "alloy.png";
              description = "Log shipping and metrics collection";
              href = "https://alloy.${vars.traefik.domain}";
            };
          }
          {
            LlamaCpp = {
              icon = "llamacpp.png";
              description = "Local LLM inference server (LFM3-1.7B Q6_K)";
              href = "https://llamacpp.${vars.traefik.domain}";
              widget = {
                type = "llamacpp";
                url = "http://127.0.0.1:8080";
              };
            };
          }
          {
            Sunshine = {
              icon = "sunshine.png";
              description = "Remote gaming server (Sunshine + Moonlight)";
              href = "https://sunshine.${vars.traefik.domain}";
            };
          }
          {
            Nginx = {
              icon = "nginx.png";
              description = "Static PDF host (anaisbuche)";
              href = "https://anaisbuche.${vars.traefik.domain}";
            };
          }
          {
            Cleanerr = {
              icon = "cleanerr.png";
              description = "Download cleanup daemon";
              href = "https://cleanerr.${vars.traefik.domain}";
            };
          }
          {
            Fwupd = {
              icon = "fwupd.png";
              description = "Firmware update daemon";
              href = "https://fwupd.${vars.traefik.domain}";
            };
          }
          {
            Geoip = {
              icon = "geoip.png";
              description = "MaxMind GeoIP database updater";
              href = "https://geoip.${vars.traefik.domain}";
            };
          }
          {
            Smartd = {
              icon = "smartd.png";
              description = "SMART disk monitoring";
              href = "https://smartd.${vars.traefik.domain}";
            };
          }
          {
            Openssh = {
              icon = "openssh.png";
              description = "SSH server";
              href = "https://ssh.${vars.traefik.domain}";
            };
          }
        ];
      }
    ];
    customCSS = ''
      * {
      	font-weight: bold;
      	font-family: "CaskaydiaCove Nerd Font",Manrope,Manrope-Fallback,Arial,sans-serif;
      }
      .service-card {
      	background-color: rgba(51, 51, 51, 0.4);
      }
      .service-block {
      	background: transparent;
      }
      		'';
    settings = {
      layout = {
        Streaming = {
          style = "row";
          columns = 4;
        };
        "Request Utilities" = {
          style = "row";
          columns = 4;
        };
        Useful = {
          style = "row";
          columns = 4;
        };
        Widgets = {
          style = "row";
          columns = 4;
        };
        "Admin Tools" = {
          style = "row";
          columns = 6;
        };
      };
      theme = "dark";
      background = {
        image = "https://github.com/HyDE-Project/hyde-themes/blob/Catppuccin-Mocha/Configs/.config/hyde/themes/Catppuccin%20Mocha/wallpapers/cat_leaves.png?raw=true";
        blur = "md";
      };
      headerStyle = "clean";
      quickLaunch = {
        searchDescriptions = "true";
        hideInternetSearch = "true";
        showSearchSuggestions = "true";
        hideVisitURL = "true";
        provider = "duckduckgo";
      };
    };
  };
  services.traefik.dynamicConfigOptions.http = {
    services.homepage.loadBalancer.servers = [
      {
        url = "http://127.0.0.1:${toString config.services.homepage-dashboard.listenPort}";
      }
    ];
    routers.homepage = {
      rule = "Host(`${vars.traefik.domain}`)";
      tls = true;
      service = "homepage";
      entrypoints = "websecure";
    };
  };
}
