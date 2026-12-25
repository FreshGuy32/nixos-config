{ inputs, den, ... }:
{
  # USER TODO: remove this tty-autologin used for the VM
  den.aspects.tower.includes = [
    (den.batteries.tty-autologin "mathias")
  ];

  perSystem =
    { pkgs, lib, ... }:
    let
      hosts = inputs.self.nixosConfigurations;

      mkVm =
        name: nixos:
        pkgs.writeShellApplication {
          name = "vm-${name}";
          text = ''
            exec ${nixos.config.system.build.vm}/bin/run-${nixos.config.networking.hostName}-vm "$@"
          '';
        };
    in
    {
      packages =
        lib.mapAttrs' (
          name: nixos:
          lib.nameValuePair "vm-${name}" (mkVm name nixos)
        ) hosts
        // {
          vm = pkgs.writeShellApplication {
            name = "vm";
            runtimeInputs = [ pkgs.nix ];
            text = ''
              host="$(hostname)"
              exec nix run "/etc/nixos#vm-$host" -- "$@"
            '';
          };
        };
    };
}