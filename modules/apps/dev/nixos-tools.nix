_: {
  den.aspects.apps.dev.nixos-tools = {
    homeManager =
      { pkgs, ... }:
      {
        home.packages = with pkgs; [
          nixfmt
          nixd
          nix-output-monitor
        ];
      };
  };
}
