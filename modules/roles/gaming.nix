{ den, ... }:
{
  den.aspects.roles.gaming.includes = with den.aspects; [
    apps.gaming.heroic
    apps.gaming.steam
  ];
}
