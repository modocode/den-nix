{self, moduleWithSystem, inputs, ...}:

{

  flake.nixosModules.desktop = {pkgs, ...}:

    {
    imports = [
        self.nixosModules.core
        # self.nixosModules.kde-plasma
        self.nixosModules.network
        self.nixosModules.niri
        self.nixosModules.zen-browser
        self.nixosModules.fonts
        self.nixosModules.ghostty
    ];
    

        
      services.udev.packages = [
        (pkgs.writeTextDir "lib/udev/rules.d/59-vial.rules" ''
          KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{serial}=="*vial:f64c2b3c*", MODE="0660", GROUP="users", TAG+="uaccess", TAG+="udev-acl"
        '')
      ];

      environment.systemPackages = [
        #pkgs.kdePackages.spectacle
        # inputs.helium.packages.${pkgs.stdenv.hostPlatform.system}.default
        (pkgs.vial.override {
          appimageTools = pkgs.appimageTools // {
            wrapType2 = args: pkgs.appimageTools.wrapType2 (args // {
              extraPkgs = p:
                (args.extraPkgs or (_: [])) p
                ++ [ p.libgpg-error ];
            });
          };
        })
        pkgs.peazip
        pkgs.nautilus
        pkgs.fastfetch
        # pkgs.firefox-bin
        # pkgs.firefox-bin-unwrapped
        pkgs.google-chrome
        pkgs.brave
      ];

    };


}
