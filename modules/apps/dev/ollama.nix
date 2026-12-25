{
  den,
  lib,
  inputs,
  ...
}:
{
  den.aspects.apps.dev.ollama = {
    settings.loadModels = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [ ];
      description = "Ollama models to pull automatically.";
    };

    includes = [
      (den.batteries.unfree [
        "cuda_cudart"
        "cuda_nvcc"
        "cuda_cccl"
        "libcublas"
        "libnvvm"
        "cccl"
        "cuda_crt"
        "cuda_nvrtc"
      ])
    ];

    nixos =
      { pkgs, host, ... }:
      let
        unstablePkgs = import inputs.nixpkgs-unstable {
          system = pkgs.stdenv.hostPlatform.system;

          config = {
            allowUnfree = true;
            cudaSupport = true;
          };
        };
      in
      {
        services.ollama = {
          enable = true;
          package = unstablePkgs.ollama-cuda;

          user = "ollama";
          group = "ollama";
          home = "/var/lib/ollama";

          host = "127.0.0.1";
          port = 11434;
          openFirewall = false;

          loadModels = host.settings.apps.dev.ollama.loadModels;

          environmentVariables = {
            OLLAMA_CONTEXT_LENGTH = "49152";
            OLLAMA_KEEP_ALIVE = "300";
            OLLAMA_NUM_PARALLEL = "1";
            OLLAMA_MAX_LOADED_MODELS = "1";
            OLLAMA_KV_CACHE_TYPE = "q8_0";
            OLLAMA_FLASH_ATTENTION = "1";
          };
        };

        # Use a static user with the dedicated ZFS dataset.
        systemd.services.ollama.serviceConfig.DynamicUser = lib.mkForce false;

        # Ensure the model directory exists on the ZFS dataset.
        systemd.tmpfiles.rules = [
          "d /var/lib/ollama/models 0750 ollama ollama -"
        ];
      };
  };
}
