_: {
  den.aspects.hardware.graphics = {
    nixos = _: {
      hardware.graphics = {
        enable = true;
        enable32Bit = true;
      };
    };

    persistHome.directories = [
      ".cache/mesa_shader_cache"
      ".cache/radv_builtin_shaders"
    ];
  };
}
