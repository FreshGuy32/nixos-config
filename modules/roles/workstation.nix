{ den, ... }:
{
  den.aspects.roles.workstation.includes = with den.aspects; [
    hardware.audio
    hardware.bluetooth
    hardware.graphics
    
    apps.desktop.mission-center
  ];
}
