{
  outputs = { self }:
    let
      pins = builtins.removeAttrs (import ./.tack) [ "__functor" ];
      # flake-parts derives inputs' from self.inputs.
      inputs = pins // { self = self // { inputs = pins; }; };
      moduleTree = inputs.import-tree.filterNot (path: path == "/features/secrets/agenix-rules.nix");
    in
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        inputs.flake-parts.flakeModules.modules
        inputs.home-manager.flakeModules.home-manager
        inputs.devshell.flakeModule
        (moduleTree ./modules)
      ];

      systems = import inputs.systems;

      # Dev shell for editing this config
      perSystem = { pkgs, ... }: {
        devshells.default = {
          commands = [
            {
              name = "hello";
              command = "echo hello";
            }

            {
              name = "nt";
              command = "sudo nixos-rebuild test --flake .#nexus";
            }
            {
              name = "ns";
              command = "sudo nixos-rebuild switch --flake .#nexus";
            }
          ];

          devshell.packages = with pkgs; [
            nixd                  # language server — go-to-def, completions, diagnostics

            nixfmt      # official RFC 166 formatter (replaces nixpkgs-fmt)
            statix                # lints anti-patterns: with pkgs, rec, etc.
            deadnix               # finds unused let bindings and function arguments

            nix-tree              # interactive browser for the dependency graph
            nvd                   # diff two generations: nvd diff /run/current-system ./result
            nix-diff              # diff two derivations at the .drv level

            nixos-rebuild         # explicit in shell so it's always on PATH
            git                   # track the Tack manifest and lock
            jq                    # handy for picking apart nix eval --json output
          ];
        };
      };
    };
}
