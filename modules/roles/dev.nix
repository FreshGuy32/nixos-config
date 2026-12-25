{ den, ... }:
{
  den.aspects.roles.dev.includes = with den.aspects; [
    apps.dev.boxes
    apps.dev.docker
    apps.dev.git
    apps.dev.nixos-tools
    apps.dev.vscode
  ];
}
