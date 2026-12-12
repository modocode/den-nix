{ self, ... }:

{
  flake.nixosModules.raddbg = { pkgs, ... }: {
    environment.systemPackages = [
      self.packages.${pkgs.stdenv.hostPlatform.system}.raddbg
    ];
  };
}
