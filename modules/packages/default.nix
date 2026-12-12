{ ... }:

{
  perSystem =
    { pkgs, ... }:
    {
      
      packages = {

        # importing custom derivations
        raddbg = pkgs.callPackage ./raddebuger/_package.nix { };

        # foo = pkgs.callPackage ./foo/package.nix { };
        # bar = pkgs.callPackage ./bar/package.nix { };
        # baz = pkgs.callPackage ./baz/package.nix { };
      };
    };
}
