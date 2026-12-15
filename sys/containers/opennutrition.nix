{ vars, config, ... }:

{
  virtualisation.oci-containers.containers.opennutrition = {
    image = "ghcr.io/duartesantos8/opennutrition:latest";
    ports = [ "${toString vars.opennutrition.port}:3000" ];
    environment = {
      APP_URL = "https://opennutrition.${vars.traefik.domain}";
      TRUST_PROXY = "true";
      REGISTRATION_OPEN = "false";
      OFF_USER_AGENT = "openNutrition on Erebos (contact@thewhale.fr)";
      OFF_ENABLED = "true";
      AI_BASE_URL = "http://host.containers.internal:${toString config.services.llama-cpp.settings.port}/v1";
      AI_MODEL = "MiniCPM-V-2.6B";
      AI_PROVIDER = "openai-compatible";
    };
    environmentFiles = [
      config.age.secrets.opennutrition.path
    ];
    volumes = [
      "opennutrition-data:/data"
      "opennutrition-imports:/imports"
    ];
    extraOptions = [ "--add-host=host.containers.internal:host-gateway" ];
  };
  services.traefik.dynamicConfigOptions.http = {
    services.opennutrition.loadBalancer.servers = [{
      url = "http://127.0.0.1:${toString vars.opennutrition.port}";
    }];
    routers.opennutrition = {
      rule = "Host(`opennutrition.${vars.traefik.domain}`)";
      tls = true;
      service = "opennutrition";
      entrypoints = "websecure";
    };
  };
}
