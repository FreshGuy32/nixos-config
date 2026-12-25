_: {
  den.aspects.hardware.audio = {
    nixos = _: {
      services.pulseaudio.enable = false;
      security.rtkit.enable = true;

      services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
      };
    };

    persistHome.directories = [
      ".local/state/wireplumber"
    ];
  };
}
