{ den, ... }:
{
  den.aspects.apps.dev.ollama = {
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
      { pkgs, ... }:
      {
        services.ollama = {
          enable = true;
          package = pkgs.ollama-cuda;

          host = "127.0.0.1";
          port = 11434;
          openFirewall = false;

          # Pulled after ollama.service starts; NOT loaded into VRAM until first request
          loadModels = [
            "devstral-small-2"
          ];

          environmentVariables = {
            OLLAMA_CONTEXT_LENGTH = "49152";
            OLLAMA_KEEP_ALIVE = "300";
            OLLAMA_NUM_PARALLEL = "1";
            OLLAMA_MAX_LOADED_MODELS = "1";
          };
        };

        # Model storage (services.ollama uses DynamicUser → /var/lib/private/ollama)
        # Add this to your persistence config if you use impermanence:
        # "/var/lib/private/ollama"
      };

    persistHome = {
      directories = [
        ".ollama" # Ollama config directory
      ];
    };
  };
}
