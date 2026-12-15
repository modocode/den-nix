{self, inputs, ...}:

{

  flake.nixosModules.core = {pkgs, lib, ...}:
    let
      modules = with self.nixosModules; [
        nix
        bootloader
        hardware
        printing
        user
        locale
        battery
        home-manager
      ];
    in {
      imports =
        [
        ]
        ++ modules;

      environment.systemPackages = with pkgs; [
        vim
        wget
        zip
        unzip
        hunspell
        hunspellDicts.en-us
        aspell
        aspellDicts.en
        git

      ];

      environment.wordlist = {
        enable = true;
        lists = {
          WORDLIST = [ "${pkgs.scowl}/share/dict/words.txt" ];
          AUGMENTED_WORDLIST = [
            "${pkgs.scowl}/share/dict/words.txt"
            "${pkgs.scowl}/share/dict/words.variants.txt"
            (builtins.toFile "extra-words" ''
      desynchonization
      oobleck'')
          ];
        };
        
      };

      system.stateVersion = "23.05";
      
    };  

}
